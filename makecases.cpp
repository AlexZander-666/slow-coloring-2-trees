// Untrusted witness producer. No generated answer is used without Lean verification.
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
#include <string>
using namespace std;
constexpr int N=13,L=1<<N;
using G=array<int,N>;
int bit(int x){return x&-x;}
int idx(int x){return __builtin_ctz(x);}
int cnt(int x){return __builtin_popcount(x);}
struct Mark {int len=0,cost=0,x=0,y=0;};
// An upper estimate of certificate size, never an assumption about the game.
struct Plan {int cost=0,part=0,a=0,mark=0,leaf=0;};
int E[L],P[L],Q[L],seen[L],Z[L];
Plan recipe[L][10]; Mark val[L];
void init(const G&g,int n){
  int lim=1<<n;
  for(int u=1;u<lim;u++){
    int x=bit(u),t=u^x,v=g[idx(x)]&t;
    if(v)P[u]=x,Q[u]=bit(v);else P[u]=P[t],Q[u]=Q[t];
    auto &z=Z[u];z=Z[t];
    if(!z&&P[v])z=x|P[v]|Q[v];
    if(!z)for(int b=v;b;b-=bit(b)){
      int y=bit(b),r=g[idx(y)]&v;
      if(r){z=x|y|bit(r);break;}
    }
  }
  for(int u=1;u<lim;u++){
    int best=0;
    for(int m=(-u)&u;m;m=(m-u)&u){
      val[m].len=P[m]?1+min(val[m^P[m]].len,val[m^Q[m]].len):E[u^m];
      best=max(best,val[m].len);
      if(best>=9){best=9;break;}
    }
    E[u]=best; seen[u]=0;
  }
}
int weight(int u,int k){return k<=0?0:recipe[u][k].cost;}
void plan(const G&g,int u){
  if(!u||seen[u])return;
  seen[u]=1;
  for(int b=u;b;b^=bit(b))plan(g,u^bit(b));
  int cap=min(9,E[u]),free=Z[u]?3:P[u]?1:0;
  for(int k=1;k<=cap;k++){
    auto &p=recipe[u][k]; p=Plan{1000000};
    if(k<=free){p=Plan{1,0,0,0,k==1?(P[u]|Q[u]):Z[u]};continue;}
    for(int b=u;b;b-=bit(b)){
      int t=u^bit(b);
      if(E[t]>=k && weight(t,k)<p.cost)p=Plan{weight(t,k),t,k};
    }
    // Splits. The first operand can receive all the credit (monotonicity).
    for(int t=(u-1)&u;t>u/2;t=(t-1)&u){
      int s=u^t;
      for(int a=max(1,k-E[s]);a<=min(k-1,E[t]);a++){
        int z=1+weight(t,a)+weight(s,k-a);
        if(z<p.cost)p=Plan{z,t,a};
      }
    }
  }
  if(cap<=free)return;
  // For fixed u, d=k-|M| is invariant along the edge splits in the reply tree.
  // Compute the cheapest witnesses for all requested d, skipping improper states.
  for(int d=1-cnt(u);d<=cap-2;d++){
    for(int m=(-u)&u;m;m=(m-u)&u){
      int k=cnt(m)+d;
      auto &v=val[m];
      v.cost=1000000; v.x=v.y=0;
      if(k<=0){v.cost=1;continue;}
      if(k>cap)continue;
      if(E[u^m]>=k)v.cost=1+weight(u^m,k);
      if(P[m] && v.cost>3)for(int b=m;b;b^=bit(b)){
        int x=bit(b), q=g[idx(x)]&m&(x-1);
        for(;q;q-=bit(q)){
          int y=bit(q),c=1+val[m^x].cost+val[m^y].cost;
          if(c<v.cost)v.cost=c,v.x=x,v.y=y;
        }
      }
      if(v.cost+1<recipe[u][k].cost)recipe[u][k]=Plan{v.cost+1,0,0,m};
    }
  }
  for(int k=1;k<=cap;k++)assert(recipe[u][k].cost<1000000);
}
string sn(int x){return " "+to_string(x);}
string witness(const G&,int,int);
string reply(const G&g,int u,int m,int k){
  if(k<=0)return " .z";
  auto &v=val[m];
  if(!v.x)return " (.r"+witness(g,u^m,k)+")";
  return " (.b"+sn(idx(v.x))+sn(idx(v.y))+reply(g,u,m^v.x,k-1)+reply(g,u,m^v.y,k-1)+")";
}
string witness(const G&g,int u,int k){
  if(k<=0)return " .z";
  assert(k<=E[u]);auto p=recipe[u][k];
  if(int z=p.leaf){
    string out=cnt(z)==2?" (.e":" (.t";
    for(;z;z-=bit(z))out+=sn(idx(z));
    return out+")";
  }
  if(p.part){
    if(p.a==k)return witness(g,p.part,k);
    return " (.p"+sn(p.part)+sn(p.a)+witness(g,p.part,p.a)+witness(g,u^p.part,k-p.a)+")";
  }
  int m=p.mark;assert(m);
  // Recreate the split itself. State for fixed k-|m| is local to this response.
  // Preserve it while descending into child games.
  vector<pair<int,Mark>> saved;
  for(int t=(-m)&m;t;t=(t-m)&m){
    saved.push_back({t,val[t]});int b=cnt(t)+k-cnt(m);
    auto &v=val[t];v.cost=1000000;v.x=0;
    if(b<=0){v.cost=1;continue;}
    if(E[u^t]>=b)v.cost=1+weight(u^t,b);
    if(P[t] && v.cost>3)for(int c=t;c;c-=bit(c)){
      int x=bit(c);
      for(int q=g[idx(x)]&t&(x-1);q;q-=bit(q)){
        int y=bit(q),z=1+val[t^x].cost+val[t^y].cost;
        if(z<v.cost)v.cost=z,v.x=x,v.y=y;
      }
    }
  }
  assert(val[m].cost+1==p.cost);
  string ans=" (.h"+sn(m)+sn(idx(m))+reply(g,u,m,k)+")";
  for(auto [t,v]:saved)val[t]=v;
  return ans;
}
int main(){
  int n,k;
  G g{};
  while(cin>>n>>k){
    for(int i=0;i<n;i++)cin>>g[i];
    init(g,n);
    int u=(1<<n)-1, z=E[u];
    if(!k)k=z>=9?9:n==2?1:n<=5?3:n<=8?5:n==10?min(z,8):7;
    assert(z>=k && k<=9);
    plan(g,u);
    cout<<z<<" "<<weight(u,k)<<" "<<k<<witness(g,u,k)<<"\n";
  }
}
