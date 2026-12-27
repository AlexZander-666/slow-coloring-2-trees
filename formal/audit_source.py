"""Derive a complete type and axiom inventory from the declaration headers."""
from pathlib import Path
import re
decl=re.compile(r"^(?:@\[[^\]]+\] )?(?:noncomputable )?(?:theorem|structure|def|inductive|instance)\s+([\w'.₀-₉]+)",re.M)
def collect():
    ans=[]
    for p in sorted(Path('Slow39').glob('*.lean')):
        raw=p.read_text()
        ns='Slow39.Local.' if ('namespace Slow39.Local\n' in raw or '\nnamespace Local\n' in raw) else 'Slow39.'
        for x in decl.findall(raw):ans.append(ns+x)
    ans.extend(['Slow39.score.eq_1','Slow39.Two.base','Slow39.Two.grow',
                'Slow39.GameValue.lister','Slow39.GameValue.painter','Slow39.GameValue.empty'])
    assert len(set(ans))==len(ans)
    return ans
views=['Two','Legal','Free','marks','replies','tri','tau','bound','need','Book','Question','Baseline',
       'GameValue','star','Small','Remnant','Local.Labelled','Local.Cert','Local.Works','Local.Target']
def source():
    text='''import Task39
import Slow39.Check
import Slow39.CertTest
import Slow39.ShapeTest

'''
    for x in views:text+=f'#print Slow39.{x}\n'
    for x in collect():text+=f'#check @{x}\n#print axioms {x}\n'
    return text
if __name__=='__main__':
    Path('Audit39.lean').write_text(source())
    print(len(collect()),'names')
