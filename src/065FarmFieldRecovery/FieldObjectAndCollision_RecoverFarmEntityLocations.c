#include "prelude.h"

#define FieldObjectAndCollision_RecoverFarmEntityLocations func_0801DE18
#define FieldSceneUtilities_RebuildFarmPlotsAfterObjectInteraction func_0801E6A0

typedef struct { i32 value, zero; u16 x,y; } SlotTile;
typedef struct { u32 id:10; i32 x:16; i32 y:16; } __attribute__((packed,aligned(2))) SlotRecord;
typedef struct { u8 bytes[6]; u8 flag; } SlotSerialized;
typedef struct { i16 x,y; } SlotPoint;
typedef struct {i16 x,y,r,b;u8 e[0];} SlotRect;
typedef struct { u32 f0 : 10; u32 f1 : 6; u32 f2 : 10; u32 f3 : 6; u32 f4 : 10; u32 f5 : 6; } AnimDesc0809;
void FieldSceneUtilities_RebuildFarmPlotsAfterObjectInteraction(void*);
void *sub_080D3960(void*,i32,void*);
void sub_080D3964(void*,void*,i32,void*);
void memcpy_(void*,void*,i32) asm("memcpy");
void *GetMapHeader(i32);
u8 sub_080AC0A0(void*,void*);
void func_080A5114(void*,void*,i32,i32,i32);
SlotPoint D_0800C6D0(void*,u32);
SlotPoint GetContainerSlotPosition(void*,u32);
void sub_0800C9CC(void*,i32);
void sub_0800ED40(void*);
void func_0800E904(void*,void*);
void D_0801FC0C(void*,i32,i32,i32);
void sub_08032130(void*,void*);
#define PTR(p,o) (*(u8**)((u8*)(p)+(o)))
#define WORD(p,o) (*(i32*)((u8*)(p)+(o)))
#define HALF(p,o) (*(u16*)((u8*)(p)+(o)))
static inline void InitTile(SlotTile *out,u8 *object) {
 u16 x,y; u8 *base,*meta; u32 zero,value; SlotTile *p;
 meta=GetMapHeader(WORD(PTR(object,4),4));
 x=HALF(meta,0x20); y=HALF(meta,0x22);
 base=PTR(object,4);
 GetMapHeader(WORD(base,4));
 zero=0; value=WORD(base,0x2c); p=out;
 p->value=value; p->zero=zero; p->x=x; p->y=y;
}
static inline void SetTile(SlotTile *p,i32 value,u16 x,u16 y) { p->value=value; p->zero=0; p->x=x; p->y=y; }
static inline void Ser(SlotSerialized *out,AnimDesc0809 *rec,u8 flag) { memcpy_(out,rec,6); out->flag=flag; }
static inline void MakeRecord(AnimDesc0809 *rec,u32 id,i16 x,i16 y) {
 u32 v;
 v=id; rec->f0=v; v=(u16)x; v&=63; rec->f1=v; v=(u16)x>>6; rec->f2=v; v=(u16)y; v&=63; rec->f3=v; v=(u16)y>>6; rec->f4=v;
}
static inline void Desc0(AnimDesc0809 *d,u32 kind,u32 z){ d->f0=kind; d->f1=z; d->f2=z; d->f3=z; d->f4=z; }
static inline void MakeRecordD(AnimDesc0809 *rec,u32 id,i16 x,i16 y) {
 rec->f0=id; {u32 v=(u16)x; v&=63; rec->f1=v;} {u32 v=(u16)x>>6; rec->f2=v;} {u32 v=(u16)y; v&=63; rec->f3=v;} {u32 v=(u16)y>>6; rec->f4=v;}
}
static inline void MakeRecordP(AnimDesc0809 *rec,u32 id,SlotPoint *pt) { MakeRecord(rec,id,pt->x,pt->y); }
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline void Ser0(SlotSerialized *out,AnimDesc0809 *rec) { u8 f; f=HZ(rec); memcpy_(out,rec,6); out->flag=f; }
void FieldObjectAndCollision_RecoverFarmEntityLocations(u8 *object) {
 union { SlotTile tile; AnimDesc0809 desc; SlotSerialized serial; u32 words[3]; u8 pad[20]; struct { u8 o[8]; AnimDesc0809 rec; } s; struct { u8 o[12]; AnimDesc0809 rec; } s0; } tmp;
 SlotRect pos1,pos2,pos3;
 i32 changed;
 i32 i;
 i32 index;
 u8 *entry;
 i32 apply;
 u8 *owner;
 u32 kind;
 FieldSceneUtilities_RebuildFarmPlotsAfterObjectInteraction(object);
 changed=0;
 for(i=0;i<100;i++) {
  index=i;
  entry=((u8 *(*)(void*,i32))PTR(PTR(object,0),0x40))(object,i);
  if(!entry) continue;
  apply=0;
  switch(i) {
  case 75:
   if((u32)(WORD(PTR(object,0x1038),8)-3)<=1) goto update;
  case 43: case 44:
  case 46: case 47: case 48: case 49: case 50: case 51: case 52: case 53:
  case 54: case 55: case 56: case 57: case 58: case 59: case 60: case 61:
  case 62: case 63: case 64: case 65: case 66: case 67: case 68: case 69:
  case 74: case 76: case 77: case 78: case 79: case 80: case 81: case 82: case 83:
   kind=HALF(entry,4);
   if(kind==0x234) goto update;
   owner=PTR(object,4);
   if(kind==WORD(owner,0)) {
    InitTile(&tmp.tile,object);
    {u8 *vt=PTR(entry,0x14); pos1=((SlotRect (*)(void*))PTR(vt,0xc))(entry);}
    if(!sub_080AC0A0(&tmp.tile,&pos1)) break; goto update;
   } else if(kind==2) {
    {SlotTile *tp=&tmp.tile; SetTile(tp,WORD(object,0x1050),128,88);}

    {u8 *vt=PTR(entry,0x14); pos2=((SlotRect (*)(void*))PTR(vt,0xc))(entry);}
    if(!sub_080AC0A0(&tmp.tile,&pos2)) break; goto update;
   } else {
    Desc0(&tmp.desc,kind,0);
    func_080A5114(owner,&tmp.desc,3,0,30);
    changed=1;
    InitTile(&tmp.tile,object);
    {u8 *vt=PTR(entry,0x14); pos3=((SlotRect (*)(void*))PTR(vt,0xc))(entry);}
    if(sub_080AC0A0(&tmp.tile,&pos3)) apply=1;
   }
   break;
  }
  if(!apply) continue;
update:
 switch(index) {
  case 43: goto Slot0;
  case 44: goto Slot1;
  case 46: case 47: case 48: case 49: case 50: case 51: case 52: case 53: goto Slot2;
  case 76: case 77: case 78: case 79: case 80: case 81: case 82: case 83: goto Slot3;
  case 54: case 55: case 56: case 57: case 58: case 59: case 60: case 61:
  case 62: case 63: case 64: case 65: case 66: case 67: case 68: case 69: goto Slot4;
  case 74: goto Slot5;
  case 75: goto Slot6;
default: goto NextSlot;
 }
Slot0:

   if(entry) {
    MakeRecord(&tmp.s0.rec,2,382,82); Ser0(&tmp.serial,&tmp.s0.rec);
    sub_08032130(entry,&tmp.serial);
   } goto NextSlot;
Slot1:

   if(entry) { MakeRecord(&tmp.s.rec,2,752,132); Ser0(&tmp.serial,&tmp.s.rec);
   sub_08032130(entry,&tmp.serial); }
   goto NextSlot;
Slot2:

   if(entry) {
    if(HALF(entry,4)==17 || HALF(entry,4)==0x234) {
     SlotPoint p,q; i32 n=index-46;
     p=D_0800C6D0(PTR(object,0x1038)+0x410,n);
     q=p;
     { SlotPoint *qp=&q; MakeRecordD(&tmp.s.rec,17,qp->x,qp->y); } Ser(&tmp.serial,&tmp.s.rec,1);
    } else { MakeRecord(&tmp.s.rec,2,143,524); Ser0(&tmp.serial,&tmp.s.rec); }
    sub_08032130(entry,&tmp.serial);
   } goto NextSlot;
Slot3:

   if(entry) {
    ((void (*)(void*,i32))PTR(PTR(object,0),0x3c))(object,index);
    sub_0800C9CC(PTR(object,0x1038)+0x410,index-76);
   } goto NextSlot;
Slot4:

   if(entry) {
    if(HALF(entry,4)==37 || HALF(entry,4)==0x234) {
     SlotPoint p,q;
     i32 n;
     n=index-54;
     p=GetContainerSlotPosition(PTR(object,0x1038)+0x5f0,n);
     q=p;
     { SlotPoint *qp=&q; MakeRecordD(&tmp.s.rec,37,qp->x
,qp->y); } n=(u32)n>>2; n&=1; Ser(&tmp.serial,&tmp.s.rec,n);
    } else { MakeRecord(&tmp.s.rec,2,504,132); Ser0(&tmp.serial,&tmp.s.rec); }
    sub_08032130(entry,&tmp.serial);
   } goto NextSlot;
Slot5:
 D_0801FC0C(entry,2,224,168); goto NextSlot;
Slot6:

   ((void (*)(void*,i32))PTR(PTR(object,0),0x3c))(object,index);
   sub_0800ED40(PTR(object,0x1038)+0x1bd8);
   goto NextSlot;
NextSlot:;

 }
 if(changed) {
  u8 *callback;
  callback=PTR(object,0)+0xb4;
  func_0800E904(&tmp,PTR(object,0x1038)+0x1bd8);
  ((void (*)(void*,void*,i32))PTR(callback,0))(object,&tmp,0);
 }
}
