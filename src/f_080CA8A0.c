/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC

void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
/* Heap used by the upload-queue vector: func_080CFA7C = allocate (NULL when
 * full), func_080D3378 = blocking allocate (runs the out-of-memory callback
 * and polls until it succeeds), func_080CFAE4 = func_080CFAE4. */
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);

static inline void *AllocateStorage(u32 bytes){void *p;p=func_080CFA7C(bytes);if(!p)p=func_080D3378(bytes);return p;}
static inline u32 *LargerOf(u32 *a,u32 *b){if(*a<*b)return b;return a;}
#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*limit;} VecCS;
static inline EntryCS *CopyEntries(EntryCS *first,EntryCS *last,EntryCS *result){goto test;do{if(result!=0)*result=*first;do{first++;}while(0);result++;test:;}while(first!=last);return result;}
static inline EntryCS *FillEntries(u32 n,EntryCS *first,const EntryCS *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void DestroyEntries(EntryCS *first,EntryCS *last){for(;first!=last;first++){}}
static inline void FreeEntries(EntryCS *p){if(p!=0)func_080CFAE4(p);}
static inline EntryCS *AllocateEntries(u32 n){return n!=0?(EntryCS*)AllocateStorage(n*16):0;}
static inline void GrowAndInsertEntries(VecCS *v,EntryCS *pos,u32 n,const EntryCS *x){
 u32 old_size=v->end-v->begin;
 u32 len=old_size+*LargerOf(&old_size,&n);
 EntryCS *new_start=AllocateEntries(len);
 EntryCS *new_finish;
 new_finish=new_start;
 new_finish=CopyEntries(v->begin,pos,new_finish);
 if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}
 else new_finish=FillEntries(n,new_finish,x);
 {EntryCS *l=v->end;DestroyEntries(v->begin,l);}
 FreeEntries(v->begin);
 {EntryCS *ec=new_start+len;v->begin=new_start;v->end=new_finish;v->limit=ec;}
}
static inline void PushEntry(VecCS *v,EntryCS *val){
 if(v->end!=v->limit){if(v->end!=0)*v->end=*val;v->end++;}
 else GrowAndInsertEntries(v,v->end,1,val);
}

void DmaTransfer_FillMemoryDma3(u32,u32,u32);
void func_080CA670(void*,i32,u16,i32,i32,i32,i32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
u32 func_080D3330(void*);
extern u32 D_08118A44,D_08118A48[];
static inline u8 MessageIsEmpty(u8 *p){i32 empty;empty=0;if(*p==0)empty=1;return empty;}
static inline i32 TilemapAddressB(u32 *p){u8 *xy;i32 x,y;xy=(u8*)p;y=xy[1]*64;x=xy[0]*2;x+=(MEM_VRAM + 0xF800);return y+x;}
static inline u32 PackSize8x2(u16 *p) {u16 x,y;x=8;y=2;p[0]=x;p[1]=y;return *(u32*)p;}
static inline i32 TilemapAddressA(u32 *p){u8 *xy;i32 x,y;xy=(u8*)p;y=xy[1]*64;x=xy[0]*2;{u32 k;do{k=(MEM_VRAM + 0xF800);}while(0);x+=k;}return y+x;} static inline void MakeBgUpload(EntryCS *out,void *buf,u32 bytes){DmaTransfer_BuildCopyDescriptor(out,(i32)buf,(MEM_VRAM + 0xB00),bytes);}
/* Item-grid UI frame and message bar. Fills a 16-tile-wide strip over 20 rows:
 * tile 0x3FF border runs (32 bytes) on screen 30 (0x0600F000+) and tile-3 panel
 * runs (28 bytes) on screen 31 (0x0600F800+), 64 bytes per row step. Highlights
 * with 2x2 runs of tile 28 palette 1 (func_080CA670): the selected slot (drawn only
 * when byte ui+0x27C is set, at the packed {col,row} in D_08118A44)
 * and every occupied item slot (count u32 at ui+0x214, positions from
 * D_08118A48). Then renders the message string at ui+0x28C
 * (nothing if it starts with NUL): clears an 8x2-tile 4bpp box in the buffer at
 * ui+16 (func_0804E5C8), draws the string right-aligned at x = 64 - len*8 into it
 * (func_0804E780), queues a 512-byte upload of the box into BG tiles 88..95
 * (0x06000B00) on the transfer vector at ui+0x278, and finally places the box on
 * screen 30 as an 8x2 rect of tiles 88..95, palette 0, at tilemap address
 * 0x0600F00C (tile col 6, row 0). */
void func_080CA8A0(u8*ui){
 struct {EntryCS transfer;u32 packedPos;union{u32 word;u16 h[2];} boxSize,textSize;} local;
 u32 fillAddrA,fillAddrB,i,copyBytes,word; i32 rows,isEmpty,x,one;u8*message,*fontBuf;VecCS*queue;
 fillAddrA=(MEM_VRAM + 0xF000);fillAddrB=(MEM_VRAM + 0xF800);rows=19;
 do{DmaTransfer_FillMemoryDma3(0x30003,fillAddrB,28);DmaTransfer_FillMemoryDma3(0x3ff03ff,fillAddrA,32);fillAddrA+=64;fillAddrB+=64;rows--;}while(rows>=0);
 local.packedPos=D_08118A44;
 if(ui[636])func_080CA670(ui,TilemapAddressA(&local.packedPos),28,2,2,1,32);
 for(i=0;i<CF(ui,u32,532);i++){
 word=i*4;local.packedPos=*(u32*)((u8*)D_08118A48+word);func_080CA670(ui,TilemapAddressB(&local.packedPos),28,2,2,1,32);
 }
 message=ui+652;isEmpty=MessageIsEmpty(message);
 if(isEmpty)return;
 local.boxSize.word=PackSize8x2(local.boxSize.h);fontBuf=ui+16;
 func_0804E5C8(local.boxSize.word,fontBuf,0);
 x=64-func_080D3330(message)*8;
 one=1;
 func_0804E780(PackSize8x2(local.textSize.h),fontBuf,x,0,message,isEmpty,one);
 copyBytes=512;queue=CF(ui,VecCS*,632);
 MakeBgUpload(&local.transfer,fontBuf,copyBytes);
 PushEntry(queue,&local.transfer);
 func_080CA670(ui,(MEM_VRAM + 0xF00C),88,8,2,0,32);
}
