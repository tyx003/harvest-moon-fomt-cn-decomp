/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct { u32 a,b,c,d; } TransferCD;
typedef struct { TransferCD *begin,*end,*unused,*cap; } VectorCD;
typedef struct { void *ptr; u16 size,pad; struct{u8 q[3];} e[0]; } AssetCD;
typedef struct { u32 pair[2]; AssetCD tile,pal; u32 rest[2]; } LocalCD;
VectorCD *SceneContext_GetTransferQueue(void*);
u16 *SceneContext_GetDisplayRegs(void*);
void DmaTransfer_CopyMemoryDma3(void*,void*,i32);
void DmaTransfer_FillMemoryDma3(i32,void*,i32);
void DmaTransfer_BuildCopyDescriptor(TransferCD*,void*,void*,i32);
void func_08050AE8(void*);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
void sub_080D3964(void*,void*,i32,void*);
extern void *D_080F97D4,*D_080F97CC;
extern i32 D_080F97D0;
extern u8 D_084D6C38[];
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline TransferCD *AllocElems(u32 n) { return n != 0 ? (TransferCD *)Allocate(n * 16) : 0; }
static inline TransferCD *UCopy(TransferCD *first, TransferCD *last, TransferCD *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline TransferCD *UFillN(u32 n, TransferCD *first, const TransferCD *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(TransferCD *first, TransferCD *last) { for (; first != last; first++) { } }
static inline void Deallocate(TransferCD *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(VectorCD *v, TransferCD *pos, u32 n, const TransferCD *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); TransferCD *new_start = AllocElems(len); TransferCD *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { TransferCD *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { TransferCD *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(VectorCD *v, const TransferCD *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline u32 ASz(AssetCD *a){ return a->ptr ? a->size : 0; }
static inline void LoadT(TransferCD *t, void *a, void *b, i32 c){ DmaTransfer_BuildCopyDescriptor(t,a,b,c); }
typedef struct { u32 a[2]; struct{u8 q[3];} e[0]; } P8;
static inline P8 *const AsP(void *p){ return (P8*)p; }
/* Sets up a two-layer BG screen for this scene object and loads its artwork.
 * Display: BG0CNT=0x1D40, BG1CNT=0x1E41, BG2CNT=0x3F42 (via func_08008920),
 * DISPCNT=0x1640 (BG1+BG2+OBJ, OBJ 1D mapping). VRAM: clears BG char area
 * 0x06000000 (0x8000) and both tilemaps, DMAs the shared BG palette
 * (D_080F97D4 -> 0x05000000) and the shared tile set (D_080F97CC, D_080F97D0
 * bytes -> 0x06000000). BG2's tilemap (screen 31, 0x0600F800) is filled with
 * tile 3, then tile-column 14 (0x0600F81C) gets {8,2} per row for 20 rows (a
 * frame edge), and BG1's tilemap (screen 30, 0x0600F000) is filled with tile
 * 0x3FF. Queues a 0x1C0-byte transfer of D_084D6C38 into 0x06000400 on the
 * scene's transfer vector (func_08008918). Finally reads the current frame index
 * (u16 at o+0x50) into the table at o+0x48, fetches the matching asset pair
 * through the embedded object (o+0x44) vt slot 4 - the sret buffer is the stack
 * block modeled here by pair/tileAsset/palAsset, one LocalCD {pair,tile,pal} -
 * DMAs the tile asset to 0x06000380 and the palette asset to palette slot 1
 * (0x05000020), and starts the animation object at o+0x80 (func_08050AE8). */
void func_080CCE30(u8 *o){
 u8 regValue[4]; TransferCD transfer; P8 pair; AssetCD tileAsset,palAsset; u8 restPad[8];
 u32 insertN,insertOne;
 TransferCD *vecSrc,*vecDst,*vecOldEnd,*vecAlloc,*vecEnd,*vecP;
 VectorCD *queue;
 u32 vecLen,vecBytes;
 u16 *spareRegs,*spareScreen; TransferCD *spareSaved;u32 spareA,spareB;
 i32 i;
 void *childObj,*animObj; AssetCD *tileAlias,*palAlias; u32 *pairPtr; TransferCD *spareTransfer;
 {u16 *r=SceneContext_GetDisplayRegs(o); u16 *t=(u16*)regValue; *t=0x1D40; r[4]=*t;}
 {u16 *r=SceneContext_GetDisplayRegs(o); u16 *t=(u16*)regValue; *t=0x1E41; r[5]=*t;}
 {u16 *r=SceneContext_GetDisplayRegs(o); u16 *t=(u16*)regValue; *t=0x3F42; r[6]=*t;}
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF000),0x800);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF800),0x800);
 DmaTransfer_FillMemoryDma3(0,(void*)MEM_VRAM,0x8000);
 {u16 *r=SceneContext_GetDisplayRegs(o); u16 *t=(u16*)regValue; *t=0x1640; r[0]=*t;}
 DmaTransfer_CopyMemoryDma3(D_080F97D4,(void*)MEM_PALETTE,32);
 DmaTransfer_CopyMemoryDma3(D_080F97CC,(void*)MEM_VRAM,D_080F97D0);
 DmaTransfer_FillMemoryDma3(0x30003,(void*)(MEM_VRAM + 0xF800),0x800);
 
 {void *t=restPad;}
 for(i=0;i<20;i++){((u16*)(MEM_VRAM + 0xF81C))[i*32]=8;((u16*)(MEM_VRAM + 0xF81C))[i*32+1]=2;}
 DmaTransfer_FillMemoryDma3(0x03FF03FF,(void*)(MEM_VRAM + 0xF000),0x800);
 queue=SceneContext_GetTransferQueue(o);
 LoadT(&transfer,D_084D6C38,(void*)(MEM_VRAM + 0x400),0x1C0);
 {TransferCD *cp=&transfer; PushBack(queue,cp);}
 childObj=o+0x44;animObj=o+0x80;
 {void *obj=*(void**)(o+0x44); void *vt=*(void**)obj; u32 idx=*(u16*)(*(u32*)(o+0x48)+(*(u16*)((u8*)childObj+12)<<2)); *AsP(&pair)=((P8(*)(void*,i32))*(void**)((u8*)vt+16))(obj,idx);}
 DmaTransfer_CopyMemoryDma3(tileAsset.ptr,(void*)(MEM_VRAM + 0x380),ASz(&tileAsset));
 DmaTransfer_CopyMemoryDma3(palAsset.ptr,(void*)(MEM_PALETTE + 0x20),ASz(&palAsset));
 func_08050AE8(animObj);
 i=1; i=2; i=3; i=4; i=5; i=6; i=7; i=8; i=9;
}
