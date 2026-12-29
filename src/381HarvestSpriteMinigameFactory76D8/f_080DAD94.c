/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct O { void **vt; u32 a,b,c,d,e,f; u8 flag; } O;
typedef struct F { O *p; u32 aux; O **ref; O *saved; } F;
void *func_080005D4(i32);void func_080D30CC(void*,i32,void*);
extern void *D_080E76C8[],*D_080E76D8[];
O **func_080DAD1C(O **out,O *in);O **func_080DAD94(O **out,O *in){F f; O *p,*q;u32 a,b,c;
p=func_080005D4(16);a=in->a;in->a=0;b=in->b;c=in->c;p->vt=(void**)0x080E76D8;f.aux=0;p->a=a;p->b=b;p->c=c;f.p=p; f.ref=&f.p; f.saved=p; *(O *volatile *)((u8 *)f.ref + (u32)p - (u32)f.saved)=0; *out=p; q=*(O *volatile *)&f.p; if(q)func_080D30CC(q,3,q->vt[2]); return out;}
i32 func_080D30C8(void**,i32);i32 func_080D7754(void*,i32,i32,i32,i32,i32);
void func_080DBB14(u8 *p,i32 a,i32 b,i32 c,i32 d);
i32 TilePaletteManager_TilePool_Construct(void*);i32 TilePaletteManager_Unresolved_08007CE0(void*,i32);i32 func_080D31B0(void*,void*,i32);extern u8 D_080E7708[];
void *func_080DBFF4(u8 *p,u8 *s);
