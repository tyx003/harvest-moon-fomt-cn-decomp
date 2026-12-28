#include "prelude.h"
#define SavedPlayerActorActions_HandleToolSlotShortcutInput func_0802D67C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080257D4(u8 *,u8);
void func_080D30D0(void *,void *,i32,void *);
typedef struct { u32 f0:1,f1:1,f2:1,f3:1,f4:1,f5:1,f6:1,f7:1,f8:1,f9:1,f10:1,f11:1,f12:1,f13:1,f14:1,f15:1; } Bits32;
typedef union {u32 w;Bits32 f;} Flags;
typedef struct {i32 v0,v1;u32 vb;} Loc;
void SavedPlayerActorActions_HandleToolSlotShortcutInput(u8 *obj,void *arg1){
Flags a,c; Loc loc; u8 *bp; i32 x,y; void *o; void **f;
a.w=0;loc.vb=0;c.w=0;
if(arg1){a.w=*(u16*)arg1;loc.vb=*(u16*)((u8*)arg1+4);c.w=*(u16*)((u8*)arg1+8);}
if(obj[0xC3]){obj[0x3C]=0;}else{
x=a.f.f1|a.f.f9;
if(x){
if(c.f.f6|c.f.f5){func_080257D4(obj,1);return;}
y=c.f.f7; y=c.f.f4|y; a.w=((Bits32*)&loc.vb)->f1|y; c.w=((Bits32*)&loc.vb)->f9|a.w;
if(c.w){func_080257D4(obj,0);return;}
bp=(u8*)&loc.vb;x=bp[0]&1;
if(x){o=*(void**)obj;f=(void**)((u8*)*(void**)o+0x140);loc.v0=0x3CE;loc.v1=c.w;func_080D30D0(o,&loc,0,*f);obj[0x3C]=c.w;return;}
if(!(bp[1]&1))return;
}
obj[0x3C]=x;
}}
