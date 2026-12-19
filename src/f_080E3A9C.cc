#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef unsigned int u32;
struct Node {u32 color;Node *parent,*left,*right;int key;};
extern "C" void*func_080E1AF4(void*);
struct Iterator {Node*node;Iterator(Node*p):node(p){} Iterator(const Iterator&i):node(i.node){} Iterator&operator--(){node=(Node*)func_080E1AF4(node);return *this;} bool operator==(const Iterator&i)const{return node==i.node;}};
struct Result {Iterator first;bool second;Result(const Iterator&a,bool b):first(a),second(b){}};
struct Tree {u32 unused;Node*head;};
extern "C" Iterator func_080E39DC(Tree*,Node*,Node*,const int&,int);
static inline bool less(const int&a,const int&b){return a<b;}
extern "C" Result func_080E3A9C(Tree*t,const int&v){Node*y=t->head;Node*x=y->parent;bool comp=true;while(x){y=x;comp=less(v,y->key);x=comp?x->left:x->right;}Iterator j(y);if(comp){if(j==Iterator(t->head->left))return Result(func_080E39DC(t,x,y,v,0),true);else --j;}if(less(j.node->key,v))return Result(func_080E39DC(t,x,y,v,0),true);return Result(j,false);}
