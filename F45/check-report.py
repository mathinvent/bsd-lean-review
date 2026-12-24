"""Compare a fresh successful Lean replay with the pinned F45 evidence."""
from hashlib import sha256
from pathlib import Path
import sys,re,json
if not __debug__ or len(sys.argv)!=2:
    raise SystemExit('Use python3 -B check-report.py fresh.log with assertions enabled')
for row in Path('source-sha256.txt').read_text().splitlines():
    digest,name=row.split('  ')
    assert sha256(Path(name).read_bytes()).hexdigest()==digest,name
assert len(list(Path('PaperAudit').glob('*.lean')))==188
log=Path(sys.argv[1]).read_bytes()
assert log==Path('total.log').read_bytes()
assert sha256(log).hexdigest()=='32fe9a5b0115683bdaabf01dbc4bf7dff9dda78a4e388dd0dd9f771eefb042c3'
names=re.findall(r'^#print axioms (\S+)$',Path('Combined.lean').read_text(),re.M)
lines=log.decode().splitlines()
assert len(lines)==len(names)==len(set(names))==1472
axioms={}
for n,l in zip(names,lines):
    m=re.fullmatch("'"+re.escape(n)+r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",l)
    assert m,n
    axioms[n]=set(m[1].split(', ')) if m[1] else set()
    assert axioms[n]<={'propext','Classical.choice','Quot.sound'}
assert sum(not s for s in axioms.values())==729
ind=[json.loads(a) for a in Path('separate.jsonl').read_text().splitlines()]
assert [q['name'] for q in ind]==names[1354:]
for q in ind:
    assert q['accepted'] and q['exit_code']==0 and set(q['axioms'])==axioms[q['name']]
print('PASS. 1472 matching reports, 729 without axioms, 118 separately recorded new checks.')
