#define InventoryItemRank_SelectValueFromInventoryRanks func_0802A818
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct Byte {u8 v;}; static inline void setByte(struct Byte *p,u8 v) {p->v=v;}
i32 func_0800DC14(void *); u32 func_0800DBF0(void *); u8 func_0800E530(void *,u32); i32 func_08024450(i32); u32 func_0800F5D8(void *); u8 *func_0800F848(void *,u32); u8 *func_0800B3E8(void *,u32); void func_080D314C(void *,void *,u32); extern u8 D_080F1200[];
u8 InventoryItemRank_SelectValueFromInventoryRanks(u8 *obj) {
u8 buf[12]; u32 ret=0; u32 i; u8 *p; u8 *q; u8 *x; u8 *b;
p=(u8 *)*(u32 *)(obj+0x34)+0x1C34;
if ((u8)func_0800DC14(p)==0) { b=(u8 *)*(u32 *)(obj+0x34); b+=0x1BD8; setByte((struct Byte *)(buf+8),func_0800E530(b,func_0800DBF0(p))); ret=func_08024450(ret); }
q=(u8 *)*(u32 *)(obj+0x34)+0x1C38;
for(i=0;i<func_0800F5D8(q);i++) { x=func_0800F848(q,i); if((u8)func_0800DC14(x)==0) { b=(u8 *)*(u32 *)(obj+0x34); b+=0x1BD8; ((struct Byte *)(buf+9))->v=func_0800E530(b,func_0800DBF0(x)); ret=func_08024450(ret); } }
q=(u8 *)*(u32 *)(obj+0x34)+0x380; i=0;
do { x=func_0800B3E8(q,i); if((u8)func_0800DC14(x)==0) { b=(u8 *)*(u32 *)(obj+0x34); b+=0x1BD8; ((struct Byte *)(buf+10))->v=func_0800E530(b,func_0800DBF0(x)); ret=func_08024450(ret); } i++; } while(i<=0x3F);
func_080D314C(buf,D_080F1200,7); return buf[ret]; }
