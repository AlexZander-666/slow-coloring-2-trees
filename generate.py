"""Positive witnesses for a truncated frontier. Every transition is rechecked in Lean."""
from pathlib import Path
from subprocess import run
from collections import Counter
import json, sys

def lower(g):
    return sum((row&((1<<i)-1))<<(20*i) for i,row in enumerate(g))
def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x-=b
def edges(g):
    for i,x in enumerate(g):
        for j in bits(x&((1<<i)-1)):
            yield i,j
def extend(g,i,j):
    assert g[i]>>j&1
    h=list(g)
    h[i]+=1<<len(h);h[j]+=1<<len(h);h.append((1<<i)+(1<<j))
    return tuple(h)
def canon(g):
    def root(x,y,p):
        pairs=[]
        for z in bits(g[x]&g[y]&~p):
            s,L=root(x,z,1<<y);t,R=root(z,y,1<<x)
            pairs.append(((s,t),(z,)+L+R))
        pairs.sort()
        return tuple(a for a,b in pairs),tuple(j for a,b in pairs for j in b)
    largest=max(i.bit_count() for i in g)
    def keys():
        for i,w in enumerate(g):
            if w.bit_count()==largest:
                for j in bits(w):
                    key,order=root(i,j,0)
                    yield key,(i,j)+order
    return min(keys())
def raw(g,k=0):
    return ' '.join(map(str,[len(g),k,*g]))+'\n'
def special():
    a={}
    for line in Path('minima.log').read_text().splitlines():
        n,s,tag,sep,*rows=line.split()
        if int(n) in (10,12):
            g=tuple(map(int,rows));a[canon(g)[0]]=g
    return a
def mapping(oc,op):
    f=[oc[op.index(i)] for i in range(len(oc))]
    return sum(x<<(5*i) for i,x in enumerate(f))
def solve(pool):
    inp=''.join(raw(g) for g,_ in pool.values())
    lines=run(['./makecases'],input=inp,text=True,stdout=-1,check=True).stdout.splitlines()
    assert len(lines)==len(pool)
    rec=[]
    for (g,o),line in zip(pool.values(),lines):
        v,c,t,w=line.split(maxsplit=3)
        rec.append(dict(g=g,code=lower(g),e=int(v),cost=int(c),k=int(t),term=w,branch=[]))
    return rec
def generate():
    out=Path('cases');out.mkdir(exist_ok=True)
    preset=special(); last=None; nmax=13
    for n in range(2,nmax+1):
        pool={}
        if n==2:pool[()]=((2,1),(0,1))
        else:
            for r in last:
                if r['e']==9: continue
                for i,j in edges(r['g']):
                    child=extend(r['g'],i,j);key,oc=canon(child)
                    if key not in pool:
                        rep=preset.get(key,child)
                        pool[key]=(rep,canon(rep)[1])
                    op=pool[key][1];g=pool[key][0]
                    P=mapping(oc,op)
                    f=[(P>>(5*i))&31 for i in range(n)]
                    assert sorted(f)==list(range(n))
                    assert all((g[i]>>j&1)==(child[f[i]]>>f[j]&1) for i in range(n) for j in range(i))
                    r['branch'].append([i,j,lower(g),P])
            (out/f'S{n-1}.json').write_text(json.dumps(last,separators=(',',':'))+'\n')
        solved=solve(pool)
        print(n,len(solved),'open',sum(r['e']<9 for r in solved),'weight',sum(r['cost'] for r in solved),'max',max(r['cost'] for r in solved),'targets',dict(Counter(r['k'] for r in solved)),flush=True)
        if n==12:assert {tuple(r['g']) for r in solved if r['e']<9}=={x for x in preset.values() if len(x)==12}
        if n==13:assert all(r['e']==9 for r in solved)
        last=solved
    (out/f'S{nmax}.json').write_text(json.dumps(last,separators=(',',':'))+'\n')
if __name__=='__main__': generate()
