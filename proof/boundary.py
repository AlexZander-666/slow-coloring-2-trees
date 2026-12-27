"""Check the exceptional shapes needed by the two-terminal reduction."""
from pathlib import Path
from itertools import combinations
from math import comb
import json
from control import trace,book

def edge_list(n,adj):
    assert len(adj)==n and all(0<=a<1<<n and (a>>i)&1==0 for i,a in enumerate(adj))
    assert all((adj[i]>>j)&1==(adj[j]>>i)&1 for i,j in combinations(range(n),2))
    return [(i,j) for i,j in combinations(range(n),2) if (adj[i]>>j)&1]
def special(adj):
    # Edge ab with x,y attached on ab. Four ears on ax, four on ay.
    n=len(adj)
    if n!=12:return False
    full=(1<<n)-1
    for a in range(n):
        if adj[a]!=full^(1<<a):continue
        for b in range(n):
            if adj[b].bit_count()!=3:continue
            x,y=[i for i in range(n) if i!=a and (adj[b]>>i)&1]
            if (adj[x]>>y)&1:continue
            if all(adj.count((1<<a)|(1<<z))==4 for z in [x,y]):
                return (a,b,x,y)
    return False

def tiny(c,p,q):
    n=c+1+p+q
    ed=list(combinations(range(c),2))+[(0,c),(1,c)]
    for i in range(c+1,n):
        ed.extend([(c,i),(int(i>c+p),i)])
    return trace(n,ed)[0]
def check(with_source=False):
    sizes={}
    raws=Path('table.log').read_text().splitlines()[1:]
    assert [int(l.split()[0]) for l in raws]==list(range(2,13))
    for line in raws:
        n,count,labeled,lo,st,path,hi,*hist=line.split()
        n,count,labeled,lo,st,path,hi=map(int,(n,count,labeled,lo,st,path,hi))
        values={int(p):int(q) for p,q in (h.split('x') for h in hist)}
        assert min(values)==lo and max(values)==hi and sum(values.values())==count
        if n>=4:assert labeled==comb(n,2)*(2*n-3)**(n-4)
        sizes[n]=(lo-n,values[lo],st-n)
    assert sizes[10]==(7,1,7) and sizes[11]==(7,1,7)
    assert sizes[12]==(8,3,9)
    print('order 10,11: only the book realizes minimum excess 7')
    classes=[]
    for line in Path('minima.log').read_text().splitlines():
        n,s,d,_,*adj=line.split()
        if n!='12':continue
        adj=list(map(int,adj))
        e=edge_list(12,adj)
        assert int(s)==20 and len(e)==21
        assert all(len([j for j in range(i) if adj[i]>>j&1])==2 and
          ((lambda p,q:adj[p]>>q&1)(*[j for j in range(i) if adj[i]>>j&1])) for i in range(2,12))
        m=max(adj.count(a) for a in adj if a.bit_count()==2)
        shape=special(adj)
        assert m>=7 or shape
        assert m==int(d.split('=')[1])
        classes.append(m)
        print('order 12 minimum, largest ear group',m,'special (a,b,x,y)',shape)
    assert sorted(classes)==[4,7,8]
    for c,p,q in [(3,2,2),(3,3,1),(2,3,2)]:
        s=tiny(c,p,q)
        assert s==15
        print('eight-vertex remainder',c,p,q,s)
    assert tiny(2,4,1)==14
    print('negative control for changing one support: (2,4,1) = 14')
    if not with_source:return
    rows=json.load(open('public/table.json'))['rows'];author=Path('public/search-output.txt').read_text()
    for line in raws[3:]:
        n,c,total,lo,z,p,hi=map(int,line.split()[:7])
        row=next(x for x in rows if x['k']==2 and x['n']==n)
        assert [row[f] for f in ('number','smallest','star_like','path_like','largest')]==[c,lo,z,p,hi]
        assert f'k = 2, n = {n}: {c} graphs read, {c} used, smallest value {lo}, largest value {hi}\n   labeled k-trees: {total}, complete' in author
    print('author data and recorded labeled counts agree')
if __name__=='__main__':
    import sys
    assert sys.argv[1:] in ([],['--with-author-snapshots'],['--from-game'])
    check('--with-author-snapshots' in sys.argv)
