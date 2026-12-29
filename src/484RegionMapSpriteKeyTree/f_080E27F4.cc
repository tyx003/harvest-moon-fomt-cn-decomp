#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#ifdef __cplusplus
extern "C" {
#endif
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct N30 {u32 color;struct N30 *parent,*left,*right;u8 key[2];} N30;
typedef struct {u32 a;N30 *header;u32 count;} T30;
typedef struct {N30 *node;u8 flag;} R30;
typedef struct {u8 v;} B30;
void *func_080E1AF4(void *);
void *func_080E22C8(void *);
void func_080E2644(void *,void *,void *,void *,void *,void *);
void func_080E2714(void *,void *,void *);
typedef struct {N30 *node;} I30;
static inline I30 *next30(I30 *i){i->node=(N30*)func_080E22C8(i->node);return i;}
static inline I30 *prev30(I30 *i){i->node=(N30*)func_080E1AF4(i->node);return i;}
static inline bool less30(u8 *a,u8 *b){return a[0]<b[0]||(!(b[0]<a[0])&&a[1]<b[1]);}
N30 **func_080E27F4(N30 **out,T30 *t,N30 **hint,u8 *value){
 struct {union {R30 result;struct {I30 beforeIt,afterIt;} it;} shared; R30 fallback;} scratch;
 N30 *p0;u8 c,d;
 N30 *header;
 header=t->header;p0=*hint;
 if(p0==header->left){
  if(t->count==0){((i32(*)(void*,void*,void*))func_080E2714)(&scratch.shared.result,t,value);*out=scratch.shared.result.node;}
  else siteA: if(less30(value,(*hint)->key)){func_080E2644(out,t,*hint,*hint,value,0);}
  else if(!less30((*hint)->key,value)){*out=*hint;}else{
   scratch.shared.it.beforeIt.node=*hint;next30(&scratch.shared.it.beforeIt);
   if(scratch.shared.it.beforeIt.node==t->header)func_080E2644(out,t,0,*hint,value,*hint);
   else siteC: if(less30(value,scratch.shared.it.beforeIt.node->key)){
    if((*hint)->right==0)func_080E2644(out,t,0,*hint,value,*hint);
    else func_080E2644(out,t,scratch.shared.it.beforeIt.node,scratch.shared.it.beforeIt.node,value,0);
   }else {goto fallback_path;}
  }
 }else if(p0==t->header){
  if(less30(p0->right->key,value))func_080E2644(out,t,0,t->header->right,value,*hint);
  else {func_080E2714(&scratch.shared.result,t,value);*out=scratch.shared.result.node;}
 }else{
  scratch.shared.it.beforeIt.node=p0;prev30(&scratch.shared.it.beforeIt);
  c=less30(value,(*hint)->key);
  if(c && less30(scratch.shared.it.beforeIt.node->key,value)){
   if(scratch.shared.it.beforeIt.node->right==0)func_080E2644(out,t,0,scratch.shared.it.beforeIt.node,value,scratch.shared.it.beforeIt.node);
   else func_080E2644(out,t,*hint,*hint,value,0);
  }else{
   scratch.shared.it.afterIt.node=*hint;next30(&scratch.shared.it.afterIt);
   d=c^1;
   if(!c){d=less30((*hint)->key,value);}
   if(!c && d && (scratch.shared.it.afterIt.node==t->header || less30(value,scratch.shared.it.afterIt.node->key))){
    if((*hint)->right==0)func_080E2644(out,t,0,*hint,value,*hint);
    else func_080E2644(out,t,scratch.shared.it.afterIt.node,scratch.shared.it.afterIt.node,value,0);
   }else if(c==d)*out=*hint;
   else {goto fallback_path;}
  }
 }
 return out;
fallback_path:
 {u32 z=0;if(z)goto siteA;if(z)goto siteC;}
 func_080E2714(&scratch.fallback,t,value);*out=scratch.fallback.node;
 return out;
}
#ifdef __cplusplus
}
#endif
