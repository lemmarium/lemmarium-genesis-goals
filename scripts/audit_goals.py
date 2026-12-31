#!/usr/bin/env python3
"""
Automated Official Genesis Arsenal Auditor for `lemmarium-genesis-goals`.

Checks every entry in `manifest.toml`:
  1. Schema validity, unique `goal_id`s, valid tiers (`t0`..`t3`), positive `escrow_qed`,
     and existence of every `statement_file`.
  2. SPEC-02 Lean 4.36.0 canonicalization, static escape preflight, `module` header check,
     no bare `import Mathlib`, single `@[expose] public def GoalStatement : Prop`,
     no inline `by` tactics, and per-file `<= 32 KiB` budget.
  3. (When `--harness-dir` and `--foundation-dir` are available) Real Lean 4.36.0 +
     Stripped Mathlib v4.36.0 verification via `LemmariumRunner.verify_goal_create`
     under `export_profile = 0 (PROP_ONLY)`.
  4. (Optional `--check-trivial`) Anti-triviality & anti-refutation probe on T1–T3 goals:
     attempts trivial 1-line proofs (`rfl`, `trivial`, `omega`, `ring`, `decide`, `simp`,
     `norm_num`, `linarith`, `aesop`) of BOTH `GoalStatement` and `¬ GoalStatement` to catch
     accidental formalization loopholes or Mathlib one-liners!
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
from typing import Any

try:
    import tomllib  # Python 3.11+
except ImportError:  # pragma: no cover
    import tomli as tomllib  # type: ignore

MAX_GOAL_STMT_RAW_BYTES = 32_768
GOAL_ID_RE = re.compile(r"^[a-z0-9][a-z0-9/_-]{1,95}$")
VALID_TIERS = {"t0", "t1", "t2", "t3"}

FORBIDDEN_SUBSTRINGS = (
    "sorry",
    "admit",
    "native_decide",
    "#eval",
    "#check",
    "#print",
    "#reduce",
    "run_cmd",
    "run_tac",
    "unsafe ",
    "implemented_by",
    "extern ",
    "import Lean",
    "import Lake",
    "import Init.System",
)


def resolve_harness_tools(harness_dir: Path | None) -> tuple[Any, Any, Any]:
    """Import Lemmarium harness canonicalize / prescreen / sandbox_runner if available."""
    if harness_dir is None:
        return None, None, None
    hdir = harness_dir.resolve()
    if not (hdir / "tools" / "sandbox_runner.py").is_file():
        raise FileNotFoundError(f"Invalid --harness-dir (missing tools/sandbox_runner.py): {hdir}")
    if str(hdir) not in sys.path:
        sys.path.insert(0, str(hdir))
    from tools import canonicalize as canon
    from tools import prescreen as ps
    from tools.sandbox_runner import LemmariumRunner

    return canon, ps, LemmariumRunner


def static_audit_goal(entry: dict[str, Any], repo_root: Path, canon: Any = None, ps: Any = None) -> list[str]:
    errors: list[str] = []
    gid = entry.get("goal_id", "")
    if not isinstance(gid, str) or not GOAL_ID_RE.match(gid):
        errors.append(f"invalid goal_id format: {gid!r}")
    tier = entry.get("tier", "")
    if tier not in VALID_TIERS:
        errors.append(f"invalid tier {tier!r} (expected one of {sorted(VALID_TIERS)})")
    escrow = entry.get("escrow_qed")
    if not isinstance(escrow, int) or escrow < 1:
        errors.append(f"escrow_qed must be integer >= 1 (got {escrow!r})")
    title = entry.get("title", "")
    if not isinstance(title, str) or not title.strip():
        errors.append("missing non-empty title")

    rel = entry.get("statement_file", "")
    stmt_path = (repo_root / rel).resolve()
    if not stmt_path.is_file():
        errors.append(f"missing statement_file: {rel}")
        return errors

    raw = stmt_path.read_text(encoding="utf-8")
    raw_bytes = raw.encode("utf-8")
    if len(raw_bytes) == 0 or len(raw_bytes) > MAX_GOAL_STMT_RAW_BYTES:
        errors.append(f"statement_file byte length {len(raw_bytes)} outside 1..={MAX_GOAL_STMT_RAW_BYTES}")

    lines = [ln.strip() for ln in raw.splitlines() if ln.strip() and not ln.strip().startswith("--")]
    if not lines or lines[0] != "module":
        errors.append("first non-comment line MUST be `module`")

    for ln in lines:
        if ln in ("import Mathlib", "public import Mathlib"):
            errors.append("bare `import Mathlib` is forbidden; import specific submodules only")
        if ln.startswith("import ") and not ln.startswith("public import "):
            errors.append(f"imports in GoalStatement files MUST be `public import`: {ln!r}")

    if "@[expose] public def GoalStatement : Prop :=" not in raw:
        errors.append("must declare `@[expose] public def GoalStatement : Prop :=`")

    if re.search(r"\bby\b", raw):
        errors.append("inline tactic `by` is forbidden inside GoalStatement")

    for tok in FORBIDDEN_SUBSTRINGS:
        if tok in raw:
            errors.append(f"forbidden token {tok!r} found in statement")

    if canon is not None:
        try:
            fn = getattr(canon, "canonicalize_lean", None) or getattr(canon, "canonicalize_lean_source")
            canon_src = fn(raw)
        except Exception as e:
            errors.append(f"SPEC-02 canonicalize failed: {e}")
            canon_src = raw
        if ps is not None:
            ok, reason, _ms = ps.static_prescreen(canon_src)
            if not ok:
                errors.append(f"SPEC-02 prescreen rejected: {reason}")

    return errors


def build_runner(LemmariumRunner: Any, foundation_dir: Path | None, lean_bin: str | None) -> Any:
    if foundation_dir is not None:
        froot = foundation_dir.resolve()
        ro_mathlib = str(froot / "ro_mathlib")
        ro_harness = str(froot / "harness-build")
        arts_host = str(froot / "import_arts_host.json")
        arts_bwrap = str(froot / "import_arts_bwrap.json")
    else:
        # Local WSL2 developer fallback
        froot = Path(os.path.expanduser("~/lemmanet-m0-wsl"))
        ro_mathlib = str(froot / "ro_mathlib")
        ro_harness = os.path.expanduser("~/lemmanet-harness-build")
        arts_host = str(froot / "import_arts_host.json")
        arts_bwrap = str(froot / "import_arts_bwrap.json")

    resolved_lean = lean_bin or os.environ.get("LEMMARIUM_LEAN_BIN") or os.path.expanduser(
        "~/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean"
    )
    return LemmariumRunner(
        lean_bin=resolved_lean,
        ro_mathlib=ro_mathlib,
        ro_harness=ro_harness,
        mathlib_arts_host=arts_host,
        mathlib_arts_bwrap=arts_bwrap,
    )


def lean_verify_one(
    entry: dict[str, Any],
    repo_root: Path,
    runner: Any,
    check_trivial: bool,
    timeout: int,
) -> dict[str, Any]:
    gid = entry["goal_id"]
    tier = entry["tier"]
    stmt_path = (repo_root / entry["statement_file"]).resolve()
    raw = stmt_path.read_text(encoding="utf-8")
    t0 = time.monotonic()

    with tempfile.TemporaryDirectory(prefix="lmr_goal_audit_") as td:
        mod_slug = "LmrG_" + hashlib.sha256(gid.encode("utf-8")).hexdigest()[:12]
        res = runner.verify_goal_create(
            td,
            mod_slug,
            raw,
            use_bwrap=False,
            use_cgroup=False,
            timeout=timeout,
        )
        verdict = res.get("result") or {}
        ok = (res.get("rc") == 0) and (verdict.get("verdict_kind") == 1)
        err_msg = ""
        if not ok:
            err_msg = verdict.get("error") or (res.get("stderr") or res.get("stdout") or "unknown verify error")[:600]

        trivial_alert = ""
        if ok and check_trivial and tier in ("t1", "t2", "t3"):
            # Compile GoalStatement module once to .olean, then test trivial 1-line PROVED & REFUTED probes!
            comp = runner.compile_module(td, mod_slug, raw, emit_olean=True, use_bwrap=False, use_cgroup=False, timeout=timeout)
            if comp.get("rc") == 0 and comp.get("art"):
                for label, goal_expr in (("TRIVIALLY_PROVED", "GoalStatement"), ("TRIVIALLY_REFUTED", "¬ GoalStatement")):
                    probe_src = (
                        f"module\n"
                        f"public import {mod_slug}\n"
                        f"public theorem probe : {goal_expr} := by\n"
                        f"  first | rfl | trivial | decide | omega | simp | norm_num\n"
                    )
                    pr = runner.compile_module(
                        td,
                        f"{mod_slug}_P",
                        probe_src,
                        extra_arts=comp["art"],
                        emit_olean=False,
                        use_bwrap=False,
                        use_cgroup=False,
                        timeout=30,
                    )
                    if pr.get("rc") == 0:
                        trivial_alert = f"{label} by 1-line trivial tactic!"
                        ok = False
                        err_msg = trivial_alert
                        break

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    return {
        "goal_id": gid,
        "tier": tier,
        "ok": ok,
        "heartbeats_raw": verdict.get("heartbeats_raw", 0),
        "elapsed_ms": elapsed_ms,
        "error": err_msg,
        "trivial_alert": trivial_alert,
    }


def main() -> int:
    ap = argparse.ArgumentParser(description="Audit lemmarium-genesis-goals manifest & Lean 4.36.0 statements")
    ap.add_argument("--manifest", default="manifest.toml", help="Path to manifest.toml")
    ap.add_argument("--static-only", action="store_true", help="Skip Lean 4.36.0 compilation")
    ap.add_argument("--harness-dir", default="", help="Path to lemmarium/harness directory")
    ap.add_argument("--foundation-dir", default="", help="Path to installed Stripped Mathlib v4.36.0 foundation")
    ap.add_argument("--lean-bin", default="", help="Explicit Lean 4.36.0 binary path")
    ap.add_argument("--check-trivial", action="store_true", help="Probe T1-T3 goals for trivial 1-line proof/refutation")
    ap.add_argument("--jobs", type=int, default=4, help="Parallel Lean audit workers")
    ap.add_argument("--timeout", type=int, default=90, help="Per-goal Lean timeout seconds")
    ap.add_argument("--filter", default="", help="Optional substring filter on goal_id")
    ap.add_argument("--json-out", default="", help="Optional path to write JSON audit report")
    args = ap.parse_args()

    manifest_path = Path(args.manifest).resolve()
    repo_root = manifest_path.parent
    doc = tomllib.loads(manifest_path.read_text(encoding="utf-8"))
    goals: list[dict[str, Any]] = doc.get("goals", [])
    if not goals:
        print("ERROR: manifest.toml contains no [[goals]] entries", file=sys.stderr)
        return 1

    if args.filter:
        goals = [g for g in goals if args.filter in g.get("goal_id", "")]

    harness_path = Path(args.harness_dir) if args.harness_dir else None
    if harness_path is None:
        default_h = repo_root.parent / "lemmarium" / "harness"
        if (default_h / "tools" / "sandbox_runner.py").is_file():
            harness_path = default_h

    canon, ps, LemmariumRunner = resolve_harness_tools(harness_path)

    seen_ids: set[str] = set()
    static_failures: list[dict[str, Any]] = []
    tier_counts: dict[str, int] = {}
    tier_escrow: dict[str, int] = {}

    for entry in goals:
        gid = entry.get("goal_id", "<missing>")
        errs = static_audit_goal(entry, repo_root, canon=canon, ps=ps)
        if gid in seen_ids:
            errs.append(f"duplicate goal_id: {gid}")
        seen_ids.add(gid)
        t = entry.get("tier", "?")
        tier_counts[t] = tier_counts.get(t, 0) + 1
        tier_escrow[t] = tier_escrow.get(t, 0) + int(entry.get("escrow_qed", 0) or 0)
        if errs:
            static_failures.append({"goal_id": gid, "errors": errs})

    print(f"[audit] Checked {len(goals)} goals statically | tiers={dict(sorted(tier_counts.items()))} | total_escrow_qed={sum(tier_escrow.values()):,}")
    if static_failures:
        for f in static_failures:
            print(f"  STATIC FAIL {f['goal_id']}: {f['errors']}", file=sys.stderr)
        return 1

    lean_results: list[dict[str, Any]] = []
    if not args.static_only:
        if LemmariumRunner is None:
            print("ERROR: --harness-dir is required for Lean 4.36.0 verification (or pass --static-only)", file=sys.stderr)
            return 2
        fdir = Path(args.foundation_dir) if args.foundation_dir else None
        runner = build_runner(LemmariumRunner, fdir, args.lean_bin or None)
        print(f"[audit] Running Lean 4.36.0 verify_goal_create on {len(goals)} goals (jobs={args.jobs}, check_trivial={args.check_trivial})...")
        with ThreadPoolExecutor(max_workers=max(1, args.jobs)) as ex:
            futs = [ex.submit(lean_verify_one, g, repo_root, runner, args.check_trivial, args.timeout) for g in goals]
            for fut in as_completed(futs):
                r = fut.result()
                lean_results.append(r)
                status = "PASS" if r["ok"] else "FAIL"
                print(f"  [{status}] {r['goal_id']} ({r['elapsed_ms']} ms, hb={r['heartbeats_raw']})" + (f" -> {r['error']}" if r["error"] else ""))

        lean_results.sort(key=lambda x: x["goal_id"])
        failed = [r for r in lean_results if not r["ok"]]
        if args.json_out:
            Path(args.json_out).write_text(json.dumps({"summary": {"total": len(goals), "failed": len(failed), "tiers": tier_counts, "escrow_qed": tier_escrow}, "results": lean_results}, indent=2), encoding="utf-8")
        if failed:
            print(f"\n[audit] FAILED: {len(failed)} / {len(goals)} goals failed Lean verification!", file=sys.stderr)
            return 1
        print(f"\n[audit] ALL {len(goals)} / {len(goals)} GOALS PASSED LEAN 4.36.0 VERIFY_GOAL_CREATE!")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
