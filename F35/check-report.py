"""Validate a fresh Lean axiom report. This script itself does not run Lean."""
from pathlib import Path
from hashlib import sha256
import re
import sys

root = Path(__file__).resolve().parent
def require(ok, reason):
    if not ok:
        raise SystemExit(reason)

def digest(path):
    return sha256(path.read_bytes().replace(b"\r\n", b"\n")).hexdigest()

def report(path):
    entries = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        match = re.fullmatch(r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])", line)
        require(match is not None, f"Unexpected output in {path}: {line[:120]}")
        name, axioms = match.groups()
        require(name not in entries, f"Duplicate declaration {name}")
        values = set(axioms.split(", ")) if axioms else set()
        require(values <= {"propext", "Classical.choice", "Quot.sound"}, f"Extra axiom for {name}")
        entries[name] = values
    return entries

require(len(sys.argv)==2, "Usage: python3 check-report.py fresh.log")
for row in (root/"source-sha256.txt").read_text().splitlines():
    expected, name = row.split("  ",1)
    require(digest(root/name)==expected, f"Source or reference file changed: {name}")
reference = report(root/"total.log")
actual = report(Path(sys.argv[1]))
names = re.findall(r"^#print axioms (\S+)$",(root/"Combined.lean").read_text(encoding="utf-8"),re.M)
require(len(names)==len(reference)==562 and set(names)==set(reference), "Index mismatch")
require(sum(n.startswith("F35.") for n in reference)==52, "Unexpected F35 count")
require(actual==reference, "Different names or axiom sets")
print(f"Report matches all {len(actual)} declarations, including 52 from F35.")
print(f"{sum(not s for s in actual.values())} have no axioms. Others use only standard Lean foundations.")
print("Report comparison alone does not establish a successful build or prove BSD.")
