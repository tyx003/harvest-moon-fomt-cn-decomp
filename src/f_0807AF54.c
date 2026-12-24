/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
u32 func_0807B498(i32, i32);
#undef EC
u32 func_0800C550(u8 *object);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct BRec { u32 a,b,c,d; } BRec;
typedef struct BVec { BRec *start,*end,*unused,*cap; } BVec;
typedef struct BFixed { u32 count; BRec data[40]; } BFixed;
typedef struct BSize { u16 w,h; } BSize;
typedef struct BSlot { u32 hdr; u8 bmp[768]; } BSlot;
typedef struct BIdEnt { i32 id,pad; } BIdEnt;
BVec *SceneContext_GetTransferQueue(void *);
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
static inline void Transfer(BRec *e,const void *src,i32 dest,i32 n) { DmaTransfer_BuildCopyDescriptor(e,(i32)src,dest,n); }
i32 func_0800C874(void *,i32);
i32 func_0809AC2C(i32);
u8 func_0809AC50(i32);
void func_0804E780(u32,void *,i32,i32,i32,i32,i32);
void func_0804E81C(u8 *,u16,i32,i32,i32,i32);
void func_0804E5C8(u32,void *,u32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
extern u8 D_084D8638[],D_084D86B8[],D_084D7918[],D_084D7998[],D_084D84F8[],D_084D8578[];
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define SLOTP(o,i) (((BSlot *)((o)+0x710))+(i))
#define COOP(o) (*(u8 **)((o)+8)+0x410)
typedef struct BObj { u8 p[0x6ac]; BIdEnt ids[64]; } BObj;
#define IDS(o) (((BObj *)(o))->ids)
#define TMAP(o) (*(u8 **)(*(u8 **)((o)+28)+24))
static inline u32 *MkSize(BSize *p,u16 w,u16 h) { p->w=w; p->h=h; return (u32 *)p; }
static inline const u32 *Max(const u32 *a,const u32 *b) { if (*a<*b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p=func_080CFA7C(bytes); if (p==0) { p=func_080D3378(bytes); } return p; }
static inline BRec *UCopy(BRec *first,BRec *last,BRec *result) {
 for (; first!=last; first++,result++) { if (result!=0) { *result=*first; } }
 return result;
}
static inline BRec *UFillN(u32 n,BRec *first,const BRec *x) {
 for (; n!=0; n--,first++) { if (first!=0) { *first=*x; } }
 return first;
}
static inline void Destroy(BRec *first,BRec *last) { for (; first!=last; first++) { } }
static inline void Deallocate(BRec *p) { if (p!=0) { func_080CFAE4(p); } }
static inline BRec *AllocElems(u32 n) { return n!=0 ? (BRec *)Allocate(n*16) : 0; }
static inline void FillInsert(BVec *v,BRec *pos,u32 n,const BRec *x) {
 u32 old_size=v->end-v->start;
 u32 len=old_size+*Max(&old_size,&n);
 BRec *new_start=AllocElems(len);
 BRec *new_finish;
 new_finish=new_start;
 new_finish=UCopy(v->start,pos,new_finish);
 if (n==1) {
  if (new_finish!=0) { *new_finish=*x; }
  new_finish++;
 } else {
  new_finish=UFillN(n,new_finish,x);
 }
 { BRec *l=v->end; Destroy(v->start,l); }
 Deallocate(v->start);
 { BRec *ec=new_start+len; v->start=new_start; v->end=new_finish; v->cap=ec; }
}
static inline void PushBack(BVec *v,const BRec *x) {
 if (v->end!=v->cap) {
  if (v->end!=0) { *v->end=*x; }
  v->end++;
 } else {
  FillInsert(v,v->end,1,x);
 }
}
static inline BRec *UCopyG(BRec *first,BRec *last,BRec *result) { goto test; do { if (result!=0) { *result=*first; } first++; result++; test:; } while (first!=last); return result; }
static inline void FillInsert2(BVec *v,BRec *pos,u32 n,const BRec *x) {
 u32 old_size=v->end-v->start;
 u32 len=old_size+*Max(&old_size,&n);
 BRec *new_start=AllocElems(len);
 BRec *new_finish;
 new_finish=new_start;
 new_finish=UCopy(v->start,pos,new_finish);
 if (n==1) {
  if (new_finish!=0) { *new_finish=*x; }
  new_finish++;
 } else {
  new_finish=UFillN(n,new_finish,x);
 }
 { BRec *l=v->end; BRec *s=v->start; Destroy(s,l); do{Deallocate(s);}while(0); }
 { u32 bytes=len*16; BRec *ec=(BRec *)(bytes+(u32)new_start); v->start=new_start; v->end=new_finish; v->cap=ec; }
}
static inline void PushBack2(BVec *v,const BRec *x) {
 if (v->end!=v->cap) {
  if (v->end!=0) { *v->end=*x; }
  v->end++;
 } else {
  FillInsert2(v,v->end,1,x);
 }
}
static inline const BRec *Ref(const BRec *e) { return e; }
static inline void FixedPush(BFixed *v,const BRec *r) {
 if (v->count<40) { BRec *p=&v->data[v->count]; if (p) *p=*r; ++v->count; }
}
static inline void SlotClear(BSlot *s) { BSize sz; func_0804E5C8(*MkSize(&sz,12,2),s->bmp,0); }
static inline u8 *SlotBitmap(BSlot *s) { return s->bmp; }
static inline void SlotDraw(BSlot *s,i32 label,u32 z,u32 one) { BSize sz; func_0804E780(*MkSize(&sz,12,2),s->bmp,0,0,label,z,one); }
i32 func_0807AF54(u8 *o) {
 BRec rec,cmd;
 u32 cv; i32 row; i32 item; i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdi11; i32 pdi12; i32 pdi13; i32 pdi14; i32 pdi15; i32 pdi16; i32 pdi17; i32 pdi18; i32 pdi19; i32 pdi20; i32 pdi21; i32 pdi22; i32 pdi23; i32 pdi24; i32 pdi25; i32 pdi26; i32 pdi27; i32 pdi28; i32 pdi29; i32 pdi30; i32 pdi31; i32 pdi32; i32 pdi33; i32 pdi34; i32 pdi35; i32 pdi36; i32 pdi37; i32 pdi38; i32 pdi39; i32 pdi40; i32 pdi41; i32 pdi42; i32 pdi43; i32 pdi44; i32 pdi45; i32 pdi46; i32 pdi47; i32 pdi48; i32 pdi49; i32 pdi50; i32 pdi51; i32 pdi52; i32 pdi53; i32 pdi54; i32 pdi55; i32 pdi56; i32 pdi57; i32 pdi58; i32 pdi59; i32 pdi60; i32 pdi61; i32 pdi62; i32 pdi63; i32 pdi64; i32 pdi65; i32 pdi66; i32 pdi67; i32 pdi68; i32 pdi69; i32 pdi70; i32 pdi71; i32 pdi72; u32 i,j; i32 pdtile0; i32 pdtile1; i32 pdtile2; i32 pdtile3; i32 pdtile4; i32 pdtile5; i32 pdtile6; i32 pdtile7; i32 pdtile8; i32 pdtile9; i32 pdtile10; i32 pdtile11; u32 tile; BVec *queue; u32 icon; u8 *coop;
 row=4;
 {BRec *first,*last,*end,*it; i32 n; i32 z; cv=(u32)o; cv+=32; first=(BRec *)(o+36); last=(BRec *)((u8 *)cv+((*(i32 *)(o+32)<<4)+4)); z=0; do{end=last;}while(0); it=first; do{n=*(volatile i32 *)cv;}while(0); coop=*(u8 **)(o+8); if(it!=end) do it++; while(it!=end); it=first; end=last; *(i32 *)cv=n-(end-it)+z;}
 for (i=0; i<func_0800C550(coop+0x410) && IDS(o)[i].id!=-1; i++, coop=*(u8 **)(o+8)) {
  item=func_0800C874(COOP(o),IDS(o)[i].id);
  rec.b=16; *(u16 *)&rec.a=row*8; rec.c=(u32)D_084D8638; rec.d=(u32)D_084D86B8;
  FixedPush((BFixed *)(o+32),&rec);
  if (func_0809AC50(item)) { rec.b=32; rec.c=(u32)D_084D7918; rec.d=(u32)D_084D7998; FixedPush((BFixed *)(o+32),&rec); }
  SlotClear(SLOTP(o,i));
  SlotDraw(SLOTP(o,i),func_0809AC2C(item),0,1);
  tile=(i+4)*24+208;
  { BVec *q0=SceneContext_GetTransferQueue(o); u8 *src=SlotBitmap(SLOTP(o,i)); queue=q0;
  Transfer(&cmd,src,MEM_VRAM+tile*32,0x300);
  PushBack2(queue,Ref(&cmd)); }
  func_0804E81C(TMAP(o)+row*64+12,tile,12,2,0,32);
  icon=0x1F0;
  queue=SceneContext_GetTransferQueue(o);
  Transfer(&cmd,D_084D84F8,MEM_VRAM+icon*32,128);
  PushBack(queue,Ref(&cmd));
  queue=SceneContext_GetTransferQueue(o);
  Transfer(&cmd,D_084D8578,(MEM_PALETTE + 0x20),32);
  PushBack(queue,Ref(&cmd));
  for (j=0; j<func_0807B498((i32)o,item); j++)
   func_0804E81C(TMAP(o)+(row+1)*64+38+j*2,icon,1,1,1,32);
  row+=2;
 }
 cv=0;  cv=100; cv=101; cv=102;
    return row;
}
