#include "prelude.h"

#define TilemapClearCommand_Execute func_0803B5D4
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 pad[12];i32 x;u32 unused;i32 y,z;u16 a:5;u16 b:10;u16 c:4;} Obj;
extern void *D_080F97D4;
void func_080D2F04(void*,void*,u32);
void func_080510AC(void*,i32,i32,i32,i32,i32,i32);
static inline void Fill(u32*p,void*d,u32 v){*p=v;func_080D2F04(p,d,0x10000A0);}
i32 TilemapClearCommand_Execute(Obj*o){u32 a;u32 v,c;void*d;
v=((u16)(o->b+3)&1023)|(o->c<<12);v|=v<<16;d=(void*)((o->a<<11)+MEM_VRAM);Fill(&a,d,v);
func_080510AC((void*)((o->a<<11)+MEM_VRAM),o->x,0,o->y,o->z,o->b,o->c);
c=o->c;func_080D2F04(D_080F97D4,(void*)((c<<5)+MEM_PALETTE),8);return 0;}
