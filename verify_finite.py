"""Standalone positive lower-bound replay. No solver, full-game table, or Lean needed.

This checker enumerates the independent replies to each witnessed mark directly.
The stored ranks 'e' and cost estimates 'cost' never participate in verification.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
from copy import deepcopy
import re,json

def require(test,msg):
    if not test:raise ValueError(msg)

def parse(term):
    stream=re.findall(r'[(]|[)]|[.][a-z]+|[0-9]+|[^\s]',term)[::-1]
    def read():
        kind=stream.pop()
        if kind=='.z':return ('z',)
        require(kind=='(','missing (')
        tag=stream.pop()
        numbers,children={'.e':(2,0),'.t':(3,0),'.p':(2,2),'.h':(2,1),'.r':(0,1),'.b':(2,2)}[tag]
        data=tuple(int(stream.pop()) for j in range(numbers))
        terms=tuple(read() for j in range(children))
        require(stream.pop()==')','missing )')
        return (tag[1:],*data,*terms)
    value=read()
    require(not stream,'unexpected trailing term')
    return value

def prove(g,t,stats):
    def edge(i,j):return (g[i]>>j)&1
    def take(U,w):return frozenset(i for i in U if w>>i&1)
    def lower(U,t):
        typ,*a=t
        if typ=='z':return 0
        if typ in ('e','t'):
            require(set(a)<=U and all(edge(i,j) for i,j in combinations(a,2)),'not a clique')
            return len(a)*(len(a)-1)//2
        if typ=='p':
            mask,left,p,q=a;W=take(U,mask)
            b=lower(W,p)
            require(b>=left,'left allocation unsupported')
            return b+lower(U-W,q)
        require(typ=='h','unexpected claim')
        w,i,b=a
        M=take(U,w)
        require(i in M,'invalid mark')
        stats['marks']+=1
        def branches(R,p):
            op,*data=p
            if op=='z':return [(R,0)]
            if op=='r':return [(R,lower(U-R,data[0]))]
            require(op=='b','invalid split')
            x,y,P,Q=data
            require(x in R and y in R and edge(x,y),'invalid response edge')
            return branches(R-{x},P)+branches(R-{y},Q)
        blocks=branches(M,b)
        pays=[]
        for size in range(1,len(M)+1):
            for labels in combinations(M,size):
                if any(edge(i,j) for i,j in combinations(labels,2)):continue
                I=set(labels)
                stats['legal replies']+=1
                stats['multiple replies']+=int(size>1)
                # A block may cover many replies. Actual U-I always contains U-R.
                values=[v for R,v in blocks if I<=R]
                require(values,'a legal response was missed')
                pays.append(len(M)-size+max(values))
        return min(pays)
    return lower(frozenset(range(len(g))),t)

def special(g):
    # At order 12 we need only a 7-ear fan or the separating pair of arms.
    if max(Counter(x for x in g if x.bit_count()==2).values(),default=0)>=7:return 'seven'
    for a,b in ((i,j) for i in range(12) for j in range(12) if g[i]>>j&1):
        centers=[z for z in range(12) if g[z]>>a&g[z]>>b&1]
        if len(centers)!=2:continue
        x,y=centers
        X={z for z in range(12) if g[z]==(1<<a)|(1<<x)}
        Y={z for z in range(12) if g[z]==(1<<a)|(1<<y)}
        if len(X)==len(Y)==4 and len(X|Y|{a,b,x,y})==12:
            # Construction below verifies that the entire graph has exactly 21 edges.
            return 'twin'
    raise ValueError('unexplained 12-vertex form')

def replay(layers,verbose=True):
    start=(2,1<<20);reached={start};stats=Counter()
    def code(g):return sum((w&((1<<i)-1))<<(20*i) for i,w in enumerate(g))
    bank={}
    for n,rows in layers.items():
        for row in rows:
            g=row['g'];key=(n,code(g))
            require(len(g)==n and key not in bank and key[1]==row['code'],'invalid representative')
            require(all(0<=w<1<<n and not w>>i&1 for i,w in enumerate(g)),'invalid adjacency')
            require(all((w>>j&1)==(g[j]>>i&1) for i,w in enumerate(g) for j in range(n)),'asymmetry')
            bank[key]=row
    for key in sorted(bank):
        n,idx=key;r=bank[key];g=r['g'];k=r['k']
        require(key in reached,'orphan')
        U=range(n)
        need=(1,3,3,3,5,5,5,7,7,7,7,9)[n-2]
        require(k>=need and prove(g,parse(r['term']),stats)>=k,'target not achieved')
        if n==10 and k<8:
            require(g==[1022,1021]+[3]*8,'low order-10 non-book')
            stats['book10']+=1
        if n==12 and k<9:stats[special(g)]+=1
        E={(j,i) for i,j in combinations(U,2) if g[i]>>j&1}
        require(len(E)==2*n-3,'wrong graph size')
        if k>=9:
            require(not r['branch'],'extra branches beyond cutoff')
            stats['closed at nine']+=1
            continue
        remaining=E.copy()
        for i,j,t,p in r['branch']:
            require((i,j) in remaining,'duplicate or non-edge')
            remaining.remove((i,j))
            h=g.copy()
            h[i]|=1<<n;h[j]|=1<<n;h.append((1<<i)|(1<<j))
            named=(n+1,t)
            child=bank[named]['g'];f=[(p>>(5*e))&31 for e in range(n+1)]
            require(sorted(f)==list(range(n+1)),'not a permutation')
            require(all((child[a]>>b&1)==(h[f[a]]>>f[b]&1)
                        for a,b in combinations(range(n+1),2)),'not adjacency preserving')
            reached.add(named);stats['all one-step extensions']+=1
        require(not remaining,'missing old edge')
    require(start in bank and len(bank)==len(reached),'incomplete coverage')
    if verbose:print('OK',len(bank),'representatives',dict(stats))
    return stats

if __name__=='__main__':
    data={n:json.loads((Path(__file__).resolve().parent/f'cases/S{n}.json').read_text()) for n in range(2,14)}
    stats=replay(data)
    for fault in ('missing edge','wrong permutation','excessive credit','wrong response'):
        sub={**data,2:deepcopy(data[2])}
        base=sub[2][0]
        if fault=='missing edge':base['branch'].clear()
        elif fault=='wrong permutation':base['branch'][0][3]=0
        elif fault=='excessive credit':base['k']=2
        elif fault=='wrong response':base['term']='(.h 3 0 (.b 0 0 .z .z))'
        try:replay(sub,False)
        except ValueError as e:print('correctly refused',fault,str(e))
        else:raise RuntimeError('accepted mutation '+fault)
