#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

// Native original actor.hh construction; no artificial frame or self-copy calls.
struct __attribute__((packed,aligned(2))) Location {
 Location(){}
 Location(u32 m,u32 a,u32 b):map(m),x(a),y(b){}
 u16 map:10;i16 x:16;i16 y:16;
};
struct ActorLocation:Location {
 ActorLocation(){}
 ActorLocation(const Location&location,i32 f):Location(location),facing(f){}
 u8 facing;
};
typedef char LocationSize[sizeof(Location)==6?1:-1];
typedef char ActorLocationSize[sizeof(ActorLocation)==8?1:-1];
extern "C" {
void func_0809E3F0(void*);
void func_080A11D8(void*,i32);void func_080A12C8(void*,i32);
void func_080A13C4(void*);void func_080A1424(void*);
}
struct Npc {
 Npc(const ActorLocation&);
 ActorLocation location;
 u32 friendship:8,days_since_last_spoken:5;
 bool spoken_today:1,spoken_just_now:1,gifted_today:1,met:1;
 u32:0;
 u32 unk_0C_0:5,unk_0C_5:5,unk_0D_2:5,unk_0D_7:10;
 u16 unk_10,anim_id;
};
struct Bachelorette:Npc {
 Bachelorette(const ActorLocation&);
 u32 love:16,player_events:3,days_since_player_event:3,rival_events:3,days_since_rival_event:3,unk_17_4:3;
};
struct SpriteAnimalRecord9F {u16 value;u8 kind,status;};
struct HarvestSprite:Npc {
 HarvestSprite(const ActorLocation&);
 u8 task_exp[3],minigame_exp[3];
 u32 current_task:2,work_days_left:3;bool played_minigame:1;
 u32 unk_1C;SpriteAnimalRecord9F unk_20;
};
typedef char NpcSize9F[sizeof(Npc)==20?1:-1];
typedef char BacheloretteSize9F[sizeof(Bachelorette)==24?1:-1];
typedef char HarvestSpriteSize9F[sizeof(HarvestSprite)==36?1:-1];

// Additional native Npc-derived records: exact initialized fields, no padding members.
struct NpcECC:Npc {NpcECC(const ActorLocation&);u32 value:6,other:3;bool a:1,b:1,c:1,d:1,e:1,f:1;};
struct NpcEB7:Npc {NpcEB7(const ActorLocation&);u32 kind:4,mode:3;bool flag:1,extra:1;};
struct NpcEEB:Npc {NpcEEB(const ActorLocation&);u16 flags;u8 count;};
template<unsigned N>struct NativeString9 {char text[N+1];};
struct LeadingNpc9:Npc {LeadingNpc9();NativeString9<12>name;u32 a:2,b:5;u8 other;};
struct HeaderWord9 {u32 a:6,b:7,c:8,d:1,e:3,f:1,g:3,h:3;HeaderWord9(){a=0;b=0;c=0;d=0;e=0;f=0;g=0;}};
enum Season9 {SEASON_SPRING9,SEASON_SUMMER9,SEASON_AUTUMN9,SEASON_WINTER9};
struct __attribute__((packed)) GameDate9 {Season9 season:2;u8 day:5;GameDate9(Season9 s,u8 d):season(s),day(d){}};
struct StatusWord9 {u8 count;GameDate9 date;StatusWord9(u8 c,Season9 s,u8 d):count(c),date(s,d){}};
struct LocationSlots9 {ActorLocation home0,home1,home2,work0,work1,work2,extra0,extra1;LocationSlots9(){
 func_080A11D8(&home0,0);func_080A11D8(&home1,1);func_080A11D8(&home2,2);
 func_080A12C8(&work0,0);func_080A12C8(&work1,1);func_080A12C8(&work2,2);
 func_080A13C4(&extra0);func_080A1424(&extra1);
}};
// Consumers compare low4 tag and bytes1/2; copy all8 bytes by value.
struct TaskRecord9 {u32 kind:4,payload:28;u32 extra;TaskRecord9(){kind=0;}};
typedef char LeadingSize9[sizeof(LeadingNpc9)==40?1:-1];
typedef char StatusSize9[sizeof(StatusWord9)==4?1:-1];
typedef char TaskSize9[sizeof(TaskRecord9)==8?1:-1];
typedef char OtherSizes9[sizeof(NpcECC)==24&&sizeof(NpcEB7)==24&&sizeof(NpcEEB)==24?1:-1];
struct Residents9 {
 HeaderWord9 header;LeadingNpc9 named;StatusWord9 status;LocationSlots9 locations;
 Npc member70;
 Npc member84;
 Bachelorette member98;
 Npc memberB0;
 Npc memberC4;
 NpcECC memberD8;
 Npc memberF0;
 Npc member104;
 Npc member118;
 Npc member12C;
 Npc member140;
 Bachelorette member154;
 Npc member16C;
 Npc member180;
 Npc member194;
 Npc member1A8;
 Npc member1BC;
 Npc member1D0;
 Bachelorette member1E4;
 Npc member1FC;
 Bachelorette member210;
 Npc member228;
 Npc member23C;
 Npc member250;
 Bachelorette member264;
 Npc member27C;
 NpcEB7 member290;
 Npc member2A8;
 Npc member2BC;
 Npc member2D0;
 Bachelorette member2E4;
 Npc member2FC;
 NpcEEB member310;
 Npc member328;
 HarvestSprite member33C;
 HarvestSprite member360;
 HarvestSprite member384;
 HarvestSprite member3A8;
 HarvestSprite member3CC;
 HarvestSprite member3F0;
 HarvestSprite member414;
 TaskRecord9 tasks[7];u32 word470;u8 byte474;Residents9();
};
typedef char Offset70[((u32)&((Residents9*)0)->member70)==0x70?1:-1];
typedef char Offset84[((u32)&((Residents9*)0)->member84)==0x84?1:-1];
typedef char Offset98[((u32)&((Residents9*)0)->member98)==0x98?1:-1];
typedef char OffsetB0[((u32)&((Residents9*)0)->memberB0)==0xB0?1:-1];
typedef char OffsetC4[((u32)&((Residents9*)0)->memberC4)==0xC4?1:-1];
typedef char OffsetD8[((u32)&((Residents9*)0)->memberD8)==0xD8?1:-1];
typedef char OffsetF0[((u32)&((Residents9*)0)->memberF0)==0xF0?1:-1];
typedef char Offset104[((u32)&((Residents9*)0)->member104)==0x104?1:-1];
typedef char Offset118[((u32)&((Residents9*)0)->member118)==0x118?1:-1];
typedef char Offset12C[((u32)&((Residents9*)0)->member12C)==0x12C?1:-1];
typedef char Offset140[((u32)&((Residents9*)0)->member140)==0x140?1:-1];
typedef char Offset154[((u32)&((Residents9*)0)->member154)==0x154?1:-1];
typedef char Offset16C[((u32)&((Residents9*)0)->member16C)==0x16C?1:-1];
typedef char Offset180[((u32)&((Residents9*)0)->member180)==0x180?1:-1];
typedef char Offset194[((u32)&((Residents9*)0)->member194)==0x194?1:-1];
typedef char Offset1A8[((u32)&((Residents9*)0)->member1A8)==0x1A8?1:-1];
typedef char Offset1BC[((u32)&((Residents9*)0)->member1BC)==0x1BC?1:-1];
typedef char Offset1D0[((u32)&((Residents9*)0)->member1D0)==0x1D0?1:-1];
typedef char Offset1E4[((u32)&((Residents9*)0)->member1E4)==0x1E4?1:-1];
typedef char Offset1FC[((u32)&((Residents9*)0)->member1FC)==0x1FC?1:-1];
typedef char Offset210[((u32)&((Residents9*)0)->member210)==0x210?1:-1];
typedef char Offset228[((u32)&((Residents9*)0)->member228)==0x228?1:-1];
typedef char Offset23C[((u32)&((Residents9*)0)->member23C)==0x23C?1:-1];
typedef char Offset250[((u32)&((Residents9*)0)->member250)==0x250?1:-1];
typedef char Offset264[((u32)&((Residents9*)0)->member264)==0x264?1:-1];
typedef char Offset27C[((u32)&((Residents9*)0)->member27C)==0x27C?1:-1];
typedef char Offset290[((u32)&((Residents9*)0)->member290)==0x290?1:-1];
typedef char Offset2A8[((u32)&((Residents9*)0)->member2A8)==0x2A8?1:-1];
typedef char Offset2BC[((u32)&((Residents9*)0)->member2BC)==0x2BC?1:-1];
typedef char Offset2D0[((u32)&((Residents9*)0)->member2D0)==0x2D0?1:-1];
typedef char Offset2E4[((u32)&((Residents9*)0)->member2E4)==0x2E4?1:-1];
typedef char Offset2FC[((u32)&((Residents9*)0)->member2FC)==0x2FC?1:-1];
typedef char Offset310[((u32)&((Residents9*)0)->member310)==0x310?1:-1];
typedef char Offset328[((u32)&((Residents9*)0)->member328)==0x328?1:-1];
typedef char Offset33C[((u32)&((Residents9*)0)->member33C)==0x33C?1:-1];
typedef char Offset360[((u32)&((Residents9*)0)->member360)==0x360?1:-1];
typedef char Offset384[((u32)&((Residents9*)0)->member384)==0x384?1:-1];
typedef char Offset3A8[((u32)&((Residents9*)0)->member3A8)==0x3A8?1:-1];
typedef char Offset3CC[((u32)&((Residents9*)0)->member3CC)==0x3CC?1:-1];
typedef char Offset3F0[((u32)&((Residents9*)0)->member3F0)==0x3F0?1:-1];
typedef char Offset414[((u32)&((Residents9*)0)->member414)==0x414?1:-1];
typedef char LocationsOffset9[((u32)&((Residents9*)0)->locations)==0x30?1:-1];
typedef char TasksOffset9[((u32)&((Residents9*)0)->tasks)==0x438?1:-1];
typedef char WordOffset9[((u32)&((Residents9*)0)->word470)==0x470?1:-1];
typedef char ByteOffset9[((u32)&((Residents9*)0)->byte474)==0x474?1:-1];
static inline ActorLocation NoLocation9(){return ActorLocation(Location(0x234,0,0),0);}
Residents9::Residents9():
status(0,SEASON_SPRING9,0),
member70(NoLocation9()),
member84(NoLocation9()),
member98(NoLocation9()),
memberB0(NoLocation9()),
memberC4(NoLocation9()),
memberD8(NoLocation9()),
memberF0(NoLocation9()),
member104(NoLocation9()),
member118(NoLocation9()),
member12C(NoLocation9()),
member140(NoLocation9()),
member154(NoLocation9()),
member16C(NoLocation9()),
member180(NoLocation9()),
member194(NoLocation9()),
member1A8(NoLocation9()),
member1BC(NoLocation9()),
member1D0(NoLocation9()),
member1E4(NoLocation9()),
member1FC(NoLocation9()),
member210(NoLocation9()),
member228(NoLocation9()),
member23C(NoLocation9()),
member250(NoLocation9()),
member264(NoLocation9()),
member27C(NoLocation9()),
member290(NoLocation9()),
member2A8(NoLocation9()),
member2BC(NoLocation9()),
member2D0(NoLocation9()),
member2E4(NoLocation9()),
member2FC(NoLocation9()),
member310(NoLocation9()),
member328(NoLocation9()),
member33C(NoLocation9()),
member360(NoLocation9()),
member384(NoLocation9()),
member3A8(NoLocation9()),
member3CC(NoLocation9()),
member3F0(NoLocation9()),
member414(NoLocation9()) {word470=0;byte474=0;}
extern "C" Residents9*func_0809E920() __attribute__((alias("__10Residents9")));
extern "C" {
void*__3NpcRC13ActorLocation() __attribute__((alias("func_0809DD0C")));
void*__12BacheloretteRC13ActorLocation() __attribute__((alias("func_0809DE90")));
void*__13HarvestSpriteRC13ActorLocation() __attribute__((alias("func_0809E060")));
void*__6NpcECCRC13ActorLocation() __attribute__((alias("func_0809E6C8")));
void*__6NpcEB7RC13ActorLocation() __attribute__((alias("func_0809E584")));
void*__6NpcEEBRC13ActorLocation() __attribute__((alias("func_0809E8C4")));
void*__11LeadingNpc9() __attribute__((alias("func_0809E3F0")));
}
