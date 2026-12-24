"""Verify the recorded sources and compare a Lean axiom report against the F41 ledger."""
from pathlib import Path
from hashlib import sha256
import re, sys, json
if not __debug__: raise SystemExit("Run Python with assertions enabled.")
r = Path(__file__).resolve().parent
for row in (r/'source-sha256.txt').read_text().splitlines():
    digest, name = row.split("  ",1)
    assert sha256((r/name).read_bytes().replace(b'\r\n',b'\n')).hexdigest()==digest, name
names = re.findall(r'^#print axioms (\S+)$',(r/'Combined.lean').read_text(),re.M)
assert len(names)==len(set(names))==1087
def inspect(p):
    rows = p.read_text().splitlines()
    assert len(rows)==1087, len(rows)
    result = {}
    for n, row in zip(names,rows):
        m = re.fullmatch("'"+re.escape(n)+r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",row)
        assert m, row
        axioms = set(m[1].split(', ')) if m[1] else set()
        assert axioms <= {'propext','Classical.choice','Quot.sound'}, row
        result[n] = axioms
    return result
if len(sys.argv)!=2: raise SystemExit('Pass the path to the output of lake env lean Combined.lean')
reference = inspect(r/'total.log')
assert inspect(Path(sys.argv[1]))==reference
records = [json.loads(x) for x in (r/'separate.jsonl').read_text().splitlines()]
assert len(records)==99 and {x['name'] for x in records}==set(names[988:])
for row in records:
    assert row['accepted'] and row['exit_code']==0 and row['expected_type'].strip()
    assert set(row['axioms'])==reference[row['name']]
assert sum(not v for v in reference.values())==502
print('PASS. 1087 reports, 502 without axioms, 99 separate F41 checks on record.')
print('This script checks files. Use a fresh Lean build to verify the declarations.')
