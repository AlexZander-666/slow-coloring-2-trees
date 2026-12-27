"""Check the induction inequalities for u = 4 through 9. The article uses u = 5 through 9."""
from math import isqrt
from itertools import combinations_with_replacement
from collections import Counter

def t(u):return u*(u+1)//2
def tau(x):
    assert x>=0
    j=(isqrt(1+8*x)-1)//2
    assert t(j)<=x<t(j+1)
    return j
def A(r):
    assert r>=0
    return 1+2*(tau(r-1) if r>=2 else r)
def pair(u,m,l):
    r=t(u)+1
    z=r-m-l-2
    assert z>=0 and 1<=m<=l<=2*u-2
    target=1+2*u
    branches={}
    for x,y in [(m,l),(l,m)]:
        h=r-x-1
        branches['star'+str(x)]=A(h)+tau(x)
        # It suffices to mark exactly ceil(x/2) of the larger group.
        p=(x+1)//2
        assert p<u
        after_endpoint=max(tau(r),tau(x)+tau(h),tau(x)+tau(y)+tau(z))
        cases=[(p+2-i)+A(r-i) for i in range(1,p+1)]
        cases.extend([p+1+A(h),p+1+after_endpoint])
        branches['edge'+str(x)]=min(cases)
    branches['both']=A(z)+tau(m)+tau(l)
    return [k for k,v in branches.items() if v>=target]
def exceptions(u):
    dist=Counter();miss=[]
    for m,l in combinations_with_replacement(range(1,2*u-1),2):
        z=t(u)+1-m-l-2
        if z<0: continue
        ok=pair(u,m,l)
        if not ok:miss.append((m,l));dist['gap']+=1
        else:dist[ok[0].rstrip('0123456789')]+=1
    return miss,dist
expected={4:[(1,2),(1,4),(2,2),(2,4),(2,5),(4,4),(4,5)],
          5:[(1,5),(2,2),(2,5),(5,5)]}
if __name__=='__main__':
    for u in range(4,10):
        miss,dist=exceptions(u)
        print('u',u,'pairs',sum(dist.values()),'first passing branch',dict(dist),'exceptions',miss)
        assert miss==expected.get(u,[])
    # Decision boundaries of the infinite part, deliberately decrease one credit.
    for k in (3,4,5,6,7,8,9,10,11):
        assert tau(t(k)-1)==k-1 and tau(t(k))==k and tau(t(k)+1)==k
        assert A(t(k))==2*k-1 and A(t(k)+1)==2*k+1
    assert tau(9)==3<4==tau(10)
    assert A(t(10)+1-19)+tau(10)==21
    assert A(t(10)+1-20)+tau(10)<21
    print('threshold controls OK')
