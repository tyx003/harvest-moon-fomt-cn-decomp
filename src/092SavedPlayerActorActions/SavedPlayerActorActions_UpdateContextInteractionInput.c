/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_UpdateContextInteractionInput func_0802DE90
#define PlayerActor_GetFacingInteractionBounds func_0802A92C
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
void func_08021C74(void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed,aligned(4))) { u16 id:10; i16 x:16; i16 y:16; } PosE110;
typedef struct __attribute__((packed,aligned(2))) { u16 id:10; i16 x:16; i16 y:16; } Pos2E110;
typedef struct {i16 x1,y1,x2,y2;} RectE110;
typedef struct {i16 x,y;} D2E110;
typedef struct {u8 pad[6];u8 k:3;} EggE110;
typedef struct {u8 v;} __attribute__((packed)) B1E110;
typedef struct {u32 *tiles;u8 *indices;u16 w,h;} MapE110; typedef struct {u32 w[3];} R12E110;
typedef struct {void **begin,**end;} ListE110;
#define func_080D30CC(a,b,f) ((void *(*)(void *,i32))(f))((a),(b))
#define func_080D30C8(a,f) ((i32 (*)(void *))(f))((a))
#define func_080D30D0(a,b,c,f) ((i32 (*)(void *,void *,i32))(f))((a),(b),(c))
void func_080D314C(void *,void *,i32);
void func_0801FC28(void *,void *);
RectE110 PlayerActor_GetFacingInteractionBounds(void *,u8);
i32 func_0800F170(u8 *);
void func_08025564(void *,i32);
void func_080255CC(void *,i32);
void *func_08009C44(void *);
i32 func_0809B648(void *);
u8 func_080ABAA8(void *,void *);
void func_080244B8(void *,void *,void *);
void func_08031F2C(void *,i32);
i32 func_080D0680(i32,i32);
u8 func_08026058(void *);
i32 func_0800E178(void *);
void func_08032118(void *,i32,i32);
u8 SoundManager_Unresolved_08008CD8(void *);
void SoundManager_PlaySongById(void *,i32);
void func_08025BCC(void *);
void func_08025D58(void *);
i32 func_0800FFB0(void *);
void func_08037C48(void *,void *);
void func_08025C90(void *,u32);
i32 func_0800D3B0(void *);
void *func_0800C680(void *,i32);
void func_0800C998(void *,i32);
void func_0800DC88(void *,i32);
void func_0800EFE4(void *,u32);
u8 func_08037E9C(void *);
void func_0800DF30(void *,u8);
void func_0800F020(void *,u8);
void func_08025EE4(void *,void *,i32);
i32 func_0802A574(void *);
void func_0802A56C(void *);
void func_0800F370(void *);
void func_08037E80(void *,u8);
void func_0800EFCC(void *);
u8 func_0800F04C(void *);
#define EW(p,o) (*(i32 *)((u8 *)(p)+(o)))
#define EP(p,o) (*(void **)((u8 *)(p)+(o)))
#define EH(p,o) (*(u16 *)((u8 *)(p)+(o)))
#define ES(p,o) (*(i16 *)((u8 *)(p)+(o)))
#define EB(p,o) (*((u8 *)(p)+(o)))
#define EV(p,o) EP(EP(p,0),o)
static inline void clearE110(void *root,i32 id) {
 void *p;
 p=func_080D30CC(root,id,EV(root,0x40));
 if(p)func_080D30CC(p,0x3c,EP(EP(p,0x14),0x88));
 func_080D30CC(root,id,EV(root,0x3c));
}
static inline void Set3E110(u8 *p,i32 a,i32 b,i32 c){EW(p,4)=a;EW(p,8)=b;EW(p,20)=c;}
static inline void Set3bE110(u8 *p,i32 a,i32 b,i32 c){EW(p,12)=a;EW(p,16)=b;EW(p,24)=c;}
static inline u32 *TileE110(MapE110 *m,u32 x,u32 y){
 u32 *t=m->tiles;u32 w=m->w;
 if(t&&x<=w&&y<=m->h){u8 *ix=m->indices;u32 i=w*y+x;if(ix)return t+ix[i];return t+i;}
 return 0;
}
static inline void notifyE110(void *root,i32 id) {
 ListE110 *list;
 void **it,**end;
 void *selected;
 list=(ListE110 *)func_080D30C8(root,EV(root,0x14c));
 it=list->begin;end=list->end;
 while(it!=end) {
  if(!SoundManager_Unresolved_08008CD8(*it)) {selected=*it;goto found;}
  it++;
 }
 selected=*(end-1);
found:
 SoundManager_PlaySongById(selected,id);
}
typedef struct {
  PosE110 pos; u32 itemWords[3]; MapE110 map;
  i32 message[2];u32 keys;RectE110 front,copy,r1,r2;
  i16 delta[2],deltaCopy[2];RectE110 adjusted;
  u8 rec1,rec2,rec3,pad2;i32 msg2[2];
 } FrameE110;
#define direction (obj+0x20)
#define state (obj+0x3c)
void SavedPlayerActorActions_UpdateContextInteractionInput(u8 *obj,u16 *input) {
 PosE110 pos; R12E110 itemS; MapE110 map;
 i32 message[2];u32 keys;RectE110 front,copy,r1,r2;
 D2E110 delta,deltaCopy;RectE110 adjusted;
 B1E110 rec1,rec2,rec3;i32 msg2[2];
#define item ((u8 *)&itemS)
 void *root;
 void *actor;
 i32 action;
 PosE110 *pp;
 u8 *it;
 i32 messageId;
 i32 handled;
 i32 y;
 i32 x;
 i32 kind;
 i32 index; u32 sub;
 i32 tx;
 i32 ty;
 u32 buttons;
 void *vcall;void **vt;
 buttons=0;keys=buttons;
 if(input){buttons=input[0];keys=input[2];}
 if(obj[0xc3]){obj[0x3c]=0;return;}
 if(buttons&1) {
  if(((u8 *)&keys)[0]&2) {
   void *p=EP(obj,0);
   func_080D30D0(p,({i32 *m=message;m[0]=0x3ce;m[1]=0;m;}),0,EV(p,0x140));
   obj[0x3c]=0;return;
  }
  if(((u8 *)&keys)[1]&2) {
   if(!(u8)func_0800F170((u8 *)EP(obj,0x38)+0x54))func_08025564(obj,1);
   else func_080255CC(obj,0);
   return;
  }
  if(((u8 *)&keys)[1]&1)obj[0x3c]=0;
  return;
 }
 *state=0;root=EP(obj,0);
 func_0801FC28(&pos,obj);pp=&pos;
 front=PlayerActor_GetFacingInteractionBounds(obj,*direction);copy=front;
 {RectE110 *cp=&copy;action=func_080D30D0(root,&pos,(i32)cp,EV(root,0x134));}
 messageId=0;handled=0;
 switch(action) {
 case 0x2c:
  if(func_0809B648(func_08009C44((u8 *)EP(obj,0x34)+0x14))==1){
  if((u8)func_0800F170((u8 *)EP(obj,0x38)+0x54)) {
   {u32 id=EH(obj,4);itemS=((R12E110 (*)(void *,i32))EV(root,0x34))(root,id);it=item;}
   x=ES(obj,0xa);y=ES(obj,0xe);
   {RectE110 *rp=&r1;rp->x1=x-7;rp->y1=y-9;rp->x2=x+7;rp->y2=y+5;}r2=r1;
   if((u8)(func_080ABAA8(it,&r2)^1)==0) {
    func_080244B8(&delta,it,&r2);deltaCopy=delta;
    {i16 *dp=(i16 *)&deltaCopy;x+=dp[0];y+=dp[1];}
    {RectE110 *rp=&adjusted;rp->x1=x-7;rp->y1=y-9;rp->x2=x+7;rp->y2=y+5;}
    if((u8)(func_080ABAA8(it,&adjusted)^1)==0)break;
   }
   {i32 px=x<<16;i32 py=y<<16;
   actor=func_080D30CC(root,0x2c,EV(root,0x40));
   func_08021C74(actor);
   EW(actor,8)=px;EW(actor,12)=py;EW(actor,24)=0;EW(actor,28)=0;
   switch(*direction){
    case 1:if(EB(actor,0x20)!=3)func_08031F2C(actor,3);break;
    case 0:if(EB(actor,0x20)!=2)func_08031F2C(actor,2);break;
    case 2:if(EB(actor,0x20)!=1)func_08031F2C(actor,1);break;
    case 3:if(EB(actor,0x20)!=0)func_08031F2C(actor,0);break;
   }
   {i32 o=EW(obj,8);EW(obj,0xb8)=(px-o)/24;}
   {i32 o=EW(obj,12);EW(obj,0xbc)=(py-o)/24;}}
   EW(obj,24)=EW(obj,0xb8);EW(obj,28)=EW(obj,0xbc);
   handled=1;*state=0x22;
  } else {
   rec1.v=func_08026058(obj);
   if(!func_0800E178(&rec1))break;
   {void *p=EP(obj,0);func_080D30CC(p,(i32)&rec1,EV(p,0x15c));
   *state=14;handled=1;
   actor=func_080D30CC(p,0x2c,EV(p,0x40));
   if(actor){func_080D30CC(actor,0x3c,EP(EP(actor,0x14),0x88));func_08032118(actor,5,0);}
   notifyE110(p,0x6e);}
  }
  } else messageId=9;
  break;
 case 0x2b:
  if(!(u8)func_0800F170((u8 *)EP(obj,0x38)+0x54))break;
  {void *p=EP(obj,0);clearE110(p,action);}func_08025BCC(obj);return;
 case 0x4a:
  if((u8)func_0800F170((u8 *)EP(obj,0x38)+0x54)){
   {void *p=EP(obj,0);func_080D30CC(p,action,EV(p,0x3c));}func_08025D58(obj);return;
  }
  rec2.v=func_08026058(obj);if(!func_0800E178(&rec2))break;
  {void *a;{void *p=EP(obj,0);a=func_080D30CC(p,0x4a,EV(p,0x40));}
  {i32 r=func_0800FFB0(EP(a,24));u32 f;f=0;if(r==30)f=1;
  if(!f){func_08037C48(a,&rec2);*state=14;handled=1;
  notifyE110(EP(obj,0),0x6e);} else messageId=0x3cd;}}break;
 case 0x2e:case 0x2f:case 0x30:case 0x31:case 0x32:case 0x33:case 0x34:case 0x35:
  if(!(u8)func_0800F170((u8 *)EP(obj,0x38)+0x54))break;
  {void *p=EP(obj,0);clearE110(p,action);}sub=action-0x2e;sub<<=24;sub>>=24;func_08025C90(obj,sub);return;
 case 0x36:case 0x37:case 0x38:case 0x39:case 0x3a:case 0x3b:case 0x3c:case 0x3d:
 case 0x3e:case 0x3f:case 0x40:case 0x41:case 0x42:case 0x43:case 0x44:case 0x45:
  sub=action-0x36;obj[0xb1]=sub;
  {i32 r=func_0800D3B0((u8 *)EP(obj,0x34)+0x5f0);messageId=13;if(r)messageId=8;}
  break;
 case 0x4c:case 0x4d:case 0x4e:case 0x4f:case 0x50:case 0x51:case 0x52:case 0x53:
  if(!(u8)func_0800F170((u8 *)EP(obj,0x38)+0x54))break;
  index=action-0x4c;{void *p=func_0800C680((u8 *)EP(obj,0x34)+0x410,index);if(!p)break;
  {u32 t=((EggE110 *)p)->k;kind=15;
  switch(t){case 0:kind=15;break;case 1:kind=16;break;case 2:kind=17;break;case 3:kind=18;break;case 4:kind=19;break;case 5:kind=20;break;}}}
  {void *p=EP(obj,0);func_080D30CC(p,action,EV(p,0x3c));}
  func_0800C998((u8 *)EP(obj,0x34)+0x410,index);
  {u8 *ip=item;u8 *fp=item+4;func_0800DC88(fp,kind);
  {u32 a,y,z;a=fp[0];y=item[5]<<8;y|=a;z=item[6]<<16;z|=y;func_0800EFE4(ip,z);}
  func_08025EE4(obj,ip,0);}return;
 case 0x4b:
  if(!(u8)func_0800F170((u8 *)EP(obj,0x38)+0x54))break;
  {void *p=EP(obj,0);if(func_08037E9C(func_080D30CC(p,0x4b,EV(p,0x40))))break;}
  {void *p=EP(obj,0);func_080D30CC(p,action,EV(p,0x3c));}
  {u8 *ip=item;func_0800DF30(&rec3,0x35);func_0800F020(ip,rec3.v);func_08025EE4(obj,ip,0);}return;
 case 0x64:break;
 default:
  {void *q=func_080D30CC(EP(obj,0),action,EV(EP(obj,0),0x12c));
  if(q)messageId=(u16)func_080D30C8(q,EP(EP(q,0x14),0x34));}
  break;
 }
 if(handled)return;
 if(!messageId){void *p;MapE110 *mp;
  func_080D314C(item,pp,6);
  {u8 d=*direction;switch(d){case 1:((PosE110 *)item)->y-=16;break;case 0:((PosE110 *)item)->y+=16;break;case 2:((PosE110 *)item)->x-=16;break;case 3:((PosE110 *)item)->x+=16;break;}}
  {u32 id=EH(obj,4);p=EP(obj,0);map=((MapE110 (*)(void *,i32))EV(p,0x34))(p,id);mp=&map;}
  tx=((PosE110 *)item)->x>>3;ty=((PosE110 *)item)->y>>3;
  {u32 *tp=TileE110(mp,tx,ty);
  if(tp)messageId=*tp>>17;}
 }
 if(messageId){
  {void *p=EP(obj,0);
  func_080D30D0(p,({i32 *m=msg2;i32 z=0;m[0]=messageId;m[1]=z;m;}),0,EV(p,0x140));}*state=0;return;
 }
 if(!(u8)func_0800F170((u8 *)EP(obj,0x38)+0x54)){
  switch(func_0802A574(obj)){
  case 0:
   *state=11;
   {u8 *p=obj+0x88;Set3E110(p,0,0,0x150000);
   switch(*direction){
    case 2:Set3bE110(p,-0x1aaaa,0,0);break;
    case 3:Set3bE110(p,0x1aaaa,0,0);break;
    case 1:Set3bE110(p,0,-0x1aaaa,0);break;
    case 0:Set3bE110(p,0,0x1aaaa,0);break;
   }}
   notifyE110(EP(obj,0),0x6c);break;
  case 1:
   *state=13;
   {switch(*direction){
    case 2:Set3E110(obj+0x88,-0xa0000,0,0xc0000);break;
    case 3:Set3E110(obj+0x88,0xa0000,0,0xc0000);break;
    case 1:Set3E110(obj+0x88,0,-0xa0000,0xc0000);break;
    case 0:Set3E110(obj+0x88,0,0xa0000,0xc0000);break;
   }}
   notifyE110(EP(obj,0),0x6c);break;
  case 2:break;case 3:
   *state=12;func_0802A56C(obj);func_0800F370((u8 *)EP(obj,0x38)+0x54);
   {void *p=(u8 *)EP(obj,0x34)+0x1ccc;func_0801FC28(item,obj);func_080D314C(p,item,6);
   func_080D30CC(EP(obj,0),0x4b,EV(EP(obj,0),0x38));}
   {void *a=func_080D30CC(EP(obj,0),0x4b,EV(EP(obj,0),0x40));if(!a)return;
   func_08037E80(a,*direction);}notifyE110(EP(obj,0),0x6c);break;
  }
 }else{
  {i32 x,y;x=ES(obj,10);y=ES(obj,14);
  switch(*direction){case 1:y-=16;break;case 0:y+=16;break;case 2:x-=16;break;case 3:x+=16;break;}
  func_0800EFCC(item);{void *p=EP(obj,0);
  func_080D30D0(p,({u32 id=EH(obj,4);Pos2E110 *q=(Pos2E110 *)(item+4);q->id=id;q->x=x;q->y=y;q;}),(i32)item,EV(p,0xe0));}}
  if(!func_0800F04C(item))func_08025EE4(obj,item,0);
 }
}
