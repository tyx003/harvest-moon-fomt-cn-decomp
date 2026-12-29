/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define TilePaletteManager_Unresolved_08007DC0 func_08007DC0
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct N757 {u32 color;struct N757 *parent,*left,*right;u32 key,value;} N757;
typedef struct {u32 a;N757 *header;u32 count;} T757;
typedef struct {N757 *node;} I757;
typedef struct {u32 key,value;} P757;
typedef struct {u16 a:14,mode:2;u16 b:14,shape:2;u16 tileIndex:10,unused:2,palette:4;u16 d;} E757;
typedef struct {E757 *entries;u16 count,pad;u32 tiles,unused,palette;} A757;
void *TilePaletteManager_TilePool_AllocHandle(void*,u32);
void TilePaletteManager_TilePool_ReleaseHandle(void*,u32);
u32 TilePaletteManager_TilePool_ResolveHandle(void*,void*);
u32 TilePaletteManager_Unresolved_08007DC0(void*,u32);
void *TilePaletteManager_PalettePool_AllocHandle(void*);
u32 TilePaletteManager_PalettePool_HandleToIndex(void*,void*);
void DmaTransfer_CopyMemoryDma3(u32,u32,u32);
void func_080CFAE4(void*);
void func_080E1BE4(void*,void*,void*,void*);
void func_080E2110(void*,void*,void*,void*);
void *func_080E1D9C(void*,void*,void*,void*);
static inline T757 *lower757(I757 *out,T757 *t,u32 *key){
N757 *p,*n; I757 r;
p=t->header;n=p->parent;
while(n){i32 less;less=0;if(n->key<*key)less=1;if(!less){p=n;n=p->left;}else n=n->right;}
r.node=p;*out=r;return t;
}
static inline I757 end757(T757*t){I757 r;r.node=t->header;return r;}
static inline i32 eq757(I757*a,I757*b){i32 r;r=0;if(a->node==b->node)r=1;return r;}
static inline i32 missing757(I757*a,I757*b,T757*t,u32*k){i32 r;r=0;*b=end757(t);if(eq757(a,b)||a->node->key!=*k)r=1;return r;}
static inline void erase757(T757 *tr,I757 *ip,I757 *tp,u32 *res){N757 *h;void *removed;*res=(u32)ip->node;*tp=*ip;h=tr->header;removed=func_080E1D9C(ip->node,&h->parent,&h->left,&h->right);if(removed)func_080CFAE4(removed);tr->count--;}
#define pt ((T757*)(obj+24))
#define t ((T757*)(obj+4))
/* Build the tile and palette handle trees for an effect asset: for each entry
 * allocate or reuse a tile slot and a palette slot, then copy its graphics to VRAM. */
void func_08075444(u8 **arg,A757*assets){
struct {I757 it,end;u32 result;I757 tmp;P757 pair;I757 hint;u32 tile,pal;} loc;
#define it loc.it
#define end loc.end
#define tmp loc.tmp
#define pair loc.pair
#define hint loc.hint
#define tile loc.tile
#define pal loc.pal
u32 tileSource,paletteSource;E757 *lastEntry;u8 *obj;u32 shapeBits,size,count;void *node;I757 *iter;E757 *entry;
obj=*arg;tileSource=assets->tiles;paletteSource=assets->palette;entry=assets->entries;count=0;if(entry)count=assets->count;lastEntry=entry+count;
while(entry!=lastEntry){
shapeBits=0x53216420;if(((u8*)entry)[1]>>6)shapeBits=0x5321;
size=(shapeBits>>((entry->shape)*4))&15;
tile=tileSource+(entry->tileIndex*32);
lower757(&it,t,&tile);
if(missing757(&it,&end,t,&tile)){
node=TilePaletteManager_TilePool_AllocHandle(obj,size);if(node){tmp=it;pair.key=tile;pair.value=(u32)node;hint=it;func_080E1BE4(&loc.result,t,&hint,&pair);DmaTransfer_CopyMemoryDma3(tile,(MEM_VRAM + 0x10000)+32*TilePaletteManager_TilePool_ResolveHandle(obj,node),32<<size);}
}else if(TilePaletteManager_Unresolved_08007DC0(obj,it.node->value)<size){
void *replacement;TilePaletteManager_TilePool_ReleaseHandle(obj,it.node->value);replacement=TilePaletteManager_TilePool_AllocHandle(obj,size);
if(replacement)DmaTransfer_CopyMemoryDma3(tile,(MEM_VRAM + 0x10000)+32*TilePaletteManager_TilePool_ResolveHandle(obj,replacement),32<<size);
else erase757(t,&it,&tmp,&loc.result);
}
pal=paletteSource+(entry->palette*32);
lower757(&it,pt,&pal);
if(missing757(&it,&end,pt,&pal)){
u8 *palettePool;palettePool=obj+20;node=TilePaletteManager_PalettePool_AllocHandle(palettePool);
if(node){tmp=it;pair.key=pal;pair.value=(u32)node;hint=it;func_080E2110(&loc.result,pt,&hint,&pair);DmaTransfer_CopyMemoryDma3(pal,(MEM_PALETTE + 0x200)+32*TilePaletteManager_PalettePool_HandleToIndex(palettePool,node),32);}
}do{entry++;}while(0);
}
}
