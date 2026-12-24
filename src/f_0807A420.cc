/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" void *func_080D33E8(void*,const void*,u32);
struct Pair0807A88C {u32 value;u16 count;Pair0807A88C(){} Pair0807A88C(u32 v,u32 n):value(v),count(n){}};
struct Block0807A88C {Pair0807A88C p0,p1,p2,p3;Block0807A88C():p0(0,0),p1(0,0),p2(0,0),p3(0,0){} Block0807A88C(const Block0807A88C &o){func_080D33E8(this,&o,32);}};
extern "C" {
typedef struct { void *object; u8 pad[8]; u16 index; } Frame0807A88C;
i32 TilePaletteManager_PalettePool_HandleToIndex(i32 unused, u32 arg1);
u32 TilePaletteManager_TilePool_ResolveHandle(i32 unused, u32 arg1);
void DmaTransfer_CopyMemoryDma3(i32 src, i32 dst, i32 size);
Block0807A88C func_0805E4D4(void *tbl, u32 idx);

static inline Block0807A88C runVirtual0807A88C(void *r,i32 v,u32 *vt){return ((Block0807A88C(*)(void*,i32))vt[4])(r,v);}
void func_0807A420(u8 *obj){Block0807A88C b;Pair0807A88C *e0,*e1,*e2;
e0=&b.p0;
e1=&b.p1;
e2=&b.p2;

{Frame0807A88C *fr;void *r;u32 *vt;u32 idx,table;u16 v;u8 *tp;
fr=(Frame0807A88C *)(obj+0x774);r=fr->object;vt=*(u32 **)r;idx=fr->index;tp=obj+0x778;idx<<=2;table=*(u32 *)tp;v=*(u16 *)(table+idx);b=runVirtual0807A88C(r,v,vt);}
{u8 *at,*dst;u32 val,n;val=e2->value;at=obj+0x818;dst=(u8 *)(MEM_PALETTE + 0x200)+TilePaletteManager_PalettePool_HandleToIndex((i32)at,*(i32 *)(at+4))*32;n=e2->value?e2->count:0;DmaTransfer_CopyMemoryDma3(val,(i32)dst,n);}
b=func_0805E4D4(obj+0x744,0);
{u8 *at,*dst;u32 val,n;val=e2->value;at=obj+0x838;dst=(u8 *)(MEM_PALETTE + 0x200)+TilePaletteManager_PalettePool_HandleToIndex((i32)at,*(i32 *)(at+4))*32;n=e2->value?e2->count:0;DmaTransfer_CopyMemoryDma3(val,(i32)dst,n);}
{u8 *at,*dst;u32 val,n;val=e1->value;at=obj+0x830;dst=(u8 *)(MEM_VRAM + 0x10000)+TilePaletteManager_TilePool_ResolveHandle((i32)at,*(i32 *)(at+4))*32;n=e1->value?e1->count:0;DmaTransfer_CopyMemoryDma3(val,(i32)dst,n);}}
}
