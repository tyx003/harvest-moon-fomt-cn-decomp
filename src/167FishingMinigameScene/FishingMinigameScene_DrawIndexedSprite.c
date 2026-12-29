/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8*offset(u8*p,u32 n){return p+n;}
static inline i32*indexword(u8*p,i32 i){return (i32*)((u32)p+i*4);}
static inline i32 readword(i32*p){return *p;}
typedef struct { i16 f0,f2,f4,f6,f8; i32 fC; u8 f10,f11; i32 f14; u8 f18; } Stk;
typedef struct { i32 a; u16 b; i32 c; u16 d; i32 e; u16 f; i32 g; u16 h; } Out;
i16 TilePaletteManager_PalettePool_HandleToIndex(void*,i32); i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);i32 SceneContext_GetResourceQueue(void*);void func_0805E4D4(Out*,void*,i32);void func_0805E6E0(i32,i32,i32,void*);
static inline void init(Stk*s){s->f0=0;s->f2=0;s->f4=0;s->f6=0;s->f8=0;s->fC=0;s->f10=0;s->f11=0;s->f14=0;s->f18=0;}
static inline void set6(Stk*s,u8*obj,i32 i,i32 t){i32 off=i*4;u8*p=obj+0x2334;s->f6=*(i32*)(p+off)+t;}
void func_08057AC4(u8*obj,i32 a1,i32 a2,i32 a3){
Stk s;Out q;Out*qp;u8*p;i32 res,a,n,t;
init(&s);
qp=&q;func_0805E4D4(qp,obj+0x50,a3);s.f0=a1;s.f2=a2;p=offset(obj,0x480);s.f4=TilePaletteManager_PalettePool_HandleToIndex(p,*(i32*)(p+4));p=obj+0x478;t=TilePaletteManager_TilePool_ResolveHandle(p,*(i32*)(p+4));set6(&s,obj,a3,t);s.f8=1;s.f18=1;res=SceneContext_GetResourceQueue(obj);a=readword(&qp->a);n=0;if(a!=0)n=qp->b;func_0805E6E0(res,a,n,&s);
}
