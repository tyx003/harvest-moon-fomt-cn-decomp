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

#define INITM(S,O) ({u16 x,y;TSDC*sz;x=14;y=2;sz=(S);sz->half[0]=x;(O)->half[1]=y;((TSDC*)((u8*)sz+HZ(k)))->word;})
extern u8 D_080FA898[];
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
void DmaTransfer_CopyMemoryDma3(void*,void*,u16);void DmaTransfer_FillMemoryDma3(i32,void*,i32);
void func_0804E780(u32,void*,i32,i32,void*,void*,i32);
void func_0805E4D4(void*,void*,i32);void func_080D30D0(void*,void*,u16,void*);void func_080D314C(void*,void*,i32);
typedef struct{void*data;u16 size;} SpanDC;
typedef struct{SpanDC a,b,c,d;} RectDC;
typedef struct{u16 w,h;} SizeDC;
static inline void clearDC(SpanDC*s){s->data=0;s->size=0;}
static inline u16 lenDC(SpanDC*s){return s->data?s->size:0;}
static inline i32 handleDC(u8*p){return TilePaletteManager_PalettePool_HandleToIndex(p,*(i32*)(p+4));}
static inline i32 tilesDC(u8*p){return TilePaletteManager_TilePool_ResolveHandle(p,*(i32*)(p+4));}
typedef union{u16 half[2];u32 word;}TSDC;static inline u32 InitDC(TSDC*sz){u16 x,y;x=14;y=2;sz->half[0]=x;sz->half[1]=y;return sz->word;}
static inline SizeDC*MakeDC(SizeDC*s,u16 w,u16 h){s->w=w;s->h=h;return s;}
static inline void fillDC(SizeDC*s,u8*b){*(volatile u16*)&s->w=14;*(volatile u16*)&s->h=2;func_0804E5C8(*(u32*)s,b,0);}
static inline void drawDC(SizeDC*s,u8*b,u8*data){s->w=14;s->h=2;func_0804E780(*(u32*)s,b,0,0,data,0,1);}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline u32 InitD2(TSDC*sz,TSDC*o){u16 x,y;x=14;y=2;sz->half[0]=x;o->half[1]=y;return sz->word;}
void func_0805D968(u8*p){u8*data,*tbl;
struct{RectDC rect,tmp;u32 pad;u8 buf[896];TSDC size,copy;}l;
i32 i,row,one;i32 k,j,idx,nextrow;u16 w,h;u8*map;u16 tile,*top,*bottom;u32 next,other;u8*dest;void*src,*out;TSDC *fillPtr;TSDC *sizePtr;u8 *buffer;
clearDC(&l.rect.a);clearDC(&l.rect.b);clearDC(&l.rect.c);clearDC(&l.rect.d);
{u8*anim;void*owner,*vt;u16 index;u32 offset;u16**frames;anim=p+128;owner=*(void**)anim;vt=*(void**)owner;index=*(u16*)(anim+12);anim+=4;offset=index*4;frames=(u16**)anim;{u16 fr=*(u16*)((u8*)*frames+offset);func_080D30D0((u8*)&l.tmp+HZ(fr),owner,fr,*(void**)((u8*)vt+16));}}
func_080D314C(&l.tmp,&l.tmp,32);l.rect=l.tmp;
DmaTransfer_CopyMemoryDma3(l.rect.c.data,(void*)((MEM_PALETTE + 0x200)+(handleDC(p+0x134)<<5)),lenDC(&l.rect.c));
func_0805E4D4(&l.tmp,p+0x50,0);l.rect=l.tmp;
src=l.rect.c.data;out=(void*)((MEM_PALETTE + 0x200)+(handleDC(p+0x144)<<5));DmaTransfer_CopyMemoryDma3(src,out,lenDC(&l.rect.c));
src=l.rect.b.data;out=(void*)((MEM_VRAM + 0x10000)+(tilesDC(p+0x13C)<<5));DmaTransfer_CopyMemoryDma3(src,out,lenDC(&l.rect.b));
one=1;do{k=0;}while(0);do{do{do{sizePtr=&l.size;}while(0);}while(0);}while(0);fillPtr=&l.copy;buffer=l.buf;do{func_0804E5C8(INITM(&l.size,sizePtr),l.buf+HZ(k),0);
tbl=p+0xAE0;data=D_080FA898+tbl[k]*20;func_0804E780(InitD2((TSDC*)((u8*)&l.copy+HZ(data)),fillPtr),l.buf,0,0,data,0,one);
{u8*b2=buffer+HZ(k);do{DmaTransfer_CopyMemoryDma3(b2,(void*)((MEM_VRAM + 0x2800)+k*896),896);}while(0);}k++;}while(k<=9);
DmaTransfer_FillMemoryDma3(-1,p+0x2D0+HZ(p[1])+HZ(p[2])+HZ(p[3])+HZ(p[4])+HZ(p[5])+HZ(p[6])+HZ(p[7])+HZ(p[8])+HZ(p[9])+HZ(p[10])+HZ(p[11])+HZ(p[12])+HZ(p[13])+HZ(p[14]),2048);
tile=0x2140;i=0;map=p+0x2D4;
do{j=0;row=i*2;next=tile+28;nextrow=i+1;
do{((u16*)(map+((row+4)<<6)))[j]=tile+j;((u16*)(((row+5)<<6)+(u32)map))[j]=tile+14+j;j++;}while(j<=13);tile=next;i=nextrow;}while(i<=9);
DmaTransfer_CopyMemoryDma3(p+0x2D0+HZ((u32)buffer+p[0]),(void*)(MEM_VRAM + 0xF000),2048);
}
