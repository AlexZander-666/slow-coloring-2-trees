"""Rebuild the literal finite game, including nonmaximal replies."""
from functools import lru_cache
from itertools import combinations
from math import isqrt
def sub(X):
    v=X
    while v:
        yield v
        v=(v-1)&X
def trace(n,edges,first=None,single=False):
    full=(1<<n)-1
    legal={v for v in sub(full) if not any(v>>i&v>>j&1 for i,j in edges) and (not single or v.bit_count()==1)}
    @lru_cache(None)
    def s(X):
        return max((value(X,M)[0] for M in sub(X)),default=0)
    def value(X,M):
        a={I:M.bit_count()+s(X^I) for I in sub(M) if I in legal}
        return min(a.values()),a
    return s(full), (value(full,first) if first is not None else None)
def tau(x): return (isqrt(8*x+1)-1)//2
def book(n):return [(0,1)]+[(x,i) for i in range(2,n) for x in range(2)]
def path2(n):return [(x,y) for x,y in combinations(range(n),2) if y-x<=2]
if __name__=='__main__':
    p=[(0,1),(1,2)]
    p3=trace(3,p,5); bad=trace(3,p,5,True)
    print('P3, M=101, full and (min score,{reply mask:score})',p3, 'singleton only',bad)
    assert p3==(4,(3,{5:3,4:5,1:5})) and bad==(6,(5,{4:5,1:5}))
    s5=trace(5,book(5))[0];p5=trace(5,path2(5))[0]
    print('star5 path-square5',s5,p5,'domain?',3!=tau(3)*(tau(3)+1)//2)
    assert (s5,p5)==(10,9)
    for n in range(2,10):
        z=trace(n,book(n))[0]; y=trace(n,path2(n))[0]
        assert z==n+1+2*tau(n-2)
        print(n,z,y)
