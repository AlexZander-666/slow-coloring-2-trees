// Independent exact enumeration of unlabelled 2-trees. Single thread, order <=12.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
constexpr int N=12,L=1<<N;
using G=array<int,N>;
using ll=long long;
int bit(int x){return x&-x;}
int ix(int x){assert(x);return __builtin_ctz(x);}
ll fac(int n){ll y=1;while(n)y*=n--;return y;}
string root(const G&g,int x,int y,int parent,ll&aut){
  vector<string> sons;
  for(int a=g[x]&g[y]&~parent;a;a^=bit(a)){
    int z=ix(a);
    string left=root(g,x,z,1<<y,aut);
    string right=root(g,z,y,1<<x,aut);
    sons.push_back(left+right);
  }
  sort(sons.begin(),sons.end());
  string key="(";int rep=1;
  for(size_t i=0;i<sons.size();++i){
    if(i&&sons[i]==sons[i-1])aut*=++rep;else rep=1;
    key+=sons[i];
  }
  return key+")";
}
pair<string,ll> canon(const G&g,int n){
  string best; ll stabilizer=0;int ways=0;int mx=0;
  for(int x=0;x<n;++x)mx=max(mx,__builtin_popcount(g[x]));
  for(int x=0;x<n;++x)if(__builtin_popcount(g[x])==mx)
   for(int bag=g[x];bag;bag^=bit(bag)){
    ll a=1;string key=root(g,x,ix(bag),0,a);
    assert((int)key.size()==2*(2*n-3));
    if(!ways||key<best){best=key;stabilizer=a;ways=1;}
    else if(key==best){assert(a==stabilizer);++ways;}
   }
  return {best,stabilizer*ways};
}
int pc[L],v[L],a[L],b[L],h[L];
int value(const G&g,int n){
  int lim=1<<n;
  for(int m=1;m<lim;m++){
    int x=bit(m),l=m^x,e=g[ix(x)]&l;
    if(e){a[m]=x;b[m]=bit(e);}
    else {a[m]=a[l];b[m]=b[l];}
  }
  v[0]=0;
  for(int u=1;u<lim;u++){
    int c=0,w=bit(u);
    while(w){int x=bit(w);c|=x;w=(w|g[ix(x)])&u&~c;}
    if(c!=u){v[u]=v[c]+v[u^c];continue;}
    int best=0;
    for(int m=(-u)&u;m;m=(m-u)&u){
      h[m]=a[m]?min(h[m^a[m]],h[m^b[m]]):v[u^m];
      best=max(best,pc[m]+h[m]);
    }
    v[u]=best;
  }
  return v[lim-1];
}
G add(G g,int x,int y,int z){
  assert(g[x]&(1<<y));assert(!g[z]);
  g[z]=(1<<x)|(1<<y);g[x]|=1<<z;g[y]|=1<<z;return g;
}
int main(){
  for(int i=0;i<L;++i)pc[i]=__builtin_popcount(i);
  G base={2,1},star=base,path=base;
  map<string,pair<G,ll>> pool;
  pool["()"]={base,2};
  cout<<"n count labeled min star path2 max histogram"<<endl;
  for(int n=2;n<=N;++n){
    map<string,pair<G,ll>> nxt;map<int,int> hist;ll labelled=0;
    for(auto& row:pool){
      const auto& g=row.second.first;
      ll a=row.second.second;assert(fac(n)%a==0);labelled+=fac(n)/a;
      int score=value(g,n);
      ++hist[score];
      if((n==12&&score==20)||(n==10&&score==17)||(n==8&&score==14)||(n==9&&score==16)){
       map<int,int> leaves;
       for(int z=0;z<n;++z)if(pc[g[z]]==2)++leaves[g[z]];
       int hi=0;for(auto [x,num]:leaves)hi=max(hi,num);
       cerr<<n<<" "<<score<<" max_ears="<<hi<<" adj";
       for(int z=0;z<n;++z){cerr<<" "<<g[z];}
       cerr<<endl;
      }
      if(n<N)for(int x=0;x<n;++x)for(int y=x+1;y<n;++y)if(g[x]>>y&1){
        G child=add(g,x,y,n);auto k=canon(child,n+1);
        nxt.emplace(k.first,make_pair(child,k.second));
      }
    }
    ll expected=n==2?1:n*(n-1)/2;
    for(int i=0;i<n-4;++i)expected*=2*n-3;
    if(n==3)expected=1;
    assert(labelled==expected);
    cout<<n<<" "<<pool.size()<<" "<<labelled<<" "<<hist.begin()->first<<" "<<value(star,n)<<" "<<value(path,n)<<" "<<hist.rbegin()->first;
    for(auto [val,mult]:hist)cout<<" "<<val<<"x"<<mult;
    cout<<endl;
    if(n<N){star=add(star,0,1,n);path=add(path,n-2,n-1,n);}
    pool.swap(nxt);
  }
}
