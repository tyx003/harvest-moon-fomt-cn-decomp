#define FarmTaskTarget_ReadEntityPosition func_08033594
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
static inline u32 mulLocal(u32 a,u32 b){return a*b;}
i32 func_080336A8(i32 x);
u32 func_080AB1C0(i32);
i32 func_08033684(i32 x);
void *func_080D30CC(void*,i32,void*);
void *FarmTaskTarget_ReadEntityPosition(void *out,void *p,i32 x){
 void *v=func_080D30CC(p,x,F(F(p,void*,0),void*,0x44));
 i32 a;
 if(v){a=F(v,i16,10);v=(void*)(i32)F(v,i16,14);F(out,i16,0)=a;}
 else {F(out,i16,0)=(i32)v;}
 F(out,i16,2)=(i32)v;
 return out;
}
extern u16 D_080F153C[];
void func_0805E5A4(void*,i32);
void func_08034990(u8 *p,i32 i,i32 x,i32 y);
