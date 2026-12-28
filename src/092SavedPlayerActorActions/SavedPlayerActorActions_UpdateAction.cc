/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_UpdateAction func_0802EE80
#define SavedPlayerActorActions_UpdateIdleInput func_0802E994
#define SavedPlayerActorActions_UpdateContextInteractionInput func_0802DE90
#define SavedPlayerActorActions_UpdateToolActionInput func_0802DC28
#define SavedPlayerActorActions_HandleInventoryShortcutInput func_0802D984
#define SavedPlayerActorActions_HandleHeldItemShortcutInput func_0802D740
#define SavedPlayerActorActions_HandleToolSlotShortcutInput func_0802D67C
#define SavedPlayerActorActions_HandleState6ExitInput func_0802D5D8
#define SavedPlayerActorActions_UpdateMountedInput func_0802D330
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
extern "C" void *func_080D314C(void *, const void *, unsigned long);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define UDIV_(a,b) ((u32)(a)/(u32)(b))
typedef unsigned char u8;typedef signed char i8;typedef unsigned short u16;typedef short i16;typedef unsigned int u32;typedef int i32;
// State9 local APIs. Packed layouts follow item.hh and matched source ABI.
struct __attribute__((packed)) S9Tool {u8 id;};
struct __attribute__((packed)) S9ToolStack {S9Tool tool;u8 amount;};
struct __attribute__((packed)) Food {Food(u32);u8 id;i8 stamina,fatigue;};
typedef Food S9Food;
struct __attribute__((packed)) S9Article {u8 id;};
struct __attribute__((aligned(4))) S9Item {u8 flags,id,x,y;};
struct S9Message {i32 id,argument;S9Message(i32 i,i32 a):id(i),argument(a){}};
struct __attribute__((packed,aligned(2))) S9Position {
 u16 map:10;i16 x:16;i16 y:16;
 S9Position(){}
 i32 GetY()const{return y;}void SetY(i32 v){y=v;}
 S9Position(u32 m,u32 a,u32 b):map(m),x(a),y(b){}
};
struct S9Map {u32*tiles;const u8*indices;u16 width,height;};
struct S9Vec2 {i32 x,y;};
struct S9Offset{i32 x,y;S9Offset(){}void Rotate(u8 f){i32 t;switch(f){case 0:t=x;x=y;y=t;break;case 1:t=x;x=-y;y=-t;break;case 2:x=-x;break;}}};
struct S9Effect {u32 value;i32 kind;};
struct S9Event {void*vt;u16 counter;S9Item item;u8 a,b;i32 duration;u8 flag;};
// S9Event has natural offsets0/4/8/C/D/10/14 and size24.
namespace S9API {extern "C" {
 void func_0802A9C0(void*,i32,i32);
 S9Tool func_0800DBF0(const S9ToolStack*);
 S9Tool func_0800E530(const void*,S9Tool);
 i32 func_0800DB10(const S9Tool*);void func_0800DB0C(S9Tool*,u32);
 void func_0800DBC0(S9ToolStack*,S9Tool,u32);
 void*func_080D314C(void*,const void*,u32);
 u8 func_0809BEEC(void*,u32);void func_0800DC6C(S9ToolStack*,u32);
 void*func_0800EB0C(void*,i32);void func_0800EF68(void*,i32);
 void func_080258F8(void*,u32);
 u8 SoundManager_Unresolved_08008CD8(void*);void SoundManager_PlaySongById(void*,i32);
 S9Effect func_080A38C8(const S9Position*,const void*);
 void func_0800EFCC(S9Item*);
 i32 func_080D099C();
 void func_0802A254(void*,i32,i32);void func_0802A56C(void*);
 i32 func_08024374(i32);
 i32 func_0800D0B0(void*);void func_0800D844(void*,i32,i32);
 void func_0800DC88(S9Food*,u32);void func_0800DF30(S9Article*,u32);
 void func_0800EFE4(S9Item*,S9Food);
 void func_0800F020(S9Item*,S9Article);
 u8 func_0800F170(const void*);
 S9Position func_0801FC28(const void*);
 extern i32 D_080F09D0[];extern u8 D_080F09D8[],D_080F0A90[],D_080F06E0[];
}}
// Native AEntity fields/virtual order: entity.hh; one-pointer ownership: smart_ptr.hh.
struct __attribute__((packed)) Article{Article(u32);u8 id;};
struct RucksackItem{enum Kind{FoodKind,ArticleKind};struct __attribute__((packed)) Inner{u8 id;i8 stamina,fatigue;};RucksackItem();RucksackItem(Food);RucksackItem(Article);Kind kind:1;bool wrapped:1;Inner inner;};
struct ClassEntityBox;
struct ClassEntityThing;
struct ClassEntityOwnedThing { ClassEntityThing *inner; };
struct ClassEntity {
 virtual ~ClassEntity();
 virtual ClassEntityBox GetBox() const;
 virtual void vfunc_10();
 virtual void vfunc_14();
 virtual void vfunc_18();
 virtual void vfunc_1C(u32);
 virtual void vfunc_20();
 virtual void vfunc_24();
 virtual bool vfunc_28() const;
 virtual void vfunc_2C(u32);
 virtual ClassEntityThing *vfunc_30()=0;
 virtual void vfunc_34();virtual void vfunc_38();virtual void vfunc_3C();virtual void vfunc_40();virtual void vfunc_44();
 virtual void vfunc_48();virtual void vfunc_4C();virtual void vfunc_50();virtual void vfunc_54();virtual void vfunc_58();
 virtual void vfunc_5C(const RucksackItem&,i32);
 void *game_object;
 u16 location_map;
 bool enabled;
 i32 x_q16,y_q16;
 ClassEntityOwnedThing owned;
};
typedef char ClassEntitySizeProof[sizeof(ClassEntity)==24?1:-1];
typedef char ClassEntityMapProof[((u32)&((ClassEntity*)0)->location_map)==4?1:-1];
typedef char ClassEntityOwnerProof[((u32)&((ClassEntity*)0)->owned)==16?1:-1];
#define S9F(p,t,o) (*(t*)((u8*)(p)+(o)))
static inline u16 AnimationTimer(const u8*self){return S9F(self,u16,0x24);}
static inline bool AnimationFinished(const u8*self){bool finished=false;if(S9F(self,u16,0x24)==0)finished=true;return finished;}
static inline void*S9Game(u8*self){return S9F(self,void*,0);}
static inline bool S9IsActorId(u32 id){return id-0x2b<=0x1a;}
static inline void*S9Actor(u8*self){
 u32 id=self[0xb2];
 if(S9IsActorId(id))return ((void*(*)(void*,u32))(*(void***)S9Game(self))[0x40/4])(S9Game(self),id);
 return 0;
}
static inline u8 S9ActorTest(void*a,u32 offset){return ((u8(*)(void*))S9F(S9F(a,void*,0x14),void*,offset))(a);}
static inline void S9ActorCall(void*a,u32 offset){((void(*)(void*))S9F(S9F(a,void*,0x14),void*,offset))(a);}
static inline void S9Say(void*game,S9Message&message,i32 mode){((void(*)(void*,S9Message*,i32))(*(void***)game)[0x140/4])(game,&message,mode);}
static inline S9Tool S9CurrentTool(u8*self){void*f=S9F(self,void*,0x38);return S9API::func_0800E530(f,S9API::func_0800DBF0((S9ToolStack*)((u8*)f+0x5c)));}
static inline S9Vec2 S9Front(u8*self,i32 distance){S9Vec2 p;p.x=S9F(self,i16,0xa);p.y=S9F(self,i16,0xe);switch(self[0x20]){case 0:p.y+=distance;break;case 1:p.y-=distance;break;case 2:p.x-=distance;break;case 3:p.x+=distance;break;}return p;}
static inline void S9Charge(u8*self,i32 category){if(!S9F(S9F(self,void*,0x34),u8,0x34c4)){void*p=S9API::func_0800EB0C(S9F(self,void*,0x38),category);S9API::func_0800EF68(p,self[0x78]?100:50);}}
static inline void S9InitEventB(S9Event&event){u8 z[1];event.vt=S9API::D_080F06E0;z[0]=0;event.counter=0;S9API::func_0800EFCC(&event.item);event.a=z[0];event.b=z[0];event.duration=0x3b;event.flag=z[0];}
struct S9Bits{u32 a:8,b:8,c:8,d:8;};
static inline void S9InitEvent(
S9Event&event){event.vt=S9API::D_080F06E0;S9F(&event,u16,4)=0;
S9API::func_0800EFCC(&event.item);event.a=0;event.b=0;event.duration=0x3b;event.flag=0;}


// States13/11/10. Requires state9.types.hh. Native item/layout declarations
// follow item.hh, rucksack_item.hh and actor.hh; no stack/register models.
struct __attribute__((packed)) EarlyFood {
 EarlyFood(u32);u8 id;i8 stamina,fatigue;
};
struct EarlyRucksackItem {
 enum Kind {FoodKind,ArticleKind};
 struct __attribute__((packed)) Inner {u8 id;i8 stamina,fatigue;};
 EarlyRucksackItem();EarlyRucksackItem(EarlyFood);EarlyRucksackItem(S9Article);
 Kind kind:1;bool wrapped:1;Inner inner;
};
struct __attribute__((packed,aligned(2))) EarlyActorLocation: S9Position {
 EarlyActorLocation(const S9Position&p,i32 direction):S9Position(p),facing(direction){}
 u8 facing;
};
struct EarlyBox {i16 x0,y0,x1,y1;};
struct EarlyMotion {void*vtable;i32 x,y,vx,vy,z,vz;};
namespace EarlyAPI {extern "C" {
 u32 func_0800F1E4(const void*);
 EarlyFood func_0800F1EC(const void*);
 S9Article func_0800F238(const void*);
 EarlyRucksackItem func_0800F274(const void*);
 u32 func_0800F324(const void*);u8 func_0800F368(const void*);
 void func_0800F370(void*);
 i32 func_0800DC94(const EarlyFood*);i32 func_0800DF34(const S9Article*);
 S9Tool func_0800DBF0(const S9ToolStack*);
 void func_0800ED0C(void*);u32 func_0800E4DC(const void*);
 void*func_0800C874(void*,u32);
 u8 func_0809AC70(const void*);void func_0809ACC8(void*);
 void func_0809ACE0(void*,i32);
 u8 func_0809AF44(const void*);u8 func_0809AF3C(const void*);
 i32 func_0809B6E4(const void*);
 void func_0809AB5C(void*,const EarlyActorLocation*);
 void func_0800FFF4(void*,const S9Position*);
 void func_08032118(void*,i32,i32);
 EarlyBox func_0802A92C(const void*,i32);
 i32 func_080A3FE0(const S9Position*);
 void func_0802AB14(void*);
}}
static inline void*EarlyHeld(u8*self){return (u8*)S9F(self,void*,0x38)+0x54;}
static inline void*EarlySound(void*game){
 void*list=((void*(*)(void*))(*(void***)game)[0x14c/4])(game);
 void**current=S9F(list,void**,0);void**last=S9F(list,void**,4);
 for(;current!=last;++current)if(!S9API::SoundManager_Unresolved_08008CD8(*current))return *current;
 return last[-1];
}
static inline void*EarlyCreateActor(void*game,u32 id){
 ((void(*)(void*,u32))(*(void***)game)[0x38/4])(game,id);
 return ((void*(*)(void*,u32))(*(void***)game)[0x40/4])(game,id);
}
static inline void EarlyActorTimer(void*actor,i32 frames){
 ((void(*)(void*,i32))S9F(S9F(actor,void*,0x14),void*,0x88))(actor,frames);
}
static inline i32 EarlyPositionX(const S9Position&p){return p.x;}
static inline i32 EarlyPositionY(const S9Position&p){return p.y;}
static inline void EarlySetPositionX(S9Position&p,i32 x){p.x=x;}
static inline void EarlySetPositionY(S9Position&p,i32 y){p.y=y;}

// Additional real APIs for main states25/28/32.
namespace MidAPI {extern "C" {

 u8 func_0800F04C(const S9Item*);
 void func_0800F3F8(void*,S9Item);
 void func_0800F4F0(void*,u32);
 void func_0802A31C(void*);
 u8 func_08009B68(void*);void func_08009F88(void*);
 void func_080274B0(void*,u32);
 u8*func_080DBE30(u8*,u8*,u8*);
}}
static inline S9Vec2 MidRotate(u8 facing,i32 forward,i32 lateral){
 S9Vec2 p;p.x=forward;p.y=lateral;
 switch(facing){case 0:p.x=lateral;p.y=forward;break;case 1:p.x=-lateral;p.y=-forward;break;case 2:p.x=-forward;break;}
 return p;
}
static inline void S9LaunchP(i32*p,i32 vx,i32 vy,i32 vz){p[1]=vx;p[2]=vy;p[5]=vz;}
#define S9Launch(self,a,b,c) S9LaunchP((i32*)((self)+0x88),a,b,c)
static inline void MidThrow(u8*self,i32 zero){
 switch(self[0x20]){
 case 2:S9Launch(self,-0xa0000,zero,0xc0000);break;
 case 3:S9Launch(self,0xa0000,zero,0xc0000);break;
 case 1:S9Launch(self,zero,-0xa0000,0xc0000);break;
 case 0:S9Launch(self,zero,0xa0000,0xc0000);break;
 }
}
static inline void MidPlaySequence(u8*self,i32 id){
 void*game=S9Game(self);
 void**sequence=((void**(*)(void*))(*(void***)game)[0x14c/4])(game);
 void**it=(void**)sequence[0],**end=(void**)sequence[1];
 while(it!=end&&S9API::SoundManager_Unresolved_08008CD8(*it))++it;
 S9API::SoundManager_PlaySongById(it==end?end[-1]:*it,id);
}

namespace Grid26API {extern "C" {i32 func_0800E92C(void*);void func_0800ED34(void*,i32);}}

namespace RootAPI {extern "C" {
 EarlyActorLocation func_08031F04(const void*);
 void SavedPlayerActorActions_UpdateIdleInput(void*,void*);void SavedPlayerActorActions_UpdateContextInteractionInput(void*,void*);
 void SavedPlayerActorActions_UpdateToolActionInput(void*,void*);void SavedPlayerActorActions_HandleInventoryShortcutInput(void*,void*);
 void SavedPlayerActorActions_HandleHeldItemShortcutInput(void*,void*);void SavedPlayerActorActions_HandleToolSlotShortcutInput(void*,void*);
 void SavedPlayerActorActions_HandleState6ExitInput(void*,void*);void SavedPlayerActorActions_UpdateMountedInput(void*,void*);
 i32 func_0800F1E4(void*);S9Article func_0800F238(void*);
 i32 func_0800DF34(const S9Article*);void func_0800ED0C(void*);void func_0800F370(void*);
 i32 func_080D099C();i32 func_080D0688(i32,i32);
 void func_0802A31C(void*);void func_0802A254(void*,i32,i32);
 void func_08032118(void*,i32,i32);void func_0802AB14(void*);
 S9Event func_080A3984(i32,u8,void*);
 void func_0800ED1C(void*,u32);u32 func_0802A818(void*);
 void func_080211D8(void*,const S9Position*);void func_08021F84(void*,const S9Position*);
 void func_080357DC(void*,const S9Position*);void func_08031F2C(void*,u32);
 void func_08021CD0(void*);void func_0802ADE8(void*);void func_0802A56C(void*);
 u8 func_0802AC38(void*);
}}
struct RootPointerRange {void**begin;void**end;};
static inline void*RootGetActor(void*game,u32 id){return ((void*(*)(void*,u32))(*(void***)game)[0x40/4])(game,id);}
static inline void RootCallSelf(u8*self,u32 slot){((void(*)(void*))S9F(S9F(self,void*,0x14),void*,slot))(self);}
static inline void RootSequence(u8*self,i32 sequence){
 void*game=S9Game(self);
 S9API::SoundManager_PlaySongById(EarlySound(game),sequence);
}
static inline void RootResetMotion(u8*self){S9Launch(self,0,0,0x150000);}
static inline bool S9MotionIs1(const u8*m){return m[0]==1;}
static inline void RootFinishAxisMotion(u8*self){
 switch(self[0x20]){
 case 2 ... 3:{i32 p=S9F(self,i32,8);S9F(self,i32,0x18)=((i32)S9F(self,i16,0x84)*65536)-p;}break;
 case 0 ... 1:{i32 p=S9F(self,i32,0xc);S9F(self,i32,0x1c)=((i32)S9F(self,i16,0x84)*65536)-p;}break;
 }
}
static inline void RootContinueAxisMotion(u8*self){
 switch(self[0x20]){
 case 2 ... 3:S9F(self,i32,0x18)=S9F(self,i32,0x80);break;
 case 0 ... 1:S9F(self,i32,0x1c)=S9F(self,i32,0x80);break;
 }
}

typedef char PositionMustBe6[sizeof(S9Position)==6?1:-1];
typedef char EventMustBe24[sizeof(S9Event)==24?1:-1];
typedef char ActorLocationMustBe8[sizeof(EarlyActorLocation)==8?1:-1];

struct S9MessageGameObject {
 virtual ~S9MessageGameObject();
 virtual void Unknown_C();
 virtual void Unknown_10();
 virtual void Unknown_14();
 virtual void Unknown_18();
 virtual void Unknown_1C();
 virtual void Unknown_20();
 virtual void Unknown_24();
 virtual void Unknown_28();
 virtual void Unknown_2C();
 virtual void Unknown_30();
 virtual void Unknown_34();
 virtual void Unknown_38();
 virtual void Unknown_3C();
 virtual void Unknown_40();
 virtual void Unknown_44();
 virtual void Unknown_48();
 virtual void Unknown_4C();
 virtual void Unknown_50();
 virtual void Unknown_54();
 virtual void Unknown_58();
 virtual void Unknown_5C();
 virtual void Unknown_60();
 virtual void Unknown_64();
 virtual void Unknown_68();
 virtual void Unknown_6C();
 virtual void Unknown_70();
 virtual void Unknown_74();
 virtual void Unknown_78();
 virtual void Unknown_7C();
 virtual void Unknown_80();
 virtual void Unknown_84();
 virtual void Unknown_88();
 virtual void Unknown_8C();
 virtual void Unknown_90();
 virtual void Unknown_94();
 virtual void Unknown_98();
 virtual void Unknown_9C();
 virtual void Unknown_A0();
 virtual void Unknown_A4();
 virtual void Unknown_A8();
 virtual void Unknown_AC();
 virtual void Unknown_B0();
 virtual void Unknown_B4();
 virtual void Unknown_B8();
 virtual void Unknown_BC();
 virtual void Unknown_C0();
 virtual u8 Unknown_C4(const S9Position&,u32);
 virtual u8 Unknown_C8(const S9Position&,u32*);
 virtual u8 Unknown_CC(const S9Position&,u32*);
 virtual u8 Unknown_D0(const S9Position&,u32);
 virtual u8 Unknown_D4(const S9Position&);
 virtual u8 Unknown_D8(const S9Position&);
 virtual void Unknown_DC(const S9Position&,i32);
 virtual void Unknown_E0();
 virtual void Unknown_E4();
 virtual void Unknown_E8();
 virtual u8 Unknown_EC(u32,u32);
 virtual u8 Unknown_F0(u32,u32);
 virtual void Unknown_F4();
 virtual void Unknown_F8();
 virtual void Unknown_FC();
 virtual void Unknown_100();
 virtual void Unknown_104();
 virtual void Unknown_108();
 virtual void Unknown_10C();
 virtual void Unknown_110();
 virtual void Unknown_114();
 virtual void Unknown_118();
 virtual void Unknown_11C();
 virtual void Unknown_120();
 virtual void Unknown_124();
 virtual void Unknown_128();
 virtual void Unknown_12C();
 virtual void Unknown_130();
 virtual i32 Unknown_134(const S9Position&,const EarlyBox&);
 virtual void Unknown_138();
 virtual void Unknown_13C();
 virtual void Notify(S9Message const&,i32);
};

#define S9Notify(game,id,arg,mode) ((S9MessageGameObject*)(game))->Notify(S9Message(id,arg),mode)

static inline void FrontCoordinates(u8*self,i32 distance,i32&x,i32&y){x=S9F(self,i16,0xa);y=S9F(self,i16,0xe);switch(self[0x20]){case 1:y-=distance;break;case 0:y+=distance;break;case 2:x-=distance;break;case 3:x+=distance;break;}}

enum S9Dir{S9Down,S9Up,S9Left,S9Right};static inline u8 S9Facing(const u8*self){return self[0x20];}
static inline void FrontCoordinatesB(u8*self,i32 distance,i32&x,i32&y){x=S9F(self,i16,0xa);y=S9F(self,i16,0xe);u8 dir=self[0x20]; switch(dir){case 0:y+=distance;break;case 1:y-=distance;break;case 2:x-=distance;break;case 3:x+=distance;break;}}
#define FRONTB(self,distance,x,y) x=S9F(self,i16,0xa);y=S9F(self,i16,0xe);{u8 dir=self[0x20];switch(dir){case 0:do{y+=distance;}while(0);break;case 1:y-=distance;break;case 2:x-=distance;break;case 3:x+=distance;break;}}
static inline u8*S9Member
(u8*self,u32 k){return self+k;}
static inline EarlyBox S9BoxOf(
u8*self){return EarlyAPI::func_0802A92C(self,self[0x20]);}
static inline bool S9IsFarmMap(const u8*self){bool r=false;i32 map=S9F(self,u16,4);if(map>0x33){if(map<=0x233)r=true;}return r;}
#define G(self) ((S9MessageGameObject*)S9Game(self))
static inline void FrontCoordinatesC(u8*self,i32 distance,i32&x,i32&y){x=S9F(self,i16,0xa);y=S9F(self,i16,0xe);u8 dir=self[0x20];switch(dir){case 1:y-=distance;break;case 0:y+=distance;break;case 2:x-=distance;break;case 3:x+=distance;break;}}
struct S9Tile{u32 a:1,b:1;};
static inline u32 S9TileA(S9Tile t){return t.a;}
static inline u32 S9TileB(S9Tile t){return t.b;}
static inline S9Tile S9TileOf(const S9Tile*t){return *t;}
static inline S9Tile*S9MapTile(const S9Map&m,u32 x,u32 y){u32*t;do{do{t=m.tiles;}while(0);}while(0);u32 w;do{w=m.width;}while(0);if(t&&x<=w&&y<=m.height){const u8*ix=m.indices;u32 i=w*y+x;if(ix)i=ix[i];return (S9Tile*)(t+i);}return 0;}
static inline bool S9HasCatchE(S9Event*e){if(e->a||!MidAPI::func_0800F04C(&e->item))return true;return false;}
#define S9HasCatch(self) S9HasCatchE((S9Event*)((self)+0x60))
static inline u32 MilkFoodId(u32 grade){u32 id=0x1c;switch(grade){case 0:id=0x1c;break;case 1:id=0x1d;break;case 2:id=0x1e;break;case 3:id=0x1f;break;case 4:id=0x20;break;case 5:id=0x21;break;}return id;}
static inline u32 WoolArticleId(u32 grade){u32 id=5;switch(grade){case 0:id=5;break;case 1:id=6;break;case 2:id=7;break;case 3:id=8;break;case 4:id=9;break;case 5:id=10;break;}return id;}
extern "C" void SavedPlayerActorActions_UpdateAction(u8*const self,void*input,u8 flag){
 u32 z0=0;S9F(self,i32,0x18)=z0;S9F(self,i32,0x1c)=z0;u32 zz=0;
 if(self[0xc5]){--self[0xc5];input=0;}
 self[0xc1]=z0;
 switch(self[0x3c]){
case 0:
RootAPI::SavedPlayerActorActions_UpdateIdleInput(self,input);self[0xc1]=self[0x3c]==0;break;
case 1:
RootAPI::SavedPlayerActorActions_UpdateContextInteractionInput(self,input);break;
case 2:
RootAPI::SavedPlayerActorActions_UpdateToolActionInput(self,input);break;
case 3:
RootAPI::SavedPlayerActorActions_HandleInventoryShortcutInput(self,input);self[0xc1]=self[0x3c]==3;break;
case 4:
RootAPI::SavedPlayerActorActions_HandleHeldItemShortcutInput(self,input);break;
case 5:
RootAPI::SavedPlayerActorActions_HandleToolSlotShortcutInput(self,input);break;
case 6:
RootAPI::SavedPlayerActorActions_HandleState6ExitInput(self,input);self[0xc1]=self[0x3c]==6;break;
case 7:
RootAPI::SavedPlayerActorActions_UpdateMountedInput(self,input);break;
case 8:
{
 if(self[0xc3]){
  if(self[0xc3]==0x2a){S9Notify(S9Game(self),0x2b6,0,2);self[0xc3]=0;RootCallSelf(self,0x6c);break;}
  self[0xc3]=0;
 }
 if(input&&({u32 k=S9F(input,u16,8);k&1;})){S9Notify(S9Game(self),0x56,0,0);break;}
 if(self[0x3d])--self[0x3d];
 if(flag)((void(*)(void*,i32,i32))S9F(S9F(self,void*,0x14),void*,0x64))(self,1,-1);
 break;
}
case 14:
{
 if(!AnimationFinished(self))break;
 self[0x3c]=0;void*farmer=S9F(self,void*,0x38);void*held=(u8*)farmer+0x54;
 if(!S9API::func_0800F170(held)){
  if(RootAPI::func_0800F1E4(held)==1){S9Article article=RootAPI::func_0800F238(held);if(RootAPI::func_0800DF34(&article)==0x35)RootAPI::func_0800ED0C(S9F(self,void*,0x38));}
  RootAPI::func_0800F370((u8*)S9F(self,void*,0x38)+0x54);
 }
 RootAPI::func_0802A56C(self);break;
}
case 12:
if(AnimationFinished(self)){self[0x3c]=0;S9F(self,u32,0xa8)=1;self[0xb0]=0;S9F(self,u32,0xac)=0x35;}break;
case 13:
{
 if(!AnimationFinished(self))goto L_08031F22;
 self[0x3c]=0;
 void*early_held=EarlyHeld(self);
 i32 early_front_x,early_front_y;FrontCoordinatesC(self,16,early_front_x,early_front_y);
 switch(EarlyAPI::func_0800F1E4(early_held)){
 case 0:case 5:break;
 case 1:{
  S9Article early_article=EarlyAPI::func_0800F238(early_held);
  EarlyAPI::func_0800F370(EarlyHeld(self));
  void*early_game=S9Game(self);
  void**const early_dropSlot=(*(void***)early_game)+0xe4/4;
  S9Position early_pos(S9F(self,u16,4),early_front_x,early_front_y);
  ((void(*)(void*,const S9Position*,const S9Article*))*early_dropSlot)(early_game,&early_pos,&early_article);
  break;
 }
 case 2:{
  EarlyAPI::func_0800F370(EarlyHeld(self));
  void*early_animal=(u8*)S9F(self,void*,0x34)+0x1c70;
  S9Position early_pos(S9F(self,u16,4),early_front_x,early_front_y);
  EarlyActorLocation early_location(early_pos,0);
  EarlyAPI::func_0809AB5C(early_animal,&early_location);
  const u8 early_first=EarlyAPI::func_0809AC70(early_animal)^1;
  if(early_first){EarlyAPI::func_0809ACC8(early_animal);EarlyAPI::func_0809ACE0(early_animal,1);}
  void*early_game=S9Game(self);
  void*early_actor=EarlyCreateActor(early_game,0x2b);
  if(early_actor){
   if(((const ClassEntity*)self)->vfunc_28())((ClassEntity*)early_actor)->vfunc_20();
   else{
    EarlyActorTimer(early_actor,60);
    if(early_first)EarlyAPI::func_08032118(early_actor,1,0);
    S9API::SoundManager_PlaySongById(EarlySound(early_game),0xd2);
   }
  }
  break;
 }
 case 3:{
  void*early_animal;u32 early_index=EarlyAPI::func_0800F324(early_held);
  early_animal=EarlyAPI::func_0800C874(
(u8*)S9F(self,void*,0x34)+0x410,early_index);
  EarlyAPI::func_0800F370(EarlyHeld(self));
  EarlyActorLocation early_location(S9Position(S9F(self,u16,4),early_front_x,early_front_y),0);
  EarlyAPI::func_0809AB5C(early_animal,&early_location);
  const u8 early_first=EarlyAPI::func_0809AC70(early_animal)^1;
  if(early_first){EarlyAPI::func_0809ACC8(early_animal);EarlyAPI::func_0809ACE0(early_animal,1);}
  void*early_game=S9Game(self);
  void*early_actor=EarlyCreateActor(early_game,early_index+0x2e);
  if(early_actor){
   if(((const ClassEntity*)self)->vfunc_28())((ClassEntity*)early_actor)->vfunc_20();
   else{
    EarlyActorTimer(early_actor,60);
    if(EarlyAPI::func_0809AF44(early_animal))EarlyAPI::func_08032118(early_actor,7,0);
    else if(EarlyAPI::func_0809AF3C(early_animal))EarlyAPI::func_08032118(early_actor,6,0);
    else{
     if(early_first)EarlyAPI::func_08032118(early_actor,1,0);
     void*early_sound=EarlySound(early_game);
     i32 early_song=EarlyAPI::func_0809B6E4(early_animal)==1?0xcc:0xa5;
     S9API::SoundManager_PlaySongById(early_sound,early_song);
    }
   }
  }
  break;
 }
 case 4:{
  EarlyAPI::func_0800F370(EarlyHeld(self));
  void*early_target=(u8*)S9F(self,void*,0x34)+0x1ca0;
  S9Position early_pos(S9F(self,u16,4),early_front_x,early_front_y);
  EarlyAPI::func_0800FFF4(early_target,&early_pos);
  void*early_game=S9Game(self);
  ((void(*)(void*,u32))(*(void***)early_game)[0x38/4])(early_game,0x4a);
  break;
 }
 }
 
 S9API::func_0802A56C(self);goto L_08031F22;
}
case 11:
{
 EarlyMotion*early_motion=(EarlyMotion*)(self+0x88);
 early_motion->x+=early_motion->vx;
 early_motion->y+=early_motion->vy;
 early_motion->vz-=0x4aaa;
 i32 early_height=early_motion->z+early_motion->vz;
 if(early_height>0)early_motion->z=early_height;
 else{early_motion->z=0;early_motion->vz=0;}
 if(!AnimationFinished(self))goto L_08031F22;
 self[0x3c]=0;
 EarlyRucksackItem early_item=EarlyAPI::func_0800F274(EarlyHeld(self));
 S9F(self,u32,0xa8)=EarlyAPI::func_0800F1E4(EarlyHeld(self));
 self[0xb0]=EarlyAPI::func_0800F368(EarlyHeld(self));
 switch(S9F(self,u32,0xa8)){
 case 0:{
  void*early_h=EarlyHeld(self);EarlyFood early_food=EarlyAPI::func_0800F1EC(early_h);
  S9F(self,i32,0xac)=EarlyAPI::func_0800DC94(&early_food);
  break;
 }
 case 1:{
  S9Article early_article=EarlyAPI::func_0800F238(EarlyHeld(self));
  S9F(self,i32,0xac)=EarlyAPI::func_0800DF34(&early_article);
  break;
 }
 }
 EarlyAPI::func_0800F370(EarlyHeld(self));
 if(S9F(self,u32,0xa8)==1&&S9F(self,i32,0xac)==0x35)EarlyAPI::func_0800ED0C(S9F(self,void*,0x38));
 S9API::func_0802A56C(self);
 i32 early_front_x,early_front_y;FrontCoordinatesB(self,20,early_front_x,early_front_y);
 S9Position early_pos(S9F(self,u16,4),early_front_x,early_front_y);
 void*early_game=S9Game(self);
 self[0xc5]=((u8(*)(void*,const S9Position*,const EarlyRucksackItem*))(*(void***)early_game)[0x158/4])(early_game,&early_pos,&early_item);
 goto L_08031F22;
}
case 10:
{
 self[0x3d]--;
 if(self[0x3d]!=0)goto L_08031F22;
 self[0x3c]=0;self[0x7a]=1;
 S9API::func_0802A56C(self);
 void*early_bag=S9F(self,void*,0x38);
 S9Tool early_tool=S9API::func_0800E530(early_bag,EarlyAPI::func_0800DBF0((const S9ToolStack*)((u8*)early_bag+0x5c)));
 switch(S9API::func_0800DB10(&early_tool)){
 case 0x4c:EarlyAPI::func_0802AB14(self);goto L_08031F22;
 case 0x4d:{
  if(EarlyAPI::func_0800E4DC(S9F(self,void*,0x38))==100)goto L_08031F22;
  S9Notify(S9Game(self),0x3df,0,0);
  goto L_08031F22;
 }
 case 0x4b:{
  S9Position early_pos=S9API::func_0801FC28(self);
  void*early_game;
  const EarlyBox&early_box=S9BoxOf(self);
  i32 early_target=((S9MessageGameObject*)S9Game(self))->Unknown_134(early_pos,early_box);
  if((u32)(early_target-1)<=0x29){
   
   early_game=S9Game(self);
   void*early_actor=((void*(*)(void*,i32))(*(void***)early_game)[0x12c/4])(early_game,early_target);
   if(!early_actor)goto L_08031F22;
   i32 early_messageId=((i32(*)(void*))S9F(S9F(early_actor,void*,0x14),void*,0x34))(early_actor);
   if(early_messageId){S9Notify(S9Game(self),early_messageId,0,0);}
   goto L_08031F22;
  }
  switch(self[0x20]){
  case 1:early_pos.y-=16;break;
  case 0:early_pos.y+=16;break;
  case 2:early_pos.x-=16;break;
  case 3:early_pos.x+=16;break;
  }
  if(EarlyAPI::func_080A3FE0(&early_pos)==2){S9Notify(S9Game(self),0x34f,0,0);}
  goto L_08031F22;
 }
 }
 goto L_08031F22;
}
case 9:
{
 bool s9_mapRange;
 if(!AnimationFinished(self))goto S9_continue;
 self[0x78]=0;
 s9_mapRange=S9IsFarmMap(self);
 switch(self[0x3f]){
 case 0 ... 1:case 3 ... 4:{
  S9API::func_0802A9C0(self,S9API::D_080F09D0[0],S9API::D_080F09D0[1]);
  void*s9_actor=S9Actor(self);
  if(s9_actor&&S9ActorTest(s9_actor,0x44))S9ActorCall(s9_actor,0x64);
 }
 }
 {
  S9Tool s9_tool=S9CurrentTool(self);
  i32 s9_id=S9API::func_0800DB10(&s9_tool);
  switch(s9_id){
  case 0x15:
   if(S9API::func_0809BEEC((u8*)S9F(self,void*,0x34)+0x3480,0x15)){
    void*s9_upgradeFarmer=S9F(self,void*,0x38);
    S9Tool s9_next;S9API::func_0800DB0C(&s9_next,0x16);
    S9ToolStack s9_stack;S9API::func_0800DBC0(&s9_stack,s9_next,1);
    S9API::func_080D314C((u8*)s9_upgradeFarmer+0x5c,&s9_stack,2);
    S9Notify(S9Game(self),0x3de,0,0);
   }
   break;
  case 0x2d:
   if(S9API::func_0809BEEC((u8*)S9F(self,void*,0x34)+0x3480,0x2d)){
    void*s9_upgradeFarmer=S9F(self,void*,0x38);
    S9Tool s9_next;S9API::func_0800DB0C(&s9_next,0x2e);
    S9ToolStack s9_stack;S9API::func_0800DBC0(&s9_stack,s9_next,1);
    S9API::func_080D314C((u8*)s9_upgradeFarmer+0x5c,&s9_stack,2);
    S9Notify(S9Game(self),0x3de,0,0);
   }
   break;
  }
 }
 switch(self[0x3f]){
 case 0: {
  S9F(self,void*,0x48)=S9API::D_080F0A90;self[0x4e]=1;
  switch(self[0x40]){
  case 0:self[0x4c]=3;self[0x4d]=3;self[0x4f]=1;break;
  case 1:self[0x4c]=2;self[0x4d]=4;self[0x4f]=1;break;
  case 2:self[0x4c]=0;self[0x4d]=5;self[0x4f]=1;break;
  case 3:self[0x4c]=0;self[0x4d]=8;self[0x4f]=1;break;
  case 4:self[0x4c]=0;self[0x4d]=0x18;self[0x4f]=2;break;
  case 5:self[0x4c]=0;self[0x4d]=0x50;self[0x4f]=3;break;
  case 6:self[0x4c]=0;self[0x4d]=0xe0;self[0x4f]=4;break;
  }
  self[0x3c]=0x1c;goto L_08031F22;
 }
 case 1:{
  if(self[0x40]>4)self[0x78]=G(self)->Unknown_F0(S9F(self,u16,4),self[0x40]);
  else{
   i32 s9_front_x,s9_front_y;FrontCoordinatesC(self,16,s9_front_x,s9_front_y);
   self[0x78]=G(self)->Unknown_D0(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),self[0x40]);
  }
  S9Charge(self,2);self[0x3c]=0;goto L_08031F22;
 }
 case 2:{
  self[0x4a]=0;self[0x4b]=0;
  switch(self[0x40]){
  case 0:{u32 z;self[0x48]=(z=0,1);self[0x49]=z;self[0x4c]=1;self[0x4d]=1;}break;

  case 1:self[0x48]=1;self[0x49]=0xff;self[0x4c]=1;self[0x4d]=3;break;
  case 2:self[0x48]=1;self[0x49]=0xff;self[0x4c]=2;self[0x4d]=3;break;
  case 3:self[0x48]=1;self[0x49]=0xff;self[0x4c]=3;self[0x4d]=3;break;
  case 4:self[0x48]=1;self[0x49]=0xfe;self[0x4c]=3;self[0x4d]=5;break;
  case 5:self[0x48]=1;self[0x49]=0xfa;self[0x4c]=6;self[0x4d]=13;break;
  case 6:self[0x48]=1;self[0x49]=0xf6;self[0x4c]=12;self[0x4d]=21;break;
  }
  self[0x3c]=0x1a;goto L_08031F22;
 }
 case 3:{
  const bool s9_four=false;
  if(s9_mapRange){
   i32 s9_front_x,s9_front_y;FrontCoordinatesC(self,16,s9_front_x,s9_front_y);
   u32 s9_result;
   if(s9_four)self[0x78]=G(self)->Unknown_CC(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),&s9_result);
   else self[0x78]=G(self)->Unknown_C8(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),&s9_result);
   S9Charge(self,s9_four?3:0);
   S9API::func_080258F8(self,s9_result);goto L_08031F22;
  }
  if(!s9_four){
   self[0x48]=0;S9F(self,u16,0x50)=0;self[0x52]=0;
   G(self)->Unknown_F4();
   {u8 s9_range=S9API::D_080F09D8[self[0x40]];self[0x49]=s9_range;}
   if(self[0x40]<=4){self[0x4a]=0;self[0x4b]=0;self[0x4c]=1;self[0x4d]=0;self[0x4e]=0;}
   else if(self[0x40]<=5){self[0x4a]=0;self[0x4b]=1;self[0x4c]=1;self[0x4d]=1;self[0x4e]=0;}
   else if(self[0x40]<=6){self[0x4a]=1;self[0x4b]=1;self[0x4c]=1;self[0x4d]=1;self[0x4e]=1;}
   self[0x3c]=0x19;goto L_08031F22;
  }
  if(self[0x40]==6)self[0x78]=G(self)->Unknown_EC(S9F(self,u16,4),self[0x40]);
  else if(self[0x40]==5){
   for(i32 s9_row=0;s9_row<=8;s9_row++)for(i32 s9_column=0;s9_column<=8;s9_column++){
    S9Offset s9_offset;s9_offset.x=s9_column+1;s9_offset.y=s9_row-4;s9_offset.Rotate(self[0x20]);
    S9F(self,bool,0x78)=(self[0x78]!=0)|(G(self)->Unknown_C4(S9Position(S9F(self,u16,4),S9F(self,i16,0xa)+s9_offset.x*16,S9F(self,i16,0xe)+s9_offset.y*16),self[0x40])!=0);

   }
  }else{
   i32 s9_front_x,s9_front_y;FrontCoordinatesC(self,16,s9_front_x,s9_front_y);
   self[0x78]=G(self)->Unknown_C4(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),self[0x40]);
  }
  S9Charge(self,3);self[0x3c]=0;goto L_08031F22;
 }
case 4:{
  const bool s9_four=true;
  if(s9_mapRange){
   i32 s9_front_x,s9_front_y;FrontCoordinatesC(self,16,s9_front_x,s9_front_y);
   u32 s9_result;
   if(s9_four)self[0x78]=G(self)->Unknown_CC(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),&s9_result);
   else self[0x78]=G(self)->Unknown_C8(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),&s9_result);
   S9Charge(self,s9_four?3:0);
   S9API::func_080258F8(self,s9_result);goto L_08031F22;
  }
  if(!s9_four){
   self[0x48]=0;S9F(self,u16,0x50)=0;self[0x52]=0;
   G(self)->Unknown_F4();
   {u8 s9_range=S9API::D_080F09D8[self[0x40]];self[0x49]=s9_range;}
   if(self[0x40]<=4){self[0x4a]=0;self[0x4b]=0;self[0x4c]=1;self[0x4d]=0;self[0x4e]=0;}
   else if(self[0x40]<=5){self[0x4a]=0;self[0x4b]=1;self[0x4c]=1;self[0x4d]=1;self[0x4e]=0;}
   else if(self[0x40]<=6){self[0x4a]=1;self[0x4b]=1;self[0x4c]=1;self[0x4d]=1;self[0x4e]=1;}
   self[0x3c]=0x19;goto L_08031F22;
  }
  if(self[0x40]==6)self[0x78]=G(self)->Unknown_EC(S9F(self,u16,4),self[0x40]);
  else if(self[0x40]==5){
   for(i32 s9_row=0;s9_row<=8;s9_row++)for(i32 s9_column=0;s9_column<=8;s9_column++){
    S9Offset s9_offset;s9_offset.x=s9_column+1;s9_offset.y=s9_row-4;s9_offset.Rotate(self[0x20]);
    S9F(self,bool,0x78)=(self[0x78]!=0)|(G(self)->Unknown_C4(S9Position(S9F(self,u16,4),S9F(self,i16,0xa)+s9_offset.x*16,S9F(self,i16,0xe)+s9_offset.y*16),self[0x40])!=0);

   }
  }else{
   i32 s9_front_x,s9_front_y;FrontCoordinatesC(self,16,s9_front_x,s9_front_y);
   self[0x78]=G(self)->Unknown_C4(S9Position(S9F(self,u16,4),s9_front_x,s9_front_y),self[0x40]);
  }
  S9Charge(self,3);self[0x3c]=0;goto L_08031F22;
 }
 case 5:{
  i32*s9_motion=(i32*)(self+0x88);
  s9_motion[1]+=s9_motion[3];s9_motion[2]+=s9_motion[4];s9_motion[6]-=0x3829;
  i32 s9_height=s9_motion[5]+s9_motion[6];
  if(s9_height>0)s9_motion[5]=s9_height;else{s9_motion[5]=0;s9_motion[6]=0;}
  u16 s9_mapId=S9F(self,u16,4);i32 s9_front_x,s9_front_y;FRONTB(self,48,s9_front_x,s9_front_y);void*s9_game=S9Game(self);
  const S9Map&s9_map=((S9Map(*)(void*,u32))(*(void***)s9_game)[0x34/4])(s9_game,s9_mapId);
  S9Tile*s9_tile=S9MapTile(s9_map,s9_front_x>>3,s9_front_y>>3);
  if(s9_tile&&S9TileB(*s9_tile)){
   S9API::SoundManager_PlaySongById(EarlySound(s9_game),0x6d);
u32 z5=0;   S9F(self,u16,0x54)=0;
   S9Position s9_pos(s9_mapId,s9_front_x,s9_front_y);
   void*s9_mapObject=((void*(*)(void*))(*(void***)s9_game)[0x144/4])(s9_game);
   S9F(self,S9Effect,0x58)=S9API::func_080A38C8(&s9_pos,(u8*)s9_mapObject+0xa);
   S9Event s9_event;S9InitEvent(s9_event);S9F(self,S9Event,0x60)=s9_event;
   if(!S9F(self,i32,0x5c)&&!(S9F(S9F(self,void*,0x34),u8,0x218b)&3)){
    i32 s9_random=(S9API::func_080D099C()>>4)&255;
    if(s9_random+(i32)((u32)(u16)zz>>16)<=1){S9Notify(s9_game,0x331,0,0);self[0x3c]=z5;S9API::func_0802A56C(self);goto L_08031F22;}

   }
   self[0x3c]=0x1e;S9API::func_0802A254(self,0xa0,0);goto L_08031F22;
  }
  S9Event s9_event;S9InitEventB(s9_event);S9F(self,S9Event,0x60)=s9_event;
  self[0x3c]=0x20;
S9API::func_0802A254(self,0xa2,1);goto L_08031F22;
 }
 case 8:{
  S9Tool s9_tool=S9CurrentTool(self);
  if(S9API::func_0800DB10(&s9_tool)==0x44){
   for(i32 s9_row=0;s9_row<=2;s9_row++)for(i32 s9_column=0;s9_column<=2;s9_column++){
    S9Tool s9_again=S9CurrentTool(self);i32 s9_effect=S9API::func_08024374(S9API::func_0800DB10(&s9_again));
    G(self)->Unknown_DC(S9Position(S9F(self,u16,4),S9F(self,i16,0xa)+s9_column*16-16,S9F(self,i16,0xe)+s9_row*16-16),s9_effect);
   }
  }else{
   S9Tool s9_again=S9CurrentTool(self);i32 s9_effect=S9API::func_08024374(S9API::func_0800DB10(&s9_again));
   for(i32 s9_row=0;s9_row<=2;s9_row++)for(i32 s9_column=0;s9_column<=2;s9_column++){
    G(self)->Unknown_DC(S9Position(S9F(self,u16,4),S9F(self,i16,0xa)+s9_column*16-16,S9F(self,i16,0xe)+s9_row*16-16),s9_effect);
   }
  }
  S9API::func_0800DC6C((S9ToolStack*)((u8*)S9F(self,void*,0x38)+0x5c),1);self[0x3c]=0;goto L_08031F22;
 }
 case 6:{
  const bool s9_seven=false;i32 s9_messageId=3;void*s9_actor=S9Actor(self);
  if(s9_actor&&S9ActorTest(s9_actor,s9_seven?0x4c:0x48)){
   void*s9_farm=(u8*)S9F(self,void*,0x34)+0x5f0;i32 s9_slot=S9API::func_0800D0B0(s9_farm);
   if(s9_slot>=0){u32 s9_kind=(u32)self[0xb2]-0x36;if(s9_kind<=15){
    S9ActorCall(s9_actor,s9_seven?0x6c:0x68);S9API::func_0800D844((u8*)S9F(self,void*,0x34)+0x5f0,s9_slot,s9_kind);self[0xb1]=s9_kind;s9_messageId=1;
   }}
  }
  S9Notify(S9Game(self),s9_messageId,0,0);
  S9API::func_0800DC6C((S9ToolStack*)((u8*)S9F(self,void*,0x38)+0x5c),1);self[0x3c]=0;goto L_08031F22;
 }
case 7:{
  const bool s9_seven=true;i32 s9_messageId=3;void*s9_actor=S9Actor(self);
  if(s9_actor&&S9ActorTest(s9_actor,s9_seven?0x4c:0x48)){
   void*s9_farm=(u8*)S9F(self,void*,0x34)+0x5f0;i32 s9_slot=S9API::func_0800D0B0(s9_farm);
   if(s9_slot>=0){u32 s9_kind=(u32)self[0xb2]-0x36;if(s9_kind<=15){
    S9ActorCall(s9_actor,s9_seven?0x6c:0x68);S9API::func_0800D844((u8*)S9F(self,void*,0x34)+0x5f0,s9_slot,s9_kind);self[0xb1]=s9_kind;s9_messageId=1;
   }}
  }
  S9Notify(S9Game(self),s9_messageId,0,0);
  S9API::func_0800DC6C((S9ToolStack*)((u8*)S9F(self,void*,0x38)+0x5c),1);self[0x3c]=0;goto L_08031F22;
 }
 case 13:{
  i32 s9_messageId=3;void*s9_actor=S9Actor(self);
  if(s9_actor&&S9ActorTest(s9_actor,0x5c)){S9ActorCall(s9_actor,0x7c);s9_messageId=2;}
  S9Notify(S9Game(self),s9_messageId,0,0);
  S9API::func_0800DC6C((S9ToolStack*)((u8*)S9F(self,void*,0x38)+0x5c),1);self[0x3c]=0;goto L_08031F22;
 }
 case 9:{
  void*s9_actor=S9Actor(self);if(s9_actor&&S9ActorTest(s9_actor,0x50))S9ActorCall(s9_actor,0x70);
  self[0x3c]=0;goto L_08031F22;
 }
 case 10:{
  void*s9_actor=S9Actor(self);
  if(s9_actor&&S9ActorTest(s9_actor,0x54)){
   u32 s9_food=MilkFoodId(((i32(*)(void*))S9F(S9F(s9_actor,void*,0x14),void*,0x74))(s9_actor));
   ((ClassEntity*)self)->vfunc_5C(RucksackItem(Food(s9_food)),0);
  }
  if(S9API::func_0800F170((u8*)S9F(self,void*,0x34)+0x1c2c))self[0x3c]=0;
  goto L_08031F22;
 }
 case 11:{
  void*s9_actor=S9Actor(self);
  if(s9_actor&&S9ActorTest(s9_actor,0x58)){
   u32 s9_wool=WoolArticleId(((i32(*)(void*))S9F(S9F(s9_actor,void*,0x14),void*,0x78))(s9_actor));
   ((ClassEntity*)self)->vfunc_5C(RucksackItem(Article(s9_wool)),0);
  }
  if(S9API::func_0800F170((u8*)S9F(self,void*,0x34)+0x1c2c))self[0x3c]=0;
  goto L_08031F22;
 }
 case 12:{
  const S9Position&s9_pos=S9API::func_0801FC28(self);
  for(u32 s9_id=0x2b;
s9_id<=0x45;s9_id++){
   void*s9_game=S9Game(self);void*s9_actor=((void*(*)(void*,u32))(*(void***)s9_game)[0x40/4])(s9_game,s9_id);
   if(s9_actor)((void(*)(void*,const S9Position*))S9F(S9F(s9_actor,void*,0x14),void*,0x3c))(s9_actor,&s9_pos);
  }
  self[0x3c]=0;goto L_08031F22;
 }
 default:self[0x3c]=0;goto L_08031F22;
 }
S9_continue:
 if(self[0x3f]==5){
  i32*s9_motion=(i32*)(self+0x88);
  s9_motion[1]+=s9_motion[3];s9_motion[2]+=s9_motion[4];s9_motion[6]-=0x3829;
  i32 s9_height=s9_motion[5]+s9_motion[6];
  if(s9_height>0)s9_motion[5]=s9_height;else{s9_motion[5]=0;s9_motion[6]=0;}
 }
 goto L_08031F22;
}
case 30:
{
 if(self[0xc3]){self[0x3c]=32;RootAPI::func_0802A254(self,0xa2,1);break;}
 if(input&&({u32 k=S9F(input,u16,4);k&2;})){self[0x3c]=32;RootAPI::func_0802A254(self,0xa2,1);break;}
 if(!S9F(self,u16,0x58))break;
 if(++S9F(self,u16,0x54)!=S9F(self,u16,0x58))break;
 S9F(self,u16,0x54)=0;
 i32 chance=self[0x40]==6?60:30;
 if(RootAPI::func_080D0688(RootAPI::func_080D099C()>>2,100)>chance)break;
 self[0x3c]=31;RootAPI::func_0802A254(self,0xa1,0);RootAPI::func_08032118(self,2,0);self[0x78]=1;break;
}
case 31:
{
 if(++S9F(self,u16,0x54)==S9F(self,u16,0x5a)){S9F(self,u16,0x54)=0;self[0x3c]=30;RootAPI::func_0802A254(self,0xa0,0);}
 if(input&&({u32 k=S9F(input,u16,4);k&2;})){
  S9Event event=RootAPI::func_080A3984(S9F(self,i32,0x5c),self[0x40],S9F(self,void*,0x34));
  S9F(self,S9Event,0x60)=event;self[0x3c]=32;RootAPI::func_0802A254(self,0xa2,1);
 }
 break;
}
case 32:
{
 if(!AnimationFinished(self))goto L_08031F22;
 S9API::func_0802A56C(self);S9Charge(self,5);
 if(S9HasCatch(self)){
 if(self[0x6c]){
  ((void(*)(void*))S9F(S9F(self,void*,0x14),void*,0x80))(self);goto L_08031F22;
 }
 if(self[0x6d]){
  switch(S9F(self,u32,0x70)){
  default:case 0x35:MidAPI::func_0800F4F0((u8*)S9F(self,void*,0x38)+0x54,0x103);break;
  case 0x36:MidAPI::func_0800F4F0((u8*)S9F(self,void*,0x38)+0x54,7);break;
  case 0x37:MidAPI::func_0800F4F0((u8*)S9F(self,void*,0x38)+0x54,0x141);break;
  case 0x38:MidAPI::func_0800F4F0((u8*)S9F(self,void*,0x38)+0x54,0x10a);break;
  case 0x39:MidAPI::func_0800F4F0((u8*)S9F(self,void*,0x38)+0x54,0x69);break;
  case 0x3a:MidAPI::func_0800F4F0((u8*)S9F(self,void*,0x38)+0x54,0xff);break;
  }
  MidAPI::func_0802A31C(self);{i32 mid_zero=0;self[0x3c]=0x21;
  MidThrow(self,mid_zero);}S9API::SoundManager_PlaySongById(EarlySound(S9Game(self)),0x6a);goto L_08031F22;
 }
 if(!MidAPI::func_0800F04C((S9Item*)(self+0x68))){
  ((void(*)(void*,RucksackItem))MidAPI::func_0800F3F8)((u8*)S9F(self,void*,0x38)+0x54,S9F(self,RucksackItem,0x68));

  MidAPI::func_0802A31C(self);self[0x3c]=0x21;
  MidThrow(self,0);S9API::SoundManager_PlaySongById(EarlySound(S9Game(self)),0x6a);goto L_08031F22;
 }
 self[0x3c]=0;goto L_08031F22;
 }
 self[0x3c]=0;goto L_08031F22;
}
case 33:
{if(!AnimationFinished(self))break;S9Notify(S9Game(self),0x3d0,0,0);self[0x3c]=0;RootResetMotion(self);break;}
case 25:
{
 void*mid_game=S9Game(self);
 for(u32 mid_lane=0;mid_lane<=4;mid_lane++){
  if(S9Member(self,0x4a)[mid_lane]){
  S9Offset mid_offset;mid_offset.x=self[0x48]+1;mid_offset.y=(i32)mid_lane-2;mid_offset.Rotate(self[0x20]);
  u32 mid_mapId=S9F(self,u16,4);
  S9Position mid_pos(mid_mapId,S9F(self,i16,0xa)+mid_offset.x*16,S9F(self,i16,0xe)+mid_offset.y*16);
  const S9Map&mid_map=((S9Map(*)(void*,u32))(*(void***)mid_game)[0x34/4])(mid_game,mid_mapId);

  S9Tile*mid_tile=S9MapTile(mid_map,mid_pos.x/8,mid_pos.y/8);
  if(!mid_tile)goto mid_next;
  {S9Tile mid_t=*mid_tile;if(S9TileA(mid_t))goto mid_clear;if(S9TileB(mid_t)){mid_clear:S9Member(self,0x4a)[mid_lane]=0;goto mid_next;}}
  u32 mid_effect=((u32(*)(void*,const S9Position*))(*(void***)mid_game)[0xc0/4])(mid_game,&mid_pos);
  if(mid_effect==4&&MidAPI::func_08009B68((u8*)S9F(self,void*,0x34)+0x14))mid_effect=1;
  switch(mid_effect){
  case 0:case 1:case 3:break;
  case 2:{i32 mid_random=S9API::func_080D099C();S9F(self,u16,0x50)+=mid_random%16+5;break;}
  case 4:MidAPI::func_08009F88((u8*)S9F(self,void*,0x34)+0x14);self[0x52]=1;break;
  }
  {struct F78{u8 pad[0x78];bool f;};((F78*)self)->f|=(mid_effect!=0);}
  }
  mid_next:;
 }
 ++self[0x48];
 if(self[0x48]!=self[0x49])goto L_08031F22;
 S9Charge(self,0);
 if(self[0x52])((void(*)(void*))S9F(S9F(self,void*,0x14),void*,0x80))(self);
 else if(S9F(self,u16,0x50))MidAPI::func_080274B0(self,S9F(self,u16,0x50));
 else self[0x3c]=0;
 ((void(*)(void*))(*(void***)mid_game)[0xf8/4])(mid_game);
 goto L_08031F22;
}
case 28:
{
 if(self[0x4e]!=self[0x4f]&&AnimationFinished(self))++self[0x4e];
 u8*mid_table=S9F(self,u8*,0x48);u8*mid_last=mid_table+0xe1;
 u8*mid_found=MidAPI::func_080DBE30(mid_table,mid_last,self+0x4c);
 if(mid_found!=mid_last){
  u32 mid_index=mid_found-mid_table;
  S9Offset mid_offset;mid_offset.x=mid_index%15-7;mid_offset.y=UDIV_(mid_index,15)-7;
mid_offset.Rotate(self[0x20]);
  S9Position mid_pos(S9F(self,u16,4),S9F(self,i16,0xa)+mid_offset.x*16,S9F(self,i16,0xe)+mid_offset.y*16);
  S9F(self,bool,0x78)=(self[0x78]!=0)|(G(self)->Unknown_D4(mid_pos)!=0);
 }
 if(self[0x4d]<=self[0x4c]){
  S9Charge(self,1);if(AnimationFinished(self))self[0x3c]=0;else self[0x3c]=0x1d;
 }else ++self[0x4c];
 goto L_08031F22;
}
case 29:
if(AnimationFinished(self))self[0x3c]=0;break;
case 27:
if(AnimationFinished(self)){self[0x3c]=0;{u32 root_v=RootAPI::func_0802A818(self);RootAPI::func_0800ED1C(S9F(self,void*,0x38),root_v);}}break;
case 26:
{
 if(Grid26API::func_0800E92C(S9F(self,void*,0x38))==0){
  S9Charge(self,4);self[0x3c]=0;goto L_08031F22;
 }
 S9Offset grid26_offset;grid26_offset.x=(i8)self[0x48]+self[0x4a];grid26_offset.y=(i8)self[0x49]+self[0x4b];grid26_offset.Rotate(self[0x20]);
 S9F(self,bool,0x78)=(self[0x78]!=0)|(G(self)->Unknown_D8(S9Position(S9F(self,u16,4),S9F(self,i16,0xa)+grid26_offset.x*16,S9F(self,i16,0xe)+grid26_offset.y*16))!=0);

 Grid26API::func_0800ED34(S9F(self,void*,0x38),1);
 if(++S9F(self,S9Bits,0x48).d!=self[0x4d])goto L_08031F22;
 if(++S9F(self,S9Bits,0x48).c==self[0x4c]){S9Charge(self,4);self[0x3c]=0;}
 else self[0x4b]=0;
 goto L_08031F22;
}
case 21:
if(--self[0x3d]==0){self[0x3c]=5;RootAPI::func_0802A56C(self);}break;
case 22:
{
 if(!AnimationFinished(self))break;
 void*game=S9Game(self);S9Position position=RootAPI::func_08031F04(self);
 void*actor;
 if(self[0x79]&1){actor=RootGetActor(game,0x2b);if(actor)RootAPI::func_080211D8(actor,&position);}
 if(self[0x79]&2){actor=RootGetActor(game,0x2c);if(actor)RootAPI::func_08021F84(actor,&position);}
 for(i32 i=1;i<=0x23;++i){actor=RootGetActor(game,i);if(actor)RootAPI::func_080357DC(actor,&position);}
 self[0x3c]=0;break;
}
case 18:
if(AnimationFinished(self))self[0x3c]=4;break;
case 19:
if(AnimationFinished(self)){RootAPI::func_0802A31C(self);self[0x3c]=20;RootSequence(self,0x6b);}break;
case 20:
if(AnimationFinished(self))self[0x3c]=4;break;
case 23:
if(AnimationFinished(self)){self[0x3c]=6;RootAPI::func_08032118(self,8,1);}break;
case 34:
{
 if(AnimationFinished(self)){
  void*actor=RootGetActor(S9Game(self),0x2c);
  S9F(self,i32,8)=S9F(actor,i32,8);S9F(self,i32,0xc)=S9F(actor,i32,0xc);S9F(self,i32,0x18)=0;S9F(self,i32,0x1c)=0;
  {u32 dir34=S9F(actor,u8,0x20);if(self[0x20]!=dir34)RootAPI::func_08031F2C(self,dir34);}self[0x3c]=7;

 }else{S9F(self,i32,0x18)=S9F(self,i32,0xb8);S9F(self,i32,0x1c)=S9F(self,i32,0xbc);}
 break;
}
case 35:
if(AnimationFinished(self)){void*actor=RootGetActor(S9Game(self),0x2c);RootAPI::func_08021CD0(actor);self[0x3c]=0;}break;
case 17:
if(AnimationFinished(self)){i32 z17;self[0x3c]=(z17=0);S9Launch(self,z17,z17,0x150000);RootAPI::func_0802ADE8(self);}break;
case 15:case 16:case 24:
if(AnimationFinished(self))self[0x3c]=0;break;
case 36:case 37:case 38:case 39:case 40:case 41:
if(AnimationFinished(self))RootCallSelf(self,0x70);break;
case 42:
if(AnimationFinished(self)){i32 z42=0;self[0x3c]=43;S9Notify(S9Game(self),0x2b6,z42,2);}break;
case 45:
{
 if(AnimationFinished(self)){u32 z45=0;self[0x3c]=7;self[0x3e]=z45;RootFinishAxisMotion(self);RootAPI::func_0802AB14(self);}

 else RootContinueAxisMotion(self);break;
}
case 44:
{
 i32 next;
 if(AnimationFinished(self)){self[0x3c]=0;self[0x3e]=0;RootFinishAxisMotion(self);{u8*m=self+0x88;bool f44;do{f44=false;}while(0);if(m[0]==1)f44=true;if(f44){next=0x150000;((i32*)m)[5]=next;}}RootAPI::func_0802AB14(self);break;}
 u32 time=(u16)S9F(self,i16,0x24);
 if(time<=16)RootContinueAxisMotion(self);
 {u8*p=self+0x88;u8*m;next=0;{u8 k=*p;m=(u8*)(zz+(u32)p);if(k==1)next=1;}if(next){next=((i32*)m)[5]+((u32)(u16)(u32)self>>16);i32 old=next;switch(time){case 16:case 4:next=0x1d0000;break;case 12:next=0x210000;break;}if(next!=old)((i32*)m)[5]=next;}}
 break;
}
case 46:
if(AnimationFinished(self)){RootAPI::func_0802A31C(self);self[0x3c]=0;}break;
case 47:
if(--self[0x3d]==0){self[0x3c]=48;self[0x3d]=30;RootResetMotion(self);}break;
case 48:
if(--self[0x3d]==0){self[0x3c]=15;RootAPI::func_0802A56C(self);RootSequence(self,0x65);}break;
case 49:
if(AnimationFinished(self)){self[0x3c]=50;self[0x3d]=30;}break;
case 50:
if(--self[0x3d]==0){self[0x3c]=51;RootSequence(self,0x6b);S9API::func_0802A56C(self);goto L_08031F22;}break;
case 51:
if(AnimationFinished(self))self[0x3c]=0;break;
case 54:
if(AnimationFinished(self)){self[0x3c]=56;self[0x3d]=30;}break;
case 56:
if(--self[0x3d]==0){RootSequence(self,0x65);self[0x88]=0;self[0x3c]=15;}break;
case 55:
if(AnimationFinished(self)){self[0x3c]=57;self[0x3d]=30;}break;
case 57:
if(--self[0x3d]==0){RootSequence(self,0x66);self[0x88]=0;self[0x3c]=16;}break;
case 52:
if(--self[0x3d]==0){RootAPI::func_0802ADE8(self);RootCallSelf(self,0x70);}break;
case 53:
{
 if(RootAPI::func_0802AC38(self)){
 u8 dir53=self[0x20];switch(dir53){case 0:S9F(self,i32,0x1c)=-65536;break;case 1:S9F(self,i32,0x1c)=65536;break;case 3:S9F(self,i32,0x18)=-65536;break;case 2:S9F(self,i32,0x18)=65536;break;}
 break;}
 self[0x3c]=0;break;
}
case 43:
z0=0;break;
}
L_08031F22:return;
}
