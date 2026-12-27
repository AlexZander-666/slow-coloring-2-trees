"""Offline, single-worker build in a new directory, followed by exact per-module replay.
Only external dependencies are read from the caller's prepared Git checkouts.
"""
from pathlib import Path
from datetime import datetime,timezone
import json, os, platform, resource, re, shutil, subprocess as sp, sys, tempfile, time
from hashlib import sha256
base=Path(__file__).resolve().parent
os.chdir(base)
sys.path.insert(0,str(base))
from read_audit import review,need
from audit_source import source

def digest(file): return sha256(Path(file).read_bytes()).hexdigest()
def dt(): return datetime.now(timezone.utc).isoformat()
def snapshot(root,paths):return {str(p):digest(root/p) for p in paths}
def usage():
    p=resource.getrusage(resource.RUSAGE_CHILDREN)
    return p.ru_utime,p.ru_stime,p.ru_maxrss
def logrun(tag,cmd,wd,**kw):
    tick=time.monotonic()
    u,v,_=usage()
    start=dt()
    p=sp.run(cmd,cwd=wd,env=env,capture_output=True,**kw)
    a,b,peak=usage()
    op=logs/(tag+'.log'); ep=logs/(tag+'.err')
    op.write_bytes(p.stdout);ep.write_bytes(p.stderr)
    record=dict(command=cmd,tag=tag,utc=start,elapsed=time.monotonic()-tick,user=a-u,system=b-v,
                cumulative_peak_kib=peak,exit=p.returncode,out=digest(op),err=digest(ep))
    with (logs/'operations.jsonl').open('a') as stream:print(json.dumps(record),file=stream)
    if p.returncode:
        print((p.stdout+p.stderr).decode()[:1200],flush=True)
        p.check_returncode()
    return p.stdout.decode().strip()
def checked_pins():
    pins=[]
    for p in json.loads(Path('lake-manifest.json').read_text())['packages']:
        package=root/p['name']
        git=['git','--no-optional-locks','-C',str(package)]
        head=sp.check_output(git+['rev-parse','HEAD'],text=True,env=env).strip()
        need(head==p['rev'],'wrong revision for '+p['name'])
        need(not sp.check_output(git+['status','--porcelain','--untracked-files=no'],env=env),
             'tracked changes in '+p['name'])
        need((package/'.lake/build/lib/lean').is_dir() or p['name']=='Cli','missing dependency '+p['name'])
        pins.append((p['name'],head))
    return sorted(pins)
def inOrder(files):
    paths={str(p.with_suffix('')).replace('/','.'):p for p in files if p.suffix=='.lean'}
    todo=set(paths);ordered=[]
    def visit(m):
        if m in ordered:return
        need(m in todo,'cycle or missing module '+m);todo.remove(m)
        for line in (base/paths[m]).read_text().splitlines():
            if line.startswith('import '):
                for other in line.split()[1:]:
                    if not other.startswith('Mathlib.'):visit(other)
        ordered.append(m)
    visit('Audit39')
    need(not todo,'excluded modules '+str(todo))
    need(all(not other.startswith(m+'.') for m in paths for other in paths),'ambiguous module prefix')
    return [(m,paths[m]) for m in ordered]
if __name__=='__main__':
    os.umask(0o077)
    start=dt()
    root=Path(os.environ.get('PKGROOT',base/'.lake/packages')).resolve(strict=True)
    path=Path(tempfile.mkdtemp(prefix='build-',dir=base))
    work=path/'source';work.mkdir()
    logs=path/'evidence';logs.mkdir()
    temp=path/'temp';temp.mkdir()
    print('Fresh directory:',path,flush=True)
    env={k:v for k,v in os.environ.items() if k not in ['LEAN_PATH','LEAN_SRC_PATH','LEAN_SYSROOT']}
    env.update(TMPDIR=str(temp),GIT_OPTIONAL_LOCKS='0',LEAN_NUM_THREADS='1',
               OMP_NUM_THREADS='1',OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1')
    version=logrun('version',['lean','--version'],base)
    need('version 4.33.1' in version,'unexpected Lean version')
    pins=checked_pins()
    env['LEAN_PATH']=os.pathsep.join([str(work)]+[str(root/p/'.lake/build/lib/lean') for p,h in pins])
    meta=dict(utc=start,machine=platform.machine(),system=platform.system(),kernel=platform.release(),
        version=version,root=str(root),pins=pins,lean=shutil.which('lean'),leanchecker=shutil.which('leanchecker'),
        py=platform.python_version(),cpus=sorted(os.sched_getaffinity(0)) if hasattr(os,'sched_getaffinity') else None)
    (logs/'environment.json').write_text(json.dumps(meta,indent=2)+'\n')
    print('Git pins OK:',len(pins),'using prebuilt dependencies.',flush=True)
    need(Path('Audit39.lean').read_text()==source(),'generated audit source differs')
    paths=sorted(Path('Slow39').glob('*.lean'))+[Path(p) for p in ('Task39.lean','Audit39.lean','lakefile.toml','lake-manifest.json','lean-toolchain','audit.sha256','rebuild.py','read_audit.py','audit_source.py')]
    initial=snapshot(base,paths)
    (logs/'sources.json').write_text(json.dumps(initial,indent=2)+'\n')
    for p in paths:
        if p.suffix=='.lean':
            need(not re.search(r'\b(?:sorry|admit|axiom|native_decide|unsafe|sorryAx|implemented_by|extern|run_tac|elab|macro|syntax)\b|#eval|debug.skipKernelTC',p.read_text()),'review source '+str(p))
        (work/p).parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(p,work/p)
    need(initial==snapshot(work,paths),'copy mismatch')
    ordered=inOrder(paths)
    for phase in ('build','replay'):
        for i,(m,p) in enumerate(ordered,1):
            print(dt(),phase,i,'/',len(ordered),m,flush=True)
            if phase=='build':
                need(not (work/p.with_suffix('.olean')).exists(),'pre-existing local object')
                cmd=['lean','-j1','-DwarningAsError=true','-o',str(p.with_suffix('.olean')),str(p)]
                logrun(phase+'-'+m,cmd,work)
                if m=='Audit39':
                    result=review(logs/'build-Audit39.log')
                    (logs/'records.json').write_text(json.dumps(result,ensure_ascii=False,indent=1)+'\n')
            else:
                cmd=['leanchecker','-v',m]
                info=logrun(phase+'-'+m,cmd,work)
                need(info=='replaying '+m,'incomplete replay of '+m)
        need(initial==snapshot(base,paths)==snapshot(work,paths),'source changed')
        need(pins==checked_pins(),'checkout changed')
    actions=[json.loads(s) for s in (logs/'operations.jsonl').read_text().splitlines()]
    need(len(actions)==1+2*len(ordered) and all(x['exit']==0 for x in actions),'operation mismatch')
    totals=dict(start=start,end=dt(),status='PASS',modules=len(ordered),records=len(result),
        operations=len(actions),phases={p:{k:round(sum(x[k] for x in actions if x['tag'].startswith(p+'-')),3)
        for k in ('user','system','elapsed')} for p in ('build','replay')},maxrss=usage()[2])
    (logs/'result.json').write_text(json.dumps(totals,indent=2)+'\n')
    print(json.dumps(totals),flush=True)
