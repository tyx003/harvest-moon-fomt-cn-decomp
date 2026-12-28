#define FarmTaskTarget_IsStillEligible func_08033318
#include "prelude.h"
#undef EC
u32 func_0800CEB4(void *object, u32 index);
u32 func_0800CE88(void *object, u32 index);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0800C548(void*); u8 CoopHasBushelForEntry(void*,u32); u32 func_0800CE4C(void*);
void func_0800A4AC(void*,void*); u8 func_0800F04C(void*); i32 sub_0800F0B0(void*); void sub_0800F0B8(void*,void*); u32 sub_0800F0FC(void*);
typedef struct { u8 a,b,c; } __attribute__((packed)) B3; void func_0800E0DC(void*,B3); void func_0800E128(void*,u32); i32 sub_0800E1AC(void*);
void *func_080D30CC(void*,i32,void*); u8 func_080D30C8(void*,void*);
static inline void ReadBytes(B3 *b, void *t){ sub_0800F0B8(b,t); }

/* Tests a typed query against a farm-map cell, coop/barn entry or object resource. */
i32 FarmTaskTarget_IsStillEligible(u8 *query,u8 *base,void *actorRoot) {
u32 cellWord,kindField; i32 result; void *resource; struct { u32 tmp; struct{u8 q[3];} e_[0]; } l; B3 packedBytes; u8 pad[1]; struct { u32 rec; u8 e,f; } valuePair;
switch((u32)(query[0]<<28)>>28) {
case 1: { i32 result; u32 rowIndex; u32 *cellGrid; rowIndex=query[2]; cellGrid=(u32*)(base+0x9c8);
cellGrid=(u32*)((u8*)cellGrid+(rowIndex*43+query[1])*4); cellWord=*cellGrid;
kindField=(cellWord<<20)>>28; result=0;
if((cellWord<<30)>>30==1 && kindField-1<=3) result=(0-(((cellWord<<24)>>26)^20))>>31;
return result;
}
case 0: default: goto zero;
case 2: {
u32 rowIndex; u32 *cellGrid; rowIndex=query[2]; cellGrid=(u32*)(base+0x9c8);
cellGrid=(u32*)((u8*)cellGrid+(rowIndex*43+query[1])*4); cellWord=*cellGrid;
if((cellWord<<20)>>28!=5) goto zero;
valuePair.rec=cellWord;
func_0800A4AC(&l.tmp,&valuePair.rec);
if(func_0800F04C(&l.tmp)) goto zero;
switch(sub_0800F0B0(&l.tmp)){
default: zero: return 0;
case 0: { u8 *valuePtr; valuePtr=&valuePair.e; ReadBytes(&packedBytes,&l.tmp); {u32 lo=((u8*)&packedBytes)[0]; u32 mid=(((u8*)&packedBytes)[1]<<8)|lo; ((void(*)(void*,u32))func_0800E0DC)(valuePtr,(((u8*)&packedBytes)[2]<<16)|mid);} {u32 value;value=sub_0800E1AC(valuePtr);cellWord=-value;cellWord|=value;return cellWord>>31;} }
case 1: func_0800E128(&valuePair.f,sub_0800F0FC(&l.tmp)); {u32 value;value=sub_0800E1AC(&valuePair.f);cellWord=-value;cellWord|=value;return cellWord>>31;}
} }

case 3: result=0; if(func_0800C548(base+0x3fc) && !(u8)CoopHasBushelForEntry(base+0x3fc,query[1])) result=1; return result;
case 4: result=0; if(func_0800CE4C(base+0x5dc) && !(u8)func_0800CE88(base+0x5dc,query[1])) result=1; return result;
case 5: result=0; if(func_0800CE4C(base+0x5dc) && !(u8)func_0800CEB4(base+0x5dc,query[1])) result=1; return result;
case 6: { i32 result; resource=func_080D30CC(actorRoot,query[1]+0x36,*(void**)(*(u8**)actorRoot+0x44)); result=0; if(resource && (func_080D30C8(resource,*(void**)(*(u8**)((u8*)resource+20)+0x50)) || func_080D30C8(resource,*(void**)(*(u8**)((u8*)resource+20)+0x54)) || func_080D30C8(resource,*(void**)(*(u8**)((u8*)resource+20)+0x58)))) result=1; return result;
}
case 7: func_080D30CC(actorRoot,query[1]+0x2e,*(void**)(*(u8**)actorRoot+0x44)); goto zero;
case 8: {u32 value=(u32)func_080D30CC(actorRoot,query[1]+0x4c,*(void**)(*(u8**)actorRoot+0x44)); return (-value|value)>>31;}
}}
