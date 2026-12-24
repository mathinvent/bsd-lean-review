"""Run from a checkout with Python 3.10+ and elan. --audit-only compares stored evidence."""
from pathlib import Path
from hashlib import sha256
import sys, subprocess as sp, tempfile, zipfile
if not __debug__ or sys.argv[1:] not in ([],['--audit-only']):
    raise SystemExit('Run python3 -B F48-replay.py [--audit-only] with assertions enabled')
src=Path(__file__).resolve().parent
archive=src/'BSD-F48-Review.zip'
if sha256(archive.read_bytes()).hexdigest() != '5e97260296101d72d236806cf49a534d7af7ca57b9275c957d418f28ab17f226':
    raise SystemExit('Review project does not match the pinned digest')
with tempfile.TemporaryDirectory(prefix='f48-') as tmp:
    with zipfile.ZipFile(archive) as z:
        assert z.testzip() is None
        z.extractall(tmp)
    project=Path(tmp)/'F48'
    for p in [*(src.glob('*48.lean')),src/'F48-Combined.lean',src/'F48-Combined.log']:
        target={'F48-Combined.lean':'Combined.lean','F48-Combined.log':'total.log'}.get(p.name,'PaperAudit/'+p.name)
        assert p.read_bytes()==(project/target).read_bytes(), p.name
    def run(*args,**opts):
        sp.run(list(args),check=True,cwd=project,**opts)
    run(sys.executable,'-B','check-report.py','total.log')
    if '--audit-only' not in sys.argv:
        run('lake','exe','cache','get')
        run('lake','build','+PaperAudit')
        with (project/'fresh.log').open('wb') as log:
            r=sp.run(['lake','env','lean','-j2','-DwarningAsError=true','Combined.lean'],cwd=project,stdout=log,stderr=sp.STDOUT)
        if r.returncode:
            print((project/'fresh.log').read_text()[-4000:],file=sys.stderr)
            raise SystemExit(r.returncode)
        run(sys.executable,'-B','check-report.py','fresh.log')
        print('Combined Lean proof replay passed.')
    else:
        print('Only stored records were checked. No new Lean process was run.')
