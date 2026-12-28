#define HarvestSpriteActor_ComputeTaskMoveSpeed func_080336A8
#define HarvestSpriteActor_Update func_08033928
#define HarvestSpriteActor_ApplyMotionMode func_08033F14
#define HarvestSpriteActor_LookupModeAnimation func_08033FDC
#define HarvestSpriteActor_TryAssignTaskTarget func_08033FF4
#define HarvestSpriteActor_RetryTaskOrIdle func_0803406C
#define HarvestSpriteActor_TryExecuteTaskTarget func_08034100
#define HarvestSpriteActor_TryLeaveWorkByTime func_080346D4
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
typedef struct { i16 x,y; } Pt33;
typedef struct { i32 v[2]; } V2;
typedef struct { i32 a[3]; } Triple33;
typedef struct { u32 a;u32 b;u16 c;u16 kind:5;u16 index:6;u16 rest:5; } Info33;
typedef struct { u32 lo:16, mid:8, hi:8; } W33;
extern u8 D_080F1488[];
void *func_080D30C8(void*,void*);
void func_080D30D0(void*,void*,i32,void*);
void func_080D30CC(void*,void*,void*);
void func_0801FC0C(void*,i32,i32,i32);
void HarvestSpriteActor_ApplyMotionMode(void*,i32,i32,i32);
i32 func_0809E094(void*);i32 func_0809E09C(void*);i32 func_0809E0A4(void*,i32);
void func_0809E194(void*);void func_0809E208(void*,void*);
void func_0809E200(void*,void*);void func_0809E228(void*,void*);
void func_0809E23C(void*,i32);
u8 HarvestSpriteActor_TryLeaveWorkByTime(void*);u8 HarvestSpriteActor_TryAssignTaskTarget(void*);u8 HarvestSpriteActor_TryExecuteTaskTarget(void*);
void HarvestSpriteActor_RetryTaskOrIdle(void*);i32 HarvestSpriteActor_LookupModeAnimation(void*,i32);
void func_08031F44(void*,i32);void sub_08032130(void*,void*);
i32 func_080AB1C0(i32);i32 func_080AB264(void*,i32);
void func_080AB474(void*);
i32 func_080AB678(i32,i32,i32,i32,void*,i32);
i32 func_08033518(void*,void*,void*);
Pt33 func_080335C4(void*,void*,void*);
u8 func_08033318(void*,void*,void*);
i32 HarvestSpriteActor_ComputeTaskMoveSpeed(i32);
i32 func_080D0680(i32,i32);
Pt33 func_08009AE4(void);Pt33 func_08009AF0(void);Pt33 func_0800CE38(void);Pt33 func_0800C534(void);
static inline void GetPos(void **vt0, void *out, void *obj) { void **vt=vt0; func_080D30CC(out,obj,vt[3]); }
static inline void InitBox(i32 *box, Triple33 *p, V2 *q, i32 limit, i32 zero) { box[0]=33; box[1]=-33; box[2]=-33; box[3]=33; *(Triple33 *)&box[5]=*p; *(V2 *)&box[8]=*q; box[10]=limit; box[11]=zero; box[12]=zero; }
static inline void GetTr(void **vt0, void *out, void *obj, i32 m) { void **vt=vt0; func_080D30D0(out,obj,m,vt[13]); }
static inline Pt33 *PtInit(Pt33 *q,i32 a,i32 b){q->x=a;q->y=b;return q;}
static inline Triple33 GetTr3(void *root,i32 m){void **vt=*(void***)root; return ((Triple33(*)(void*,i32))vt[13])(root,m);}
struct TrH { Triple33 t; static void *operator new(unsigned long, void *p){return p;} TrH(void *root,i32 m):t(GetTr3(root,m)){} };
static inline const u32 &mn(const u32 &a,const u32 &b){return b<a?b:a;}
static inline Pt33 *idp(Pt33 *q){return q;}
static inline u8 *SelA(u8 *b,u32 i){return b+i*8;}
static inline u8 *SelB(u32 i,u8 *b){return b+i*8;}
static inline i32 ab(i32 v){if(v<0)v=-v;return v;}

#define W33(p,o) (*(i32*)((u8*)(p)+(o)))
#define H33(p,o) (*(u16*)((u8*)(p)+(o)))
#define S33(p,o) (*(i16*)((u8*)(p)+(o)))
#define P33(p,o) (*(u8**)((u8*)(p)+(o)))
void HarvestSpriteActor_Update(u8 *p,u8 *input)
{
 Triple33 triple;
 i32 box[13];
 i32 tmp48;
 Pt33 point2;
 V2 tmp;
 Pt33 point3,tmp5c,tmp60,tmp64,tmp68,tmp6c;
 W33 v70;
 Pt33 target3,tmp78,tmp7c,tmp80,tmp84;
 u32 limit88;
 i32 a90;
 V2 pos;
 u8 *state=P33(p,52);
 u8 *root=P33(p,0);
 switch(W33(state,28)){
 default:
 case 0:
 if(input[4] && func_0809E094(state)!=3 && func_0809E09C(state)){
 Info33 *info=(Info33*)func_080D30C8(root,*(void**)(P33(root,0)+324));
 if(info->kind==6 && info->index==p[48]+1){
 if((u32)(info->a-3)>1){
 func_0801FC0C(p,2,360,-8);
 func_0809E208(state,&tmp48);
 HarvestSpriteActor_ApplyMotionMode(p,1,0,32768);
 }else func_0809E194(state);
 }}
 break;
 case 1:
 if(H33(p,4)!=2){func_0801FC0C(p,2,360,-8);HarvestSpriteActor_ApplyMotionMode(p,1,0,32768);}
 if(S33(p,14)>119)HarvestSpriteActor_RetryTaskOrIdle(p);
 break;
 case 2:{
 u8 *timer=state+32;
 if(!H33(state,32)){
 u8 *entry;u8 *table; i32 index; i32 map;i32 zero;i32 scale;i32 dir;Pt33 *point;
 if(HarvestSpriteActor_TryLeaveWorkByTime(p))break;
 if(!timer[3] || !--timer[3]){if(HarvestSpriteActor_TryAssignTaskTarget(p))break;}
 table=D_080F1488;
 index=func_080AB264(table,5);
 entry=table+index*4;
 zero=0;
 timer[2]=index;
 scale=60;
 {u32 roll=func_080AB1C0(entry[2]*scale); H33(timer,0)=entry[1]*scale+roll;}

 map=H33(p,4);
 point=PtInit(&point2,zero,zero);
 switch(map){
 case 2:point->x=func_080AB1C0(72)+128;point->y=func_080AB1C0(72)+296;break;
 case 37:point->x=func_080AB1C0(104)+72;point->y=func_080AB1C0(48)+96;break;
 case 17:point->x=func_080AB1C0(64)+144;point->y=func_080AB1C0(48)+112;break;
 }
 dir=p[32];
 new (&triple) TrH(root,map);
 GetPos(*(void***)(p+20),&tmp,p);
 pos=tmp;
 InitBox(box,&triple,&pos,32,0);
 {i32 r=func_080AB678(S33(p,10),S33(p,14),point2.x,point2.y,box,dir);
 HarvestSpriteActor_ApplyMotionMode(p,timer[2],r,32768);}

 }else H33(state,32)--;
 break;}
 case 3:{
 u8 *timer=state+32;u8 *selected=SelA(P33(p,56),p[48]);
 i32 next=func_08033518(selected,P33(p,60),root);
 i32 map=H33(p,4);i32 x=S33(p,10),y=S33(p,14);
 {Pt33 *pp=&point3; pp->x=x;pp->y=y;}
 if(next==map){tmp5c=func_080335C4(selected,P33(p,60),root);point3=tmp5c;}
 else switch(map){
 case 2:
 switch(next){
 case 37:tmp60=func_08009AE4();point3=tmp60;break;
 case 17:tmp64=func_08009AF0();point3=tmp64;break;
 default:next=564;
 }
 break;
 case 37:tmp68=func_0800CE38();point3=tmp68;break;
 case 17:tmp6c=func_0800C534();point3=tmp6c;break;
 default:next=564;
 }
 if(next!=564 && ab(point3.x-x)<=7 && ab(point3.y-y)<=7){
 u32 zero=HarvestSpriteActor_TryLeaveWorkByTime(p);
 if(zero)break;
 if(next==map){
 if(HarvestSpriteActor_TryExecuteTaskTarget(p)){
 v70.lo=60;func_0809E228(state,&v70);HarvestSpriteActor_ApplyMotionMode(p,4,p[32],0);
 }else HarvestSpriteActor_RetryTaskOrIdle(p);
 }else{
 i32 dest=2;
 Pt33 *target=PtInit(&target3,zero,zero);
 switch(map){
 case 2:
 switch(next){
 case 37:dest=37;tmp78=func_0800CE38();*target=tmp78;break;
 case 17:dest=17;tmp7c=func_0800C534();*target=tmp7c;break;
 }
 break;
 case 37:tmp80=func_08009AE4();*target=tmp80;break;
 case 17:tmp84=func_08009AF0();*target=tmp84;break;
 }
 func_0801FC0C(p,dest,target3.x,target3.y);
 HarvestSpriteActor_ApplyMotionMode(p,0,p[32],0);H33(timer,0)=0;
 }
 }else if(!H33(timer,0)){
 i32 speed,dx,dy;u32 *shorter;i32 dir;
 if(HarvestSpriteActor_TryLeaveWorkByTime(p))break;
 if(!func_08033318(SelA(P33(p,56),p[48]),P33(p,60),root)){HarvestSpriteActor_RetryTaskOrIdle(p);break;}
 speed=HarvestSpriteActor_ComputeTaskMoveSpeed(func_0809E0A4(state,func_0809E094(state)));
 Pt33 *q; {dx=point3.x; q=idp(&point3); dy=q->y; dy-=y; dx-=x;}if(dx<0)dx=-dx;if(dy<0)dy=-dy;
 u32 frames8c=func_080D0680(((dx+dy)/2)<<16,speed);H33(timer,0)=func_080AB1C0(mn(180,frames8c));



 dir=p[32];func_080AB474(&triple);
 {i32 r=func_080AB678(x,y,point3.x,q->y,&triple,dir);HarvestSpriteActor_ApplyMotionMode(p,1,r,speed);}
 }else H33(timer,0)--;
 break;}
 case 4:
 if(!H33(state,32)){if(!HarvestSpriteActor_TryLeaveWorkByTime(p))HarvestSpriteActor_RetryTaskOrIdle(p);}
 else H33(state,32)--;
 break;
 case 5:
 if(S33(p,10)==360){
 if(W33(p,28)>=0)HarvestSpriteActor_ApplyMotionMode(p,1,1,32768);
 else if(S33(p,14)<=-8){
 func_0809E194(state);func_0809E200(state,&a90);func_0809E23C(&triple,p[48]);sub_08032130(p,&triple);HarvestSpriteActor_ApplyMotionMode(p,0,p[32],0);
 }
 }else{
 i32 motion=W33(p,24);u8 left=S33(p,10)<=359;
 if(left ? motion<=0 : motion>=0)HarvestSpriteActor_ApplyMotionMode(p,1,left?3:2,32768);
 }
 break;
 }
 if(p[66]){
 i32 anim=HarvestSpriteActor_LookupModeAnimation(p,p[64]);
 if(H33(p,34)!=anim)func_08031F44(p,anim);
 p[66]=0;
 }
 if(W33(p,28))W33(p,12)+=W33(p,28);
 if(W33(p,24))W33(p,8)+=W33(p,24);
 if(H33(p,36))H33(p,36)--;else H33(p,36)=H33(p,38);
 {u8 *sprite=P33(p,16);if(sprite)func_080D30C8(sprite,*(void**)(P33(sprite,4)+12));}
}
}
