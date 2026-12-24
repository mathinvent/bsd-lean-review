"""Check a completed local Lean replay against the F42 records."""
from pathlib import Path
import hashlib, sys, re, json
if not __debug__ or len(sys.argv)!=2:
    raise SystemExit('Usage with assertions enabled: python3 check-report.py fresh.log')
root=Path(__file__).resolve().parent
def raw(p):
    return Path(p).read_bytes().replace(b'\r\n',b'\n')
def sha(p):
    return hashlib.sha256(raw(p)).hexdigest()
for s in (root/'source-sha256.txt').read_text().splitlines():
    digest, name=s.split('  ')
    assert sha(root/name)==digest,name
assert len(list((root/'PaperAudit').glob('*.lean')))==152
targets=re.findall(r'^#print axioms (\S+)$',(root/'Combined.lean').read_text(),re.M)
assert raw(sys.argv[1])==raw(root/'total.log'),'Lean output differs from the archived run'
assert sha(root/'total.log')=='1810f6d7a220dc74c7d6d3e7eb6c2bf64690889862b29aab522d15db92e537d3'
rows=raw(sys.argv[1]).decode().splitlines()
assert len(targets)==len(set(targets))==len(rows)==1187
results={}
for name,line in zip(targets,rows):
    m=re.fullmatch("'"+re.escape(name)+r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",line)
    assert m,line
    results[name]=set(m[1].split(', ')) if m[1] else set()
    assert results[name]<={'propext','Classical.choice','Quot.sound'},line
assert sum(not x for x in results.values())==552
sub=[json.loads(s) for s in (root/'separate.jsonl').read_text().splitlines()]
assert [s['name'] for s in sub]==targets[-100:]
for s in sub:
    assert s['accepted'] and s['exit_code']==0 and set(s['axioms'])==results[s['name']]
print('PASS. 1,187 matching formal statements, 552 axiom-free reports, 100 separate checks. Partial formal coverage.')
