"""Run from any directory with Python 3, NumPy and a prepared mathlib environment.

With no arguments, run Lake in the project root. --environment selects an
existing checkout with compiled dependencies. --save alone writes
verification/run.json. Relative --save paths are resolved from the project root.
"""

import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
from importlib import metadata
import json
import os
from pathlib import Path
import platform
import re
import subprocess
import sys


ROOT = Path(__file__).resolve().parents[1]
TEST = "tests/check_repeater.py"
NETWORK_TEST = "tests/check_network.py"
THEOREMS = {
    "lean/NetworkCuts.lean": [
        "Repeater.Network.commonEdge", "Repeater.Network.trimShore",
        "Repeater.Network.directCharge", "Repeater.Network.residualCut",
        "Repeater.Network.gainCriterion",
    ],
    "lean/PrivacyBound.lean": [
        "Repeater.blockPair", "Repeater.pairSum", "Repeater.populationMaximum",
        "Repeater.privacyTestBound",
        "Repeater.crossedPair", "Repeater.weightedAcceptance",
    ],
    "lean/ChoiContraction.lean": [
        "KeyRepeater.Choi.transpose_effect_is_row_sum",
        "KeyRepeater.Choi.transpose_effect_quadratic",
        "KeyRepeater.Choi.transpose_effect_nonnegative",
        "KeyRepeater.Choi.product_filter_entry",
        "KeyRepeater.Choi.middle_trace_uses_global_transpose",
        "KeyRepeater.Choi.filtered_repeater_branch",
    ],
    "lean/ChoiBell.lean": ["PPTRepeater.choiBellEntry", "PPTRepeater.uniformThinning"],
    "lean/ZeroKey.lean": [
        "KeyRepeater.ZeroKey.diagonalBalance", "KeyRepeater.ZeroKey.errorOdds",
        "KeyRepeater.ZeroKey.fidelityThreshold",
        "KeyRepeater.ZeroKey.distance_exceeds_one_sixth",
        "KeyRepeater.ZeroKey.distance_exceeds_2016_target",
        "KeyRepeater.ZeroKey.distance_epsilon",
    ],
}
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
AXIOM_LINE = re.compile(
    r"'([^']+)' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)"
)


def path_from(path, cwd):
    try:
        return Path(os.path.relpath(path, cwd)).as_posix()
    except ValueError:  # Different drive letters under Windows.
        return Path(path).as_posix()


def run(command, cwd):
    shown = [path_from(arg, cwd) if Path(arg).is_absolute() else str(arg)
             for arg in command]
    record = {"cwd_relative_to_project": path_from(cwd, ROOT), "command": shown}
    try:
        child = subprocess.run(command, cwd=cwd, stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT, text=True, encoding="utf-8",
                               errors="replace", check=False)
    except OSError as error:
        return {**record, "exit_code": None, "output": str(error)}
    return {**record, "exit_code": child.returncode, "output": child.stdout.strip()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--environment", type=Path, default=ROOT,
                        help="Lake environment working directory (default: project root)")
    parser.add_argument("--lake", default="lake", help="Lake executable (default: on PATH)")
    parser.add_argument("--save", nargs="?", const="verification/run.json", type=Path,
                        help="save JSON, optionally to a specified path")
    args = parser.parse_args()
    environment = args.environment.resolve()
    lake = args.lake
    if os.path.dirname(lake):
        lake = str(Path(lake).resolve())
    versions = run([lake, "env", "lean", "--version"], environment)
    try:
        numpy_version = metadata.version("numpy")
    except metadata.PackageNotFoundError:
        numpy_version = None
    files = list(THEOREMS) + [TEST, NETWORK_TEST, "verification/check.py"]
    report = {
        "sha256": {f: hashlib.sha256((ROOT / f).read_bytes()).hexdigest() for f in files},
        "python_version": platform.python_version(), "numpy_version": numpy_version,
        "lean_version": versions, "runs": {},
    }
    with ThreadPoolExecutor(max_workers=4) as pool:
        jobs = {f: pool.submit(run, [lake, "env", "lean", str(ROOT / f)], environment)
                for f in THEOREMS}
        jobs[TEST] = pool.submit(run, [sys.executable, "-E", TEST], ROOT)
        jobs[NETWORK_TEST] = pool.submit(run, [sys.executable, "-E", NETWORK_TEST], ROOT)
        passed = versions["exit_code"] == 0
        for source, job in jobs.items():
            entry = job.result()
            ok = entry["exit_code"] == 0
            if source in THEOREMS:
                messages = AXIOM_LINE.findall(entry["output"])
                axioms = {thm: [name.strip() for name in ax.split(",") if name.strip()]
                          for thm, ax in messages}
                ok = (ok and len(messages) == len(THEOREMS[source])
                      and set(axioms) == set(THEOREMS[source])
                      and all(set(a) <= AXIOMS and len(a) == len(set(a))
                              for a in axioms.values()))
                entry["theorem_count"] = len(messages)
                entry["axioms"] = axioms
            elif source == NETWORK_TEST:
                ok = ok and "All network diagnostics passed." in entry["output"]
            else:
                ok = ok and "All finite-matrix diagnostics passed." in entry["output"]
            entry["passed"] = ok
            report["runs"][source] = entry
            passed = passed and ok
    report["passed"] = passed
    payload = json.dumps(report, indent=2, ensure_ascii=False)
    if args.save:
        target = ROOT / args.save
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(payload + "\n", encoding="utf-8")
    for source, entry in report["runs"].items():
        print(f"{'PASS' if entry['passed'] else 'FAIL'}  {source}")
        if not entry["passed"]:
            print(entry["output"])
    if not args.save:
        print(payload)
    return 0 if passed else 1


if __name__ == "__main__":
    sys.exit(main())
