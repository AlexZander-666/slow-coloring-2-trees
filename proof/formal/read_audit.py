"""Strictly parse the type and transitive axiom record, in the requested order."""
import hashlib, re
from collections import Counter
from pathlib import Path

AXIOM = re.compile(r"^'([^'\n]+)' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]*)\])[ \t]*$",re.M)
EXPECTED = {'propext','Classical.choice','Quot.sound'}

def need(ok,why):
    if not ok: raise ValueError(why)

def verify_names(raw, names):
    matches = list(AXIOM.finditer(raw))
    need(len(names)==len(set(names))>0,'bad inventory')
    need([m[1] for m in matches]==list(names),'missing, repeated, out of order or incomplete axiom entry')
    need(len(re.findall(r"^'",raw,re.M))==len(matches),'malformed heading')
    result=[]; end=0
    for ix,m in enumerate(matches):
        name=m[1]
        ty=raw[end:m.start()].strip()
        if not ix:
            header=re.search(r'^@?'+re.escape(name)+r' : ',ty,re.M)
            need(header,'first type missing')
            ty=ty[header.start():]
        need(re.match(r'^@?'+re.escape(name)+r' : \S',ty),'wrong type heading '+name)
        need(all(line.startswith(' ') for line in ty.splitlines()[1:]),'unexpected output inside type '+name)
        vals=[] if m[2] is None else [s.strip() for s in m[2].split(',')]
        need(len(set(vals))==len(vals) and set(vals)<=EXPECTED,'unexpected axiom '+name+' '+str(vals))
        result.append((name,ty,vals))
        end=m.end()
    need(not raw[end:].strip(),'unexpected final lines')
    return result

def check(raw,names,expected):
    result=verify_names(raw,names)
    need(hashlib.sha256(raw.encode()).hexdigest()==expected,'type or output differs from the reference')
    return result

def controls(raw,names,expected):
    ax="[propext, Classical.choice, Quot.sound]"
    wrapped=raw.replace(ax,"[propext,\n Classical.choice,\n Quot.sound]",1)
    need(verify_names(wrapped,names)==verify_names(raw,names),'multiline positive failed')
    pair="'Slow39.tri_zero' does not depend on any axioms"
    tests={
      'foreign':wrapped.replace(' Quot.sound]', ' sorryAx]',1),
      'truncated':wrapped.replace(' Quot.sound]', ' Quot.sound',1),
      'omitted':raw.replace(pair,'',1),
      'repeated':raw.replace(pair,pair+'\n'+pair,1),
      'wrong-label':raw.replace(pair,pair.replace('tri_zero','tri_succ'),1),
      'wrong-main-type':raw.replace('@Slow39.task39 : ∀','@Slow39.task39 : ∃',1),
      'wrong-helper-type':raw.replace('Slow39.tri_zero : Slow39.tri 0 = 0','Slow39.tri_zero : Slow39.tri 0 = 1',1),
      'wrong-definition':raw.replace('fun {V} G M I => I.Nonempty','fun {V} G M I => True',1),
    }
    for tag,bad in tests.items():
        need(bad!=raw,'mutation did not apply '+tag)
        try:check(bad,names,expected)
        except ValueError as e: print('correctly refused',tag,str(e)[:110])
        else: raise ValueError('mutation accepted '+tag)
    print('OK multiline control and',len(tests),'adversarial audit inputs')

def review(path):
    raw=Path(path).read_text()
    names=re.findall(r'^#print axioms (\S+)$',Path('Audit39.lean').read_text(),re.M)
    expected=Path('audit.sha256').read_text().split()[0]
    data=check(raw,names,expected)
    print(len(data),'kernel axiom records with full type, sha256',expected)
    print(dict(Counter(tuple(ax) for _,_,ax in data)))
    controls(raw,names,expected)
    return data

if __name__=='__main__':
    import sys
    review(sys.argv[1])
