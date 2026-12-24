/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
void func_0804E5C8(u32 size, void *dest, u32 color);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 x,y;} Size59;
typedef struct {void *p;u16 n;u16 pad;} Blob59;
typedef struct {u8 pad[8];Blob59 tiles,pal;u8 rest[12];} Res59;
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
void DmaTransfer_CopyMemoryDma3(const void*,void*,u16);
void DmaTransfer_FillMemoryDma3(i32,void*,i32);
void func_0804E780(Size59,void*,i32,i32,const void*,i32,i32);
void func_0805E4D4(void*,void*,i32);
void *func_0809AC2C(i32);
extern u8 D_084D8F38[],D_084D8FB8[],D_084D7918[],D_084D7998[],D_080F9FD6[],D_080FA73C[],D_080FA758[],D_080FA764[];
typedef struct {i32 a,b;} Handle59;
static inline i32 Pal59(Handle59 *h){return TilePaletteManager_PalettePool_HandleToIndex(h,h->b);}
static inline i32 Tile59(Handle59 *h){return TilePaletteManager_TilePool_ResolveHandle(h,h->b);}
static inline Size59 *Make59(Size59 *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline u32 Pack59(Size59 *p){return *(u32*)p;}
static inline u16 Len59(Blob59 *b){u16 n;void *p;p=b->p;n=0;if(p)n=b->n;return n;}
static inline Blob59 *BlobPtr59(Blob59 *b){return b;}
static inline void *Buf59(void *p){return p;}
static inline void F4T59(u32 sz,void *buf){func_0804E5C8(sz,buf,0);}
static inline void Draw59(Size59 sz,void *buf,const void *txt,i32 one){func_0804E780(sz,buf,0,0,txt,0,one);}
static inline void Dma59(const void *src,void *dst,u16 n){DmaTransfer_CopyMemoryDma3(src,dst,n);}
void func_08059D6C(u8 *obj,i32 mode){
Res59 res;
u8 small[0x304],large[0x800];
Size59 a,b,c,d,e,g,f,h;
u8 *rec;
i32 k;
i32 i,j,q,r;
u16 tile;
if(mode==0){
func_0805E4D4(&res,obj+0x170,0);
{Blob59 *bp=&res.pal; void *pp; do{pp=bp->p;}while(0); DmaTransfer_CopyMemoryDma3(pp,(void*)((MEM_PALETTE + 0x200)+(Pal59((Handle59*)(obj+0x648))<<5)),Len59(bp));}
DmaTransfer_CopyMemoryDma3(BlobPtr59(&res.tiles)->p,(void*)((MEM_VRAM + 0x10000)+(Tile59((Handle59*)(obj+0x640))<<5)),Len59(&res.tiles));
DmaTransfer_CopyMemoryDma3(D_084D8F38,(void*)((MEM_VRAM + 0x10A00)+(Tile59((Handle59*)(obj+0x610))<<5)),0x80);
DmaTransfer_CopyMemoryDma3(D_084D8FB8,(void*)((MEM_PALETTE + 0x200)+(Pal59((Handle59*)(obj+0x620))<<5)),0x20);
}else{
DmaTransfer_CopyMemoryDma3(D_084D7918,(void*)((MEM_VRAM + 0x10A00)+(Tile59((Handle59*)(obj+0x610))<<5)),0x80);
DmaTransfer_CopyMemoryDma3(D_084D7998,(void*)((MEM_PALETTE + 0x200)+(Pal59((Handle59*)(obj+0x620))<<5)),0x20);
}
rec=obj+0x110c;
k=0;
do{
F4T59(Pack59(Make59(&a,12,2)),small);
if(*(u16*)(rec+32)<=39){
const void *text;
text=D_080F9FD6+13**(u16*)(rec+32);
Draw59(*Make59(&b,12,2),small,text,1);
}else{
void *text;
text=func_0809AC2C(*(i32*)(obj+0x11bc));
Draw59(*Make59(&c,12,2),small,text,1);
}
DmaTransfer_CopyMemoryDma3(small,(u8*)((MEM_VRAM + 0x2800)+k*0x300),0x300);
do{k++;}while(0);
rec+=44;
}while(k<4);
F4T59(Pack59(Make59(&d,32,2)),large);
{const void *txt=D_080FA73C; i32 one=1; Draw59(*Make59(&e,32,2),large,txt,one);}
DmaTransfer_CopyMemoryDma3(Buf59(large),(void*)(MEM_VRAM + 0x4000),0x800);
F4T59(Pack59(Make59(&g,32,2)),large);
if(mode==0){const void *txt=D_080FA758; Draw59(*Make59(&f,32,2),large,txt,1);}
else{const void *txt=D_080FA764; Draw59(*Make59(&h,32,2),large,txt,1);}
DmaTransfer_CopyMemoryDma3(Buf59(large),(void*)(MEM_VRAM + 0x4800),0x800);
DmaTransfer_FillMemoryDma3(-1,obj+0x8ca,0x800);
tile=0x2140;
{
i32 i1=0;
do{
u32 base=(u32)(obj+0x8d2);
for(j=0;j<=11;j++){
*(u16*)((((i1*2+6)<<6)+base)+j*2)=tile+j;
*(u16*)((((i1*2+7)<<6)+base)+j*2)=tile+12+j;
}
tile+=24;
i1++;
}while(i1<=3);
}
for(i=0;i<=63;i++){
u8 *m=obj+0x8ca;
q=i/32;
r=(i%32)*2;
*(u16*)(m+(r+((q+4)<<6)))=i+0x2200;
*(u16*)(m+(r+((q+15)<<6)))=i+0x2240;
}
do{do{do{do{DmaTransfer_CopyMemoryDma3(obj+0x8ca,(void*)(MEM_VRAM + 0xF000),0x800);}while(0);}while(0);}while(0);}while(0);
}
