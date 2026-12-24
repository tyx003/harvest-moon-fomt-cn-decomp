/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
u16 *SceneContext_GetDisplayRegs(void*);
void DmaTransfer_CopyMemoryDma3(void*,void*,u32); static inline u8 *FootP(u8 *s){u8 *q=s;u8 *r=q;q=0;return r;}void DmaTransfer_FillMemoryDma3(u32,void*,u32);
void func_080510AC(void*,i32,i32,i32,i32,i32,i32);
void func_0804E3D4(u32,void*,i32,i32,i32,i32,i32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
void func_08052068(void*,void*,i32);void *func_0809AC2C(void*);
void func_08051AC0(void*,i32,i32,i32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
extern void *D_080F97CC;extern u32 D_080F97D0;extern void *D_080F97D4;extern u8 D_080F97D9[];extern u16 D_080F996C[];extern u8 D_080F9994[];
typedef struct {u16 w,h;} Dim517;
typedef struct {u8 kind,pad;i16 value;} Rec517;
typedef struct {void *p;u16 n;} Part517;
typedef struct {Part517 a,b,c,d;} Blob517;
typedef union {struct {u16 temp,pad;u32 x;u8 glyph[132];} s;Blob517 b;} Work517;
typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
extern i32 func_080D30D0(void *,void *,u16,TargetFn);
static inline void callF(Blob517 *out,void *m,u16 k,TargetFn *fn){func_080D30D0(out,m,k,*fn);}
static inline void GetF(Blob517 *t,u8 *o,u8 *a,u32 k){void *res=*(void**)a;u8 *vt=*(u8**)res;u32 idx=*(u16*)(a+0xc)*4;callF(t,res,*(u16*)(*(u8**)(o+k)+idx),(TargetFn*)(vt+16));}
#define Set798(r,v,n) (*(r)=(*(v)=(n)))
static inline u32 Make517(Dim517 *p,u16 w,u16 h){p->w=w;p->h=h;return *(u32*)p;}
static inline u16 ASz(Part517 *e){return e->p?e->n:0;}
static inline void Fill4(u32 sz,void *dst,u32 col){func_0804E5C8(sz,dst,col);}
static inline void Draw4(u32 sz,void *dst,i32 x,i32 y,void *s,i32 a,i32 b){func_0804E780(sz,dst,x,y,s,a,b);}
void func_0805147C(u8 *o){
 Work517 work;u8 text[772];u8 footer[1408];Dim517 d1;Rec517 record;Dim517 d2,d3,d4,d5,d6;
 i32 j,group,previous,y,z0;u32 offF;u32 tile;i16 number,hundreds,tens;i32 rem;u16 *top,*bottom;i32 i;
 Set798(SceneContext_GetDisplayRegs(o)+8,&work.s.temp,0);
 Set798(SceneContext_GetDisplayRegs(o)+9,&work.s.temp,4);
 Set798(SceneContext_GetDisplayRegs(o)+10,&work.s.temp,0);
 Set798(SceneContext_GetDisplayRegs(o)+11,&work.s.temp,0);
 Set798(SceneContext_GetDisplayRegs(o)+12,&work.s.temp,0);
 Set798(SceneContext_GetDisplayRegs(o)+13,&work.s.temp,0);
 Set798(SceneContext_GetDisplayRegs(o)+14,&work.s.temp,0);
 Set798(SceneContext_GetDisplayRegs(o)+15,&work.s.temp,0);
 DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),32);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE000),0x800);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE800),0x800);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF000),0x800);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF800),0x800);
 {u16 *rg=SceneContext_GetDisplayRegs(o)+0;u16 *vp=&work.s.temp;*vp=0x1F40;z0=0;*rg=*vp;}
 Set798(SceneContext_GetDisplayRegs(o)+7,&work.s.temp,0x1C43);
 Set798(SceneContext_GetDisplayRegs(o)+6,&work.s.temp,0x1D41);
 Set798(SceneContext_GetDisplayRegs(o)+5,&work.s.temp,0x1E42);
 Set798(SceneContext_GetDisplayRegs(o)+4,&work.s.temp,0x1F40);
 DmaTransfer_CopyMemoryDma3(D_080F97CC,(void*)MEM_VRAM,D_080F97D0);
 DmaTransfer_FillMemoryDma3(0x30003,(void*)(MEM_VRAM + 0xE000),0x800);
 func_080510AC((void*)(MEM_VRAM + 0xE800),0,0,32,3,z0,z0);
 DmaTransfer_CopyMemoryDma3(D_080F97D4,(void*)MEM_PALETTE,32);
 *(u16*)(MEM_PALETTE + 0x40)=0x3E0;*(u16*)(MEM_PALETTE + 0x42)=z0;*(u16*)(MEM_PALETTE + 0x44)=0x4218;
 { i32 i1=0; {u32 off8=8;for(;i1<=12;i1++){u32 ch=D_080F996C[i1];i32 one=1;func_0804E3D4(Make517(&d1,2,2),(u8*)&work+off8,0,0,ch,0,one);DmaTransfer_CopyMemoryDma3(work.s.glyph,(void*)((MEM_VRAM + 0x1800)+i1*128),128);}}
 } DmaTransfer_FillMemoryDma3(0x03FF03FF,o+184,0x800);
 {Rec517 *rp=&record;record.kind=0;rp->value=0;}group=0;previous=1000;i=0;{u32 offA=140,offB=140;i32 one2=1;
 do{
  
  func_08052068(*(u8**)(o+8)+0x2C4C,&record,i);
  func_0804E5C8(Make517(&d2,12,2),(u8*)&work+(((u32)i>>31>>1)+140),0);
  {u8 k=record.kind;if(k==0){void *nm=func_0809AC2C(*(u8**)(o+8)+0x1C70);func_0804E780(Make517(&d3,12,2),(u8*)&work+offA,0,0,nm,k,one2);}
  else { u8 *nm=D_080F97D9+13*(u8)(*(u16*)&record+0); func_0804E780(Make517(&d4,12,2),(u8*)&work+offB,0,0,nm,0,one2); }}
  DmaTransfer_CopyMemoryDma3(text,(void*)((MEM_VRAM + 0x2800)+i*768),768);
  tile=(u32)(0x21400000+i*0x180000)>>16;
  j=0;
  for(;j<=11;j++){i32 t0=(i*2+4)<<6;i32 t1=(i*2+5)<<6;u8 *m0=(u8*)((u32)(o+184)|((u32)tile>>31>>1));u8 *m14=m0+14;((u16*)((u32)t0+(u32)m14))[j]=tile+j;((u16*)((u32)t1+(u32)m14))[j]=tile+j+12;}
  if(i==0||record.value!=previous){group=i;previous=record.value;}
  if(group==9)func_08051AC0(o,0,i*2+4,1);
  y=i*2+4;
  func_08051AC0(o,2,y,(group+1)%10);
  func_08051AC0(o,4,y,12);
  number=record.value;{i32 h=(number/100)<<16;if(h>>16)func_08051AC0(o,20,y,h>>16);rem=(i16)(number-((i32)(h|((u32)h>>16))>>16)*100);}{i32 t=(rem/10)<<16;func_08051AC0(o,22,y,t>>16);func_08051AC0(o,24,y,10);rem-=((i32)(t|((u32)t>>16))>>16)*10;}
  func_08051AC0(o,25,y,(i32)(i16)rem);
  func_08051AC0(o,27,y,11);
  offF=912;i++;
 }while(i<=9);}
 DmaTransfer_CopyMemoryDma3(o+184,(void*)(MEM_VRAM + 0xF000),0x800);DmaTransfer_FillMemoryDma3(0x03FF03FF,o+184,0x800);
 Fill4(Make517(&d5,22,2),footer,0);
 { void *s6=D_080F9994; i32 one=1; Draw4(Make517(&d6,22,2),footer,0,0,s6,0,one); }
 DmaTransfer_CopyMemoryDma3((u8*)&work+offF,(void*)(MEM_VRAM + 0x2000),1408);
 {u16 tile2=0x2100;i32 j2=0;i32 t27=tile2+22;bottom=(u16*)(o+320);{u8 *r1=(u8*)((u32)(o+248)|((u32)bottom>>31>>1));top=(u16*)((u32)(r1+8)|((u32)bottom>>31>>1));}for(;j2<=21;j2++){top[j2]=tile2+j2;*bottom++=t27++;}}
 DmaTransfer_CopyMemoryDma3(o+184,(void*)(MEM_VRAM + 0xF800),0x800);
 GetF(&work.b,o,o+64,68);
 {void *s=work.b.c.p;u8 *r=o+176;DmaTransfer_CopyMemoryDma3(s,(void*)((TilePaletteManager_PalettePool_HandleToIndex(r,*(i32*)(r+4))<<5)+(MEM_PALETTE + 0x200)),ASz(&work.b.c));}
 













 
}
