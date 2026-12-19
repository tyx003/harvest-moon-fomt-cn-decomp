#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

// ROM-proven resource-cache ownership and STLport allocator/tree/map layering.
// Iterator increment uses the actual node-in/node-out ROM ABI, unlike the
// installed STLport iterator-address API. No volatile storage or register pins.
extern "C" void func_080CFAE4(void*);
struct NodeBase756 {bool color;NodeBase756 *parent,*left,*right;};
extern "C" NodeBase756 *func_080E22C8(NodeBase756*);
extern "C" void func_080E22FC(void*,NodeBase756*);
extern "C" void func_080E2328(void*,NodeBase756*);
struct TileToken756 {u32 value;};
struct PaletteToken756 {u32 value;};
template<class Token>struct Pair756 {const u8 *key;Token second;};
template<class Token>struct Node756:NodeBase756 {Pair756<Token> value;};
template<class T>struct Allocator756 {
 void deallocate(T*p,u32){if(p)func_080CFAE4(p);}
};
template<class T>struct AllocProxy756:Allocator756<T> {T*data;};
struct Compare756 {bool operator()(const u8*a,const u8*b)const{return a<b;}};
template<class Token>struct TreeBase756 {
 AllocProxy756<Node756<Token> > header;
 ~TreeBase756(){header.deallocate(header.data,1);}
};
template<class Token>struct Iterator756 {
 NodeBase756 *node;
 Iterator756(NodeBase756*n):node(n){}
 Iterator756(const Iterator756&i):node(i.node){}
 Pair756<Token>&operator*()const{return ((Node756<Token>*)node)->value;}
 Iterator756&operator++(){node=func_080E22C8(node);return *this;}
 bool operator!=(const Iterator756&other)const{return node!=other.node;}
};
template<class Token>struct Tree756:TreeBase756<Token> {
 u32 count;
 Compare756 compare;
 typedef Node756<Token>*Link;
 Link&Root()const{return (Link&)this->header.data->parent;}
 Link&Leftmost()const{return (Link&)this->header.data->left;}
 Link&Rightmost()const{return (Link&)this->header.data->right;}
 void Erase(NodeBase756*);
 void Clear(){
  if(count){Erase(Root());Leftmost()=this->header.data;
   Root()=0;Rightmost()=this->header.data;count=0;}
 }
 ~Tree756(){Clear();}
 Iterator756<Token>begin(){return Iterator756<Token>(this->header.data->left);}
 Iterator756<Token>end(){return Iterator756<Token>(this->header.data);}
};
template<>inline void Tree756<TileToken756>::Erase(NodeBase756*n){func_080E22FC(this,n);}
template<>inline void Tree756<PaletteToken756>::Erase(NodeBase756*n){func_080E2328(this,n);}
template<class Token>struct Map756 {
 Tree756<Token>tree;
 typedef Iterator756<Token>iterator;
 iterator begin(){return tree.begin();}
 iterator end(){return tree.end();}
};
struct TilePoolRef756 {
 void *manager;
 ~TilePoolRef756();
 void Release(u32);
};
struct PalettePoolRef756 {
 void *manager;
 ~PalettePoolRef756();
 void Release(u32);
};
struct CacheData756 {
 TilePoolRef756 tiles;
 Map756<TileToken756>tileMap;
 PalettePoolRef756 palettes;
 Map756<PaletteToken756>paletteMap;
 ~CacheData756(){
  for(Map756<TileToken756>::iterator i=tileMap.begin(),last=tileMap.end();i!=last;++i)
   tiles.Release((*i).second.value);
  for(Map756<PaletteToken756>::iterator i=paletteMap.begin(),last=paletteMap.end();i!=last;++i)
   palettes.Release((*i).second.value);
 }
};
struct ResourceCache {
 CacheData756 *data;
 virtual ~ResourceCache();
};
ResourceCache::~ResourceCache(){delete data;}

// Public C name retained as a name-only alias of the compiler-emitted destructor.
extern "C" void func_0807532C(ResourceCache*, int) __attribute__((alias("_._13ResourceCache")));
