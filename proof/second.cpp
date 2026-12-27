// Independent finite replay: refinement with an explicit edge-preserving
// bijection, and a three-symbol DP splitting on inclusion of one vertex.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
#include <fstream>
using namespace std;
constexpr int N=12, K=4096;
using Mask=unsigned;
using Label=uint64_t;
struct Graph {
  array<Mask,N> adj{};
  array<Label,N> color{};
  int n=0;
  Graph child(int x,int y)const{
    Graph h=*this; int z=h.n++;
    h.adj[z]=(1u<<x)|(1u<<y);
    h.adj[x]|=1u<<z;h.adj[y]|=1u<<z;
    return h;
  }
  Label refine(){
    for(int i=0;i<n;i++)color[i]=__builtin_popcount(adj[i]);
    for(int step=0;step<n;step++){
      auto old=color;
      for(int i=0;i<n;++i){
        Label s=0;
        for(Mask q=adj[i];q;q&=q-1){
          Label c=old[__builtin_ctz(q)];
          s+=c*c*15731ULL+17ULL*c+1;
        }
        color[i]=s^(old[i]*0x9e3779b97f4a7c15ULL);
      }
    }
    Label r=0;
    for(int i=0;i<n;i++)r+=color[i]*color[i]+3*color[i];
    return r;
  }
  // A color is only a rejection filter. Merging requires a full bijection.
  bool match(const Graph &h,int k,Mask unused,array<int,N>& mapto) const{
    if(k==n)return true;
    for(Mask q=unused;q;q&=q-1) {
      int b=__builtin_ctz(q);
      if(color[k]!=h.color[b])continue;
      int a=0;
      while(a<k && ((adj[k]>>a)&1)==((h.adj[b]>>mapto[a])&1))++a;
      if(a<k)continue;
      mapto[k]=b;
      if(match(h,k+1,unused^(1u<<b),mapto))return true;
    }
    return false;
  }
  int heavy()const{
    int biggest=0;
    for(int i=0;i<n;i++)if(__builtin_popcount(adj[i])==2)
      biggest=max(biggest,(int)count(adj.begin(),adj.begin()+n,adj[i]));
    return biggest;
  }
};
unsigned pos[K],cnt[K]; unsigned char f[531441];
int score(const Graph&g){
  const Mask maxu=(1u<<g.n)-1;
  f[0]=0;
  for(Mask u=1;u<=maxu;u++){
    unsigned i=pos[u], high=0;
    f[i]=100;
    for(Mask m=(0u-u)&u;m;m=(m-u)&u){
      Mask bit=m&-m, rest=m-bit;
      unsigned dont= f[i+pos[rest]];
      unsigned take= f[pos[u^bit]+pos[rest&~g.adj[__builtin_ctz(bit)]]];
      unsigned low=min(dont,take);
      f[i+pos[m]]=low;
      high=max(high,cnt[m]+low);
    }
    f[i]=high;
  }
  return f[pos[maxu]];
}
int main(){
  for(unsigned i=1;i<K;++i){pos[i]=pos[i/2]*3+i%2;cnt[i]=cnt[i/2]+i%2;}
  Graph base; base.n=2;base.adj[0]=2;base.adj[1]=1;
  vector<Graph> curr{base};
  cout<<"n count histogram minimum-group-sizes"<<endl;
  for(int n=2;n<=N;++n){
    map<int,vector<int>> hist;
    map<Label,vector<Graph>> idx;
    for(const Graph& g:curr){
      hist[score(g)].push_back(g.heavy());
      if(n<N)for(int j=0;j<n;++j)for(int i=0;i<j;++i)if(g.adj[j]>>i&1){
        Graph h=g.child(i,j);auto &group=idx[h.refine()];
        array<int,N> mapping{};
        if(none_of(group.begin(),group.end(),[&](const Graph& k){
          return h.match(k,0,(1u<<(n+1))-1,mapping);
        }))group.push_back(h);
      }
    }
    cout<<n<<" "<<curr.size();
    for(const auto& [s,group]:hist)cout<<" "<<s<<"x"<<group.size();
    cout<<" |";
    auto &low=hist.begin()->second;sort(low.begin(),low.end());
    for(int c:low)cout<<" "<<c;
    cout<<endl;
    curr.clear();
    for(const auto& [lab,group]:idx)curr.insert(curr.end(),group.begin(),group.end());
  }
}
