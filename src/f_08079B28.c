/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef union { u32 word; u16 half[2]; } TileSize;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define PackTileSize(p,x,y) ({u16*pp=(p);pp[0]=x;pp[1]=y;*(u32*)pp;})
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32); i16 *SceneContext_GetDisplayRegs(void*);
void DmaTransfer_CopyMemoryDma3(void*,void*,i32); void DmaTransfer_FillMemoryDma3(i32,void*,i32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
void func_0804E3D4(u32,void*,i32,i32,i32,i32,i32);
i32 func_08079E54(void*,i32); void func_0807A2B0(void*,u8*,void*);
void *func_080CFA7C(u32); void *func_080D3378(u32); void func_080CFAE4(void*);
void *func_080D31B0(void*,void*,u32);
typedef struct VecA { i32 *begin,*end,*unused,*cap; } VecA;
static inline void *bytesAllocA(u32 n){void*q=func_080CFA7C(n);if(!q)q=func_080D3378(n);return q;}
static inline i32 *allocateA(u32 n){return n!=0?(i32*)bytesAllocA(n*4):0;}
static inline void *copyTrivialA(void*first,void*last,void*result){return (last==first)?result:((char*)func_080D31B0(result,first,((char*)last-(char*)first)))+((char*)last-(char*)first);}
static inline u32 *maxA(u32 *a,u32 *b){return *a<*b?b:a;}
/* Appends one i32 to a vector (begin/end/cap); when full it grows the
 * storage (the new size and count live in the scratch locals of the caller). */
#define VecAppend(v0,value0) do { VecA *v=(v0); i32 *value; i32 *pos; value=(value0); \
pos=v->end; \
if(pos!=v->cap) {if(pos) *pos=*value; v->end=v->end+1;} \
else { \
u32 len,count; i32 *ns,*nf,*old; i32 *pos2; pos2=pos; \
{u32 c=1,sz;win.count=c;sz=pos2-v->begin;win.size=sz;len=sz+*maxA(&win.size,&win.count);} \
ns=allocateA(len); \
nf=(i32*)copyTrivialA(v->begin,pos2,ns); \
count=win.count;old=v->begin;while(count) {*nf++=*value;count--;} \
if(old)func_080CFAE4(old); \
{i32*e=(i32*)(len*4+(u32)ns);v->begin=ns;v->end=nf;v->cap=e;} \
} \
} while(0)
/* Sets b to the window's byte offset k and packs a 1x2-tile size into *ptr. */
#define SZK(ptr,b,k) ({u16*q_=(ptr); (b)=(u8*)&win+(k); PackTileSize(q_,2,2);})
#define SZKZ(ptr,b,k,z) ({u16*q_=(ptr); (z)=0; (b)=(u8*)&win+(k); PackTileSize(q_,2,2);})
static inline u32 PackTileSizeSplit(u16*q,u16*p,u16 x,u16 y){q[0]=x;p[1]=y;return *(u32*)q;}
#define LINE_TEXT (*(u8***)(scene+0xA5C))
#define SCENE_WORD(o) (*(i32*)(scene+(o)))
/* Lays out one message list in the scene: finds the <NNN> condition line,
 * rebuilds the list of lines marked 0x819A, clears and redraws the BG tile
 * rows for each text line, then draws the title glyphs and sets the display
 * registers. */
void func_08079B28(u8 *scene) {
struct {union {u8 title[40]; struct {u8 digits[4],line[36];} part;} text; u8 tile[128];u8 gbuf[4];i32 val;u32 size,count;u16 sizes[8];} win; i16 lineCount; i32 i,j,k,row,glyph; u8 *str,*dest,*gb;  u16 ch; i16 *out; u32 t; u32 rowBytes; u32 offA,offB,offC;
rowBytes=0x700;lineCount=0;
{i32 iy;while((iy=lineCount, LINE_TEXT[iy])) {
{i32 ix=lineCount;if(LINE_TEXT[ix][0]=='<') {str=LINE_TEXT[ix];if((u8)(str[1]-'0')<=9) {
for(j=0;j<=2;j++) win.text.title[j]=str[j+1]-'0';
if(func_08079E54(scene,win.text.title[0]*100+win.text.title[1]*10+win.text.title[2])==1)break;
}}}
lineCount++;
}}
lineCount--;
if(lineCount+2>10)SCENE_WORD(0x848)=(lineCount+2-10)<<20;else SCENE_WORD(0x848)=0;
do{do{do{do{do{((VecA*)(scene+0xA60))->end=((VecA*)(scene+0xA60))->begin;}while(0);}while(0);}while(0);}while(0);}while(0);
i=0;if(i<lineCount) {itop:
{u8 *s2;do{s2=LINE_TEXT[i+1];}while(0);if(((s2[0]<<8)|s2[1])==0x819A){do{do{do{win.val=i;}while(0);}while(0);}while(0);VecAppend((VecA*)(scene+0xA60),&win.val);}
}i++;
if(i<lineCount) goto itop;}
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0xC00),0xE00);
{i32 one,zz;one=1;zz=0;offC=184;row=0;do {
{u16 vx=28,vy=2;func_0804E5C8(PackTileSizeSplit((u16*)((u8*)&win+offC),&win.sizes[0],vx,vy),scene+20,0);}
{u8*ln;u16*q2;if(row<lineCount && LINE_TEXT[row+1]) {
{func_0807A2B0(scene,LINE_TEXT[row+1],(ln=win.text.part.line,q2=&win.sizes[2],ln));
func_0804E780(PackTileSize(q2,28,2),scene+20,0,0,ln,zz,one);}}
}
DmaTransfer_CopyMemoryDma3(scene+20,(void*)((MEM_VRAM + 0x1A00)+row*0x700),0x700);
row++;}while(row<=8);
}
{u8 *tb=scene+0x820; DmaTransfer_FillMemoryDma3(0,(void*)((TilePaletteManager_TilePool_ResolveHandle(tb,*(i32*)(tb+4))<<5)+(MEM_VRAM + 0x10000)),0x700);}
if(LINE_TEXT[0]) {
func_0807A2B0(scene,LINE_TEXT[0],win.text.title);
glyph=0;offA=40;offB=40;
gb=win.gbuf;
for(;glyph<=13;glyph++){
gb[0]=win.text.title[glyph*2];if(!gb[0])goto gdone;
gb[1]=win.text.title[glyph*2+1];
{u8*b1,*b2;i32 zg;func_0804E5C8(SZK(&win.sizes[4],b1,offA),b1,0);
ch=((u32)gb[0]<<8)|gb[1];
func_0804E3D4(SZKZ(&win.sizes[6],b2,offB,zg),b2,0,0,ch,zg,1);}
{u8 *tb=scene+0x820; DmaTransfer_CopyMemoryDma3(win.tile,(void*)(((TilePaletteManager_TilePool_ResolveHandle(tb,*(i32*)(tb+4))+glyph*4)<<5)+(MEM_VRAM + 0x10000)),128);}
} gdone:;
}
out=SceneContext_GetDisplayRegs(scene);*(u16*)win.text.title=0x1E40;*out=0x1E40;
 j=100; j=101; j=102; j=103; j=104;
    }
