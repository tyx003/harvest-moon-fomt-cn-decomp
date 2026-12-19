#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 pad[12];u16 a:5;u16 b:10;u16 c:4;u16 d:4;} Obj;
extern void *D_080F97D4;
void func_080D2F04(void*,void*,u32);
void func_080510AC(void*,i32,i32,i32,i32,i32,i32);
void func_0805E410(void*,u32);
void func_0805E4D4(void*,void*,i32);
static inline void Fill(u32 *p,void*d,u32 v){*p=v;func_080D2F04(p,d,0x10000A0);}
i32 func_0804EF28(Obj*o,i32 unused) {
u32 a[9];u32 entry[12];u32 v,c;void*d;
v=((u16)(o->b+3)&1023)|(o->c<<12); v|=v<<16; d=(void*)((o->a<<11)+MEM_VRAM);Fill(a,d,v);
func_080510AC((void*)((o->a<<11)+MEM_VRAM),16,0,14,3,o->b,o->c);
func_080510AC((void*)((o->a<<11)+MEM_VRAM),0,3,30,7,o->b,o->c);
c=o->c;func_080D2F04(D_080F97D4,(void*)((c<<5)+MEM_PALETTE),8);
func_0805E410(entry,0x84AE370);
func_0805E4D4(a+1,entry,0);
func_080D2F04((void*)a[5],(void*)((o->d<<5)+(MEM_PALETTE + 0x200)),8);
entry[0]=(u32)D_080E4E68;
return 0;
}
