/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i16 a; i32 b, c, d; } UploadRec;
typedef struct { UploadRec *begin; UploadRec *end; i32 pad; UploadRec *cap; } Vec;
typedef struct { u32 count; UploadRec data[40]; } RecList;
typedef struct {u16 x,y;} Size;
#define W(p,n) (*(u32 *)((u8 *)(p)+(n)))
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define TV(o,i) ({u32 t8_=(i)*8;u8 *ob_=(o)+0x6ac;*(u32*)(ob_+t8_+HZ(t8_));})
#define B(p) ((u8 *)W(p,8))
extern u8 D_084D7AF8[],D_084D7B78[],D_084D91B8[],D_084D9238[],D_084D7918[],D_084D7998[],D_084D84F8[],D_084D8578[];
void *func_080CFA7C(i32);
void func_080CFAE4(void *);
void *func_080D3378(i32);
void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
void *SceneContext_GetTransferQueue(void*);
void func_0804E5C8(u32,void*,u32);
void func_0804E780(void *, ...);
void func_0804E81C(void *,u32,i32,i32,i32,i32);
u32 func_0800CE54(void*);
i32 func_0800D3B0(void*,u32);
i32 func_0800D3D8(void*,u32);
u8 func_0809AC50(i32);
void *func_0809AC2C(i32);
i32 func_0809AC60(i32);
u32 func_08085A3C(void *,i32);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline UploadRec *AllocElems(u32 n) { return n != 0 ? (UploadRec *)Allocate(n * 16) : 0; }
static inline UploadRec *UCopy(UploadRec *first, UploadRec *last, UploadRec *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline UploadRec *UFillN(u32 n, UploadRec *first, const UploadRec *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(UploadRec *first, UploadRec *last) { for (; first != last; first++) { } }
static inline void Deallocate(UploadRec *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Vec *v, UploadRec *pos, u32 n, const UploadRec *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); UploadRec *new_start = AllocElems(len); UploadRec *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { UploadRec *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { UploadRec *ec = (UploadRec*)(len*16+(u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Vec *v, const UploadRec *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline void FillInsert2(Vec *v, UploadRec *pos, u32 n, const UploadRec *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); UploadRec *new_start = AllocElems(len); UploadRec *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { UploadRec *l = v->end; UploadRec *bg=v->begin; Destroy(bg, l); Deallocate(bg); } { UploadRec *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack2(Vec *v, const UploadRec *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert2(v, v->end, 1, x); } }
static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline UploadRec *MakeUpload(UploadRec *e, i32 src, i32 dst, i32 size) { DmaTransfer_BuildCopyDescriptor(e, src, dst, size); return e; }
static inline void push16(u32 *q,UploadRec *e){UploadRec *d;if(*q<=39){d=(UploadRec*)((u8*)q+(*q*16+4));if(d)*d=*e;(*q)++;}}
static inline void clear16(RecList *m) { UploadRec *b=m->data; UploadRec *e=(UploadRec*)((u8*)m+(m->count*16+4)); Destroy(b,e); m->count-=e-b; }
static inline void ClearRow(u8 *o,u32 i,u32 ro){ Size s; u8 *b=(u8*)(i*0x304+(u32)o); b+=ro; func_0804E5C8(*(u32*)mkSize(&s,12,2),b+4,0); }
static inline void PrintRow(u8 *o,u32 i,void *name,u32 ro){ Size s; u32 one=1; u8 *b=(u8*)(i*0x304+(u32)o); b+=ro; func_0804E780((void *)*(u32*)mkSize(&s,12,2),b+4,0,0,name,0,one); }
i32 func_080853E4(u8 *o,i32 mode) {
 UploadRec r,rec; u32 row; i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdi11; i32 pdi12; i32 pdi13; i32 pdi14; i32 pdi15; i32 pdi16; i32 pdi17; i32 pdi18; i32 pdi19; i32 pdi20; i32 pdi21; i32 pdi22; i32 pdi23; i32 pdi24; i32 pdi25; i32 pdi26; i32 pdi27; i32 pdi28; i32 pdi29; i32 pdi30; i32 pdi31; i32 pdi32; i32 pdi33; i32 pdi34; i32 pdi35; i32 pdi36; i32 pdi37; i32 pdi38; i32 pdi39; i32 pdi40; i32 pdi41; i32 pdi42; i32 pdi43; i32 pdi44; i32 pdi45; i32 pdi46; u32 i,j,k,t2; i32 item1,item2; Vec *v;u8 *bb;
 row=4;
 {RecList *m=(RecList*)(o+32);UploadRec *b=m->data;UploadRec *e=(UploadRec*)((u8*)m+(m->count*16+4));u32 c;{UploadRec *l,*f;do{do{l=(UploadRec*)((u8*)e+HZ(e));}while(0);}while(0);f=(UploadRec*)((u8*)b+HZ(b));do{c=*(u32*)((u8*)m+HZ(l));}while(0);bb=B(o);for(;f!=l;f++){}}m->count=c-(e-b);i=0;}
 while(i<func_0800CE54(bb+0x5f0) && TV(o,i)!=-1){
  item1=0;item2=0;
  if(mode==30)item1=func_0800D3B0(B(o)+0x5f0,TV(o,i));else item2=func_0800D3D8(B(o)+0x5f0,TV(o,i));
  r.b=16;r.a=row*8;
  if(mode==30){r.c=(i32)D_084D7AF8;r.d=(i32)D_084D7B78;}else{r.c=(i32)D_084D91B8;r.d=(i32)D_084D9238;}
  push16((u32*)(o+32),&r);
  if(mode==30){if(func_0809AC50(item1)){r.b=32;r.c=(i32)D_084D7918;r.d=(i32)D_084D7998;push16((u32*)(o+32),&r);}}
  else{if(func_0809AC50(item2)){r.b=32;r.c=(i32)D_084D7918;r.d=(i32)D_084D7998;push16((u32*)(o+32),&r);}}
  ClearRow(o,i,0x770);
  if(mode==30)PrintRow(o,i,func_0809AC2C(item1),0x770);else PrintRow(o,i,func_0809AC2C(item2),0x770);
  { i32 tile=(i+9)*24+0xD0; Vec *t=SceneContext_GetTransferQueue(o); u8 *src=(u8*)(i*0x304+(u32)o)+0x774; v=t;
  {UploadRec *x=MakeUpload(&rec,(i32)src,MEM_VRAM+(tile<<5),0x300); PushBack2(v,x);}
  func_0804E81C(*(u8**)(W(o,28)+24)+(row<<6)+12,(u16)tile,12,2,0,32); }
  t2=808;
  { v=SceneContext_GetTransferQueue(o); {UploadRec *x=MakeUpload(&rec,(i32)D_084D84F8,MEM_VRAM+(t2<<5),128); PushBack(v,x);} }
  v=SceneContext_GetTransferQueue(o); {UploadRec *x=MakeUpload(&rec,(i32)D_084D8578,(MEM_PALETTE + 0x20),32); PushBack(v,x);}
  if(mode==30){for(j=0;j<func_08085A3C(o,func_0809AC60(item1));j++)func_0804E81C(*(u8**)(W(o,28)+24)+((row+1)<<6)+38+j*2,(u16)t2,1,1,1,32);}
  else{for(k=0;k<func_08085A3C(o,func_0809AC60(item2));k++)func_0804E81C(*(u8**)(W(o,28)+24)+((row+1)<<6)+38+k*2,(u16)t2,1,1,1,32);}
  row+=2;i++;bb=B(o);
 }
 
     j=100; j=101; j=102; j=103; j=104; j=105; j=106; j=107; j=108;
    return row;
}
