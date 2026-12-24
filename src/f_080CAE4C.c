/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

/* Heap used by the upload-queue vector: func_080CFA7C = allocate (NULL when
 * full), func_080D3378 = blocking allocate (runs the out-of-memory callback
 * and polls until it succeeds), func_080CFAE4 = func_080CFAE4. */
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);

/* Inlined C++ vector-of-16-byte-entries machinery (SGI STL _M_insert_aux
 * shape), shared with the other slot-panel files. EntryCS is one queued
 * copy {callback, src, dst, size word}; VecCS is the {begin,end,unused,
 * limit} vector that owns them. */
static inline void *allocCS(u32 bytes){void *p;p=func_080CFA7C(bytes);if(!p)p=func_080D3378(bytes);return p;}
static inline u32 *maxCS(u32 *a,u32 *b){if(*a<*b)return b;return a;}
#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*limit;} VecCS;
static inline EntryCS *UCopy(EntryCS *first,EntryCS *last,EntryCS *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline EntryCS *UFillN(u32 n,EntryCS *first,const EntryCS *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void DestroyCS(EntryCS *first,EntryCS *last){for(;first!=last;first++){}}
static inline void DeallocateCS(EntryCS *p){if(p!=0)func_080CFAE4(p);}
static inline EntryCS *AllocElemsCS(u32 n){return n!=0?(EntryCS*)allocCS(n*16):0;}
static inline void FillInsertCS(VecCS *v,EntryCS *pos,u32 n,const EntryCS *x){
 u32 old_size=v->end-v->begin;
 u32 len=old_size+*maxCS(&old_size,&n);
 EntryCS *new_start=AllocElemsCS(len);
 EntryCS *new_finish;
 new_finish=new_start;
 new_finish=UCopy(v->begin,pos,new_finish);
 if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}
 else new_finish=UFillN(n,new_finish,x);
 {EntryCS *l=v->end;DestroyCS(v->begin,l);}
 DeallocateCS(v->begin);
 {u32 ec=len*16;ec+=(u32)new_start;v->begin=new_start;v->end=new_finish;v->limit=(EntryCS*)ec;}
}
static inline void insertCS(VecCS *v,EntryCS *val){
 if(v->end!=v->limit){if(v->end!=0)*v->end=*val;v->end++;}
 else FillInsertCS(v,v->end,1,val);
}

/* SlotRecordSet: writes the 12-byte slot record at panel+0x218+12*slot as
 * {count, gfx, pal}. */
void func_080CA5B0(void*,i32,i32,u32);
/* MakeUploadEntry: fills a 16-byte upload entry {0, src, dst, size} (the
 * size word carries a 16- or 32-bit-copy flag in its top bits). */
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
/* UiAddTileBlock: creates a w*h-tile BG map object at map address a1
 * showing tile `tile` in palette `pal`, links it into the panel's object
 * list and notifies the panel. */
void func_080CA670(void*,i32,u16,i32,i32,i32,i32);
/* UiAddNumberBlock: creates the quantity-number object (a1 = value). */
void func_080CA6FC(void*,u32,i32,i32,i32,i32);
/* D_08118A48: {x, y} tilemap position of each of the 8 slots (x*2 bytes,
 * y*64 bytes into the map). */
extern u32 D_08118A48[];

/* Slot-panel slot redraw (rucksack / record screens). Makes slot `slot` show
 * graphic `gfx` with palette `pal` and stack count `count`: stores
 * {count,gfx,pal} in the slot record, queues two uploads on the panel's
 * upload queue at *(panel+0x278) - 0x80 bytes of icon tiles to VRAM tile
 * 0x34+4*slot (0x06000680+0x80*slot) and the 0x20-byte palette to BG palette
 * slot+3 (0x05000060+0x20*slot) - then creates the map objects at the slot's
 * position from D_08118A48[slot]: the 2x2-tile icon (tile 0x34+4*slot,
 * palette slot+3) on map 0x0600F000, the 2x1-tile label (tile 0x54, palette
 * 0) on map 0x0600F080, and, when count > 1, the count number at
 * 0x0600F082. */
void func_080CAE4C(u8 *panel,i32 slot,i32 gfx,i32 pal,u32 count){
 EntryCS entry;u32 pos;
 func_080CA5B0((void*)(slot*12+(u32)panel+0x218),gfx,pal,count);
 {VecCS *queue=CF(panel,VecCS*,0x278);
 DmaTransfer_BuildCopyDescriptor(&entry,gfx,(slot<<7)+(MEM_VRAM + 0x680),0x80);
 insertCS(queue,&entry);}
 {VecCS *queue=CF(panel,VecCS*,0x278);
 DmaTransfer_BuildCopyDescriptor(&entry,pal,(slot<<5)+(MEM_PALETTE + 0x60),0x20);
 insertCS(queue,&entry);}

 pos=D_08118A48[slot];
 { i32 row,col; row=((u8*)&pos)[1]*64; col=((u8*)&pos)[0]*2; col+=(MEM_VRAM + 0xF000); row+=col;
 func_080CA670(panel,row,(u16)(slot*4+0x34),2,2,(u16)(slot+3),32); }
 { i32 row,col; row=((u8*)&pos)[1]*64; col=((u8*)&pos)[0]*2; col+=(MEM_VRAM + 0xF080); row+=col;
 func_080CA670(panel,row,0x54,2,1,0,32); }
 if(count>1){ i32 row,col; row=((u8*)&pos)[1]*64; col=((u8*)&pos)[0]*2; col+=(MEM_VRAM + 0xF082); row+=col;
 func_080CA6FC(panel,count,row,32,0,32); }
}
