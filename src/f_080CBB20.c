/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u32 zero; i32 src; i32 dst; u32 ctrl; } Dma3Request;
typedef struct { Dma3Request *begin, *end, *unused, *cap; } Dma3RequestVec;
typedef union { u32 word; u8 bytes[4]; } TilemapPos;
typedef union { u32 word; u16 half[2]; } TileSize;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_08118A44, D_08118A48[];
void DmaTransfer_FillMemoryDma3(u32,void*,u32);
void DmaTransfer_BuildCopyDescriptor(void*,void*,u32,u32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
void func_080CA670(void*,u32,i32,i32,i32,i32,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
i32 func_080D3330(void*);
static inline u8 IsEmptyString(u8 *s){u8 v=0;if(!*s)v=1;return v;}
static inline Dma3Request *MakeDmaRequest(Dma3Request *e,void *s,u32 d,u32 n){DmaTransfer_BuildCopyDescriptor(e,s,d,n);return e;}
static inline u8 *PosBytes(TilemapPos *p){return p->bytes;}
static inline u32 FirstSlotTilemapAddr(TilemapPos *p){u32 y,x,k;y=PosBytes(p)[1]<<6;x=PosBytes(p)[0]*2;do{k=(MEM_VRAM + 0xF800);}while(0);x+=k;return y+x;}
static inline u32 GridSlotTilemapAddr(TilemapPos *p){u32 y,x;y=PosBytes(p)[1]<<6;x=PosBytes(p)[0]*2+(MEM_VRAM + 0xF800);return y+x;}
static inline u32 InitTileSize8x2(TileSize*sz){u16 x,y;x=8;y=2;sz->half[0]=x;sz->half[1]=y;return sz->word;}
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline Dma3Request *AllocElems(u32 n) { return n != 0 ? (Dma3Request *)Allocate(n * 16) : 0; }
static inline Dma3Request *UCopy(Dma3Request *first, Dma3Request *last, Dma3Request *result) { goto test; do { if (result != 0) { *result = *first; } do { first++; } while (0); result++; test:; } while (first != last); return result; }
static inline Dma3Request *UFillN(u32 n, Dma3Request *first, const Dma3Request *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(Dma3Request *first, Dma3Request *last) { for (; first != last; first++) { } }
static inline void Deallocate(Dma3Request *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Dma3RequestVec *v, Dma3Request *pos, u32 n, const Dma3Request *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); Dma3Request *new_start = AllocElems(len); Dma3Request *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { Dma3Request *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { Dma3Request *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Dma3RequestVec *v, const Dma3Request *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
/* Slot panel + label renderer shared by the menu screens: clears the banner
 * tile rows of both BG maps, draws a 28x2 tilemap strip for the first slot
 * (when obj[+0x27C] is set) and for each of the *(u32*)(obj+0x214) grid
 * slots, then if the label string at obj+0x28C is not empty clears the 8x2
 * tile buffer at obj+0x10, renders the label centered in 64 px into it and
 * queues a 512-byte DMA copy to VRAM 0x06000D00 on the queue at *(obj+0x278),
 * finally drawing the banner frame at 0x0600F02A. */
void func_080CBB20(u8 *obj){
struct {Dma3Request dma;TilemapPos tilePos;TileSize clearSize,labelSize;} locals;
#define dma locals.dma
#define tilePos locals.tilePos
#define clearSize locals.clearSize
#define labelSize locals.labelSize
u8 *map0Row,*map1Row,*label,*tiles; i32 row,labelEmpty,labelX,one;u32 slot;Dma3RequestVec*queue;
map0Row=(u8*)(MEM_VRAM + 0xF01E);map1Row=(u8*)(MEM_VRAM + 0xF822);row=19;
do{DmaTransfer_FillMemoryDma3(0x30003,map1Row,28);DmaTransfer_FillMemoryDma3(0x03ff03ff,map0Row,32);map0Row+=64;map1Row+=64;row--;}while(row>=0);
{u32 t;t=D_08118A44;{u32 low;low=(u8)(t+15);t&=0xffffff00;t|=low;tilePos.word=t;}}
if(obj[0x27c])func_080CA670(obj,FirstSlotTilemapAddr(&tilePos),28,2,2,1,32);
for(slot=0;slot<*(u32*)(obj+0x214);slot++){{u32 t;t=*(u32*)((slot<<2)+(u32)D_08118A48);{u32 low;low=(u8)(t+15);t&=0xffffff00;t|=low;tilePos.word=t;}}func_080CA670(obj,GridSlotTilemapAddr(&tilePos),28,2,2,1,32);}
label=obj+0x28c;labelEmpty=IsEmptyString(label);
if(labelEmpty)return;
{u32 s=InitTileSize8x2(&clearSize);tiles=obj+16;func_0804E5C8(s,tiles,0);}
labelX=64-func_080D3330(label)*8;
one=1;
func_0804E780(InitTileSize8x2(&labelSize),tiles,labelX,0,label,labelEmpty,one);
{u32 bytes;bytes=512;queue=*(Dma3RequestVec**)(obj+0x278);MakeDmaRequest(&dma,tiles,(MEM_VRAM + 0xD00),bytes);}
PushBack(queue,&dma);
func_080CA670(obj,(MEM_VRAM + 0xF02A),104,8,2,0,32);
}
