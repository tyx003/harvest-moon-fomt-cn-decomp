#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Node {u32 color; struct Node *parent,*left,*right; u32 key,value;} Node;
typedef struct Tree {u32 x; Node *header; u32 count;} Tree;
typedef struct It {Node *node; struct{u8 q[3];} e[0];} It;
typedef struct Result {It first; u8 second; struct{u8 q[3];} e[0];} Result;
void func_080E1F9C(It *out,Tree *tree,Node *x,Node *y,u32 *value,Node *w);
Result func_080E205C(Tree *tree,u32 *value);
Node *func_080E1AF4(Node *);
Node *func_080E22C8(Node *);

static inline i32 ToggleFlag(i32 y,i32 x){return x^y;}
static inline Node *PlainInsert(Tree*t,u32*v){Result r; ((i32(*)(Result*,Tree*,u32*))func_080E205C)(&r,t,v); return r.first.node;}

/* func_080E2110: the palette red-black tree's hinted unique
 * insert (STL _M_insert_unique_ shape), twin of func_080E1BE4
 * with the palette tree's node insert/find-or-insert callees. If the hint is
 * the leftmost node, inserts before it when *value sorts below it, after it
 * when the successor sorts above, and at the far right when the hint is the
 * rightmost node; if the hint is the tree header (end()), appends after the
 * rightmost node when it sorts below *value; otherwise checks the hint's
 * predecessor (insert before) and successor (insert after) key bounds. When
 * the hint proves *value's exact position, the existing node is returned
 * unchanged; any other case falls back to func_080E205C
 * (search from the root). The result iterator is written to *out and
 * returned; nothing is inserted for duplicate keys. */
It *func_080E2110(It *out,Tree *tree,It *hint,u32 *value){
 Node *hintNode,*neighbourNode,*res; u8 less,beforeHint,ltSucc,gtPred,ltSucc2,gtLast,gtHint; i32 greater;
 i32 one=1;
 if(hint->node==tree->header->left){
  {u32 c; do{do{do{do{do{do{do{do{do{do{do{c=tree->count;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0); if(c==0){res=PlainInsert(tree,value); goto done;}}
  {u8 r; u32 k; do{do{do{r=0;}while(0);}while(0);}while(0); do{k=hint->node->key;}while(0); hintNode=hint->node; if(*value<k)r=1; less=r;}
  if(less)goto insertBeforeHint;
  beforeHint=0; if(hintNode->key<*value)beforeHint=1;
  if(!beforeHint){out->node=hintNode;goto end;}
  {It succ; succ.node=hintNode; succ.node=func_080E22C8(succ.node);
   if(succ.node==tree->header){do{do{do{do{hintNode=hint->node;}while(0);}while(0);}while(0);}while(0);goto insertAtHintRight;}
   ltSucc=0; {u32 a=*value; u32 k=succ.node->key; neighbourNode=succ.node; if(a<k)ltSucc=1;}
   if(!ltSucc)goto fallback;
   hintNode=hint->node;
   if(hintNode->right==0)goto insertAtHintRight;
   func_080E1F9C(out,tree,neighbourNode,neighbourNode,value,(Node*)(u32)less);goto end;
  }
 }else if(hint->node==tree->header){
  hintNode=tree->header->right;
  gtLast=0; {u32 k=hintNode->key; if(k<*value)gtLast=1;}
  if(gtLast){func_080E1F9C(out,tree,0,hintNode,value,hint->node);goto end;}
  res=func_080E205C(tree,value).first.node; goto done;
 }else{
  It pred,succ;
  pred.node=hint->node; pred.node=func_080E1AF4(pred.node);
  hintNode=hint->node;
  {u8 r=0; u32 a,k; do{do{do{do{do{do{do{do{do{do{a=*value;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0); k=hintNode->key; if(a<k)r=1; less=r;}
  if(less){
   gtPred=0; {u32 k=pred.node->key; neighbourNode=pred.node; if(k<*value)gtPred=1;}
   if(gtPred){
    if(neighbourNode->right==0){func_080E1F9C(out,tree,0,neighbourNode,value,neighbourNode);goto end;}
insertBeforeHint:
    func_080E1F9C(out,tree,hintNode,hintNode,value,0);goto end;
   }
  }
  succ.node=hint->node; succ.node=func_080E22C8(succ.node);
  {i32 o; do{o=1;}while(0); greater=ToggleFlag(o,less);}
  if(!less){
   {Node *n=hint->node; u32 k; gtHint=0; k=n->key; hintNode=n; do{if(k<*value)gtHint=1;}while(0);}
   greater=gtHint;
   if(gtHint){
    {Node *h=tree->header; neighbourNode=succ.node; if(neighbourNode==h)goto checkSide;}
    ltSucc2=0; if(*value<neighbourNode->key)ltSucc2=1;
    if(ltSucc2){
checkSide:
     if(hintNode->right==0){
insertAtHintRight:
      func_080E1F9C(out,tree,0,hintNode,value,hintNode);goto end;
     }
     func_080E1F9C(out,tree,neighbourNode,neighbourNode,value,0);goto end;
    }
   }
  }
  if(less==greater){res=hint->node;goto done;}
fallback:
  res=func_080E205C(tree,value).first.node;
 }
done:
 do{do{do{do{do{do{do{do{ out->node=res; }while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
end:
 return out;
}
