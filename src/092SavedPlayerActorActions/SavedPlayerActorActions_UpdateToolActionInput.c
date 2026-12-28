/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_UpdateToolActionInput func_0802DC28
#define SavedPlayerActorActions_AdvanceToolCharge func_0802C69C
#define SavedPlayerActorActions_BeginToolActionKind14 func_0802C5F4
#define SavedPlayerActorActions_BeginToolAction func_0802C074
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 *keyBytes(void *p){return p;}
u8 SoundManager_Unresolved_08008CD8(void*); void SoundManager_PlaySongById(void*,i32);
i32 func_0800DCE8(void*); i32 func_0800DD1C(void*); i32 func_0800DD8C(void*);
i32 func_0800F1E4(void*); void func_0800F1EC(void*,void*); u8 func_0800F368(void*); void func_0800F370(void*);
void func_08025564(void*,i32); void func_080255CC(void*,i32); void func_080257D4(void*,i32); void func_0802A56C(void*);
typedef struct {void **first, **last;} MusicPlayerRange;
static inline void *findMusicPlayer(u8 *player) { MusicPlayerRange *range; void **it, **end; void *root; root=*(void**)player; range=((MusicPlayerRange *(*)(void*))(*(void **)(*(u8**)root+0x14c)))(root); it=range->first; end=range->last; while(it!=end) {if(!SoundManager_Unresolved_08008CD8(*it)) return *it; it++;} return end[-1]; }

void SavedPlayerActorActions_AdvanceToolCharge(void*);void func_08031F2C(void*,i32);void func_08025634(void*);void SavedPlayerActorActions_BeginToolActionKind14(void*);void SavedPlayerActorActions_BeginToolAction(void*);
static inline void *initEvent(u32 *event){u32 *out=event;out[0]=0x3ce;out[1]=0;return out;}
/* Dispatches the player's directional and action inputs, including food use. */
void SavedPlayerActorActions_UpdateToolActionInput(u8 *player,u8 *buttons){
struct {u32 food;u32 keys;u32 event[2];} scratch;
u16 heldButtons;u8 actionPressed;u32 directionBits;u8 actionMask;
heldButtons=0;scratch.keys=0;
if(buttons){heldButtons=*(u16*)buttons;scratch.keys=*(u16*)(buttons+4);}
if(player[0xc3])goto clear;
else if((actionMask=2,actionPressed=heldButtons&actionMask)){
if((u8)func_0800F170(*(u8**)(player+0x38)+0x54))SavedPlayerActorActions_AdvanceToolCharge(player);
directionBits=((scratch.keys<<25)>>31)|((scratch.keys<<24)>>31);{u32 bits;bits=((scratch.keys<<26)>>31);bits|=directionBits;directionBits=((scratch.keys<<27)>>31)|bits;}
if(directionBits){
if(keyBytes(&scratch.keys)[0]&0x20){if(player[0x20]!=2)func_08031F2C(player,2);}
else if(keyBytes(&scratch.keys)[0]&0x10){if(player[0x20]!=3)func_08031F2C(player,3);}
else if(keyBytes(&scratch.keys)[0]&0x40){if(player[0x20]!=1)func_08031F2C(player,1);}
else if(keyBytes(&scratch.keys)[0]&0x80){if(player[0x20]!=0)func_08031F2C(player,0);}
}else if(keyBytes(&scratch.keys)[1]&1)player[0x3c]=0;
else if(keyBytes(&scratch.keys)[0]&1){
void *root;root=*(void**)player;
((void(*)(void*,void*,i32))(*(void**)(*(u8**)root+0x140)))(root,initEvent(scratch.event),0);player[0x3c]=0;
}else if(keyBytes(&scratch.keys)[1]&actionMask){
if((u8)func_0800F170(*(u8**)(player+0x38)+0x54))func_080257D4(player,0);
else if(!func_0800F368(*(u8**)(player+0x38)+0x54)&&!func_0800F1E4(*(u8**)(player+0x38)+0x54)) {
 u8 *callbacks; i32 foodEffectX,foodEffectY; func_0800F1EC(&scratch.food,*(u8**)(player+0x38)+0x54); callbacks=*(u8**)(player+0x14); foodEffectX=func_0800DCE8(&scratch.food); foodEffectY=func_0800DD1C(&scratch.food);
 ((void(*)(void*,i32,i32))(*(void**)(callbacks+0x64)))(player,foodEffectX,foodEffectY);
 if(!func_0800DD8C(&scratch.food)){player[0x3c]=0xf;SoundManager_PlaySongById(findMusicPlayer(player),0x65);} else {player[0x3c]=0x10;SoundManager_PlaySongById(findMusicPlayer(player),0x66);}
 func_0802A56C(player); func_0800F370(*(u8**)(player+0x38)+0x54);
 } else {clear:player[0x3c]=0;}
}
}else{
if(!(u8)func_0800F170(*(u8**)(player+0x38)+0x54))func_08025634(player);
else if(player[0x3f]==15)player[0x3c]=actionPressed;
else if(player[0x3f]==14)SavedPlayerActorActions_BeginToolActionKind14(player);
else SavedPlayerActorActions_BeginToolAction(player);
}
}
