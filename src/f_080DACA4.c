/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_SceneCtorWithOwner func_08004BAC
#define SceneController_Construct func_08011DA4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct O { void **vt; u32 a,b,c,d,e,f; u8 flag; } O;
typedef struct F { O *p; u32 aux; O **ref; O *saved; } F;
typedef struct G { O *p; O **ref; O *saved; } G;
void *func_080005D4(i32);
O *func_080835F4(void*,u32*,u32,u8,u32,u32,u32,u32);
O *DiaryMenu_SceneCtorWithOwner(void*,u32,u32*);
O *SceneController_Construct(void*,u32,void*);
void func_080D30CC(void*,i32,void*);
extern void *D_080E76B8[];

O **func_080DACA4(O **out,O *in){F f; O *p,*q;u32 a,b,c;
p=func_080005D4(16);a=in->a;in->a=0;b=in->b;c=in->c;p->vt=D_080E76B8;f.aux=0;p->a=a;p->b=b;p->c=c;f.p=p; f.ref=&f.p; f.saved=p; *(O *volatile *)((u8 *)f.ref + (u32)p - (u32)f.saved)=0; *out=p; q=*(O *volatile *)&f.p; if(q)func_080D30CC(q,3,q->vt[2]); return out;}
O **func_080DB81C(O **out,O *in);
O **func_080DB988(O **out,O *in);
O **func_080DB9F8(O **out,O *in);
