/* HMcn semantic names: generated ABI aliases */
#define SceneAudio_GetWorldBgmSequence func_0801D750
#include "prelude.h"

void *sub_0800C090(void *);
i32 sub_0800BB88(void *);
i32 sub_0800BB90(void *);
i32 GetSeason(void *);
typedef struct StateD9 { u8 pad[10]; u8 hour:5; u8 flags:3; } StateD9;

/* Chooses the world's background music sequence ID from the save state, current map
 * and the record at save+0x1F4.  The save clock starts at hour 6 (save+0x12,
 * StateD9.hour); clock word save+8 == 1 gives 10 and 3/4 give 11.  Map ids
 * 52..563 count as map 2.  On the outdoor maps (0,2,3,8,9,17,18,29,37,43):
 * daytime hours 6..19 use the season (GetSeason at save+0x10) as 1..4,
 * overridden by sub_0800BB90(record) when the record passes sub_0800BB88;
 * night gives 14.  Maps 1,13,35,36 give 12; every other map gives 13 by day
 * and 14 by night. */
i32 SceneAudio_GetWorldBgmSequence(u8 *scene) {
u8 *save; StateD9 *clock; void *record; u32 mapId; i32 clockWord;
save=*(u8**)(scene+0x1038); clock=(StateD9*)(save+8);
clockWord=*(i32*)(save+8);
if(clockWord==1)return 10;
if((u32)(clockWord-3)<=1)return 11;
record=sub_0800C090(save+500);
mapId=((u32(*)(void*))(*(u32*)(*(u8**)scene+20)))(scene);
if(mapId-52<=511)mapId=2;
switch(mapId){
case 0:case 2:case 3:case 8:case 9:case 17:case 18:case 29:case 37:case 43:
if((u8)(clock->hour-6)<=13){
if(record && (u8)sub_0800BB88(record)) return sub_0800BB90(record);
switch(GetSeason((u8*)clock+8)){
case 0: default: return 1; case 1:return 2;case 2:return 3;case 3:return 4;
}
}
goto fail;
case 1:case 13:case 35:case 36:return 12;
default: if((u8)(clock->hour-6)<=13)return 13;return 14;
}
fail:return 14;
}
