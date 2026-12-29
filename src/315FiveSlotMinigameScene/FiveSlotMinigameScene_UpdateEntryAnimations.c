/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

/* Advances five animated entries through entry, waiting, and exit phases and plays their sound cues. */
typedef struct {u8 pad[0x848];u32 phase[5],a[5],b[5];u8 pad884[0x5D];u8 screenPosition[5];u16 phaseDuration[5],phaseTimer[5];u16 pad8FA;u16 waitTimer[5];u8 pad906[6];u8 eventsCompleted,exitsCompleted;u8 pad90E[7];u8 rerollDuration[5],needsStateUpdate[5],needsSpriteUpdate[5],eventPending[5];} FiveEntryAnimation;
u16 func_080D099C(void);
void SoundManager_PlaySongById(void *,i32);
static inline i32 RandomBelow(i32 n) {return (u16)func_080D099C()*n>>16;}
void func_080B30E8(FiveEntryAnimation *scene) {
i32 entry;
for(entry=0;entry<5;entry++) {
if(scene->rerollDuration[entry]) {i32 delay;u32 zero;delay=RandomBelow(180);zero=0;scene->phaseDuration[entry]=delay+180+zero;scene->rerollDuration[entry]=zero;}
switch(scene->phase[entry]) {
case 3:
if(scene->screenPosition[entry]>112) scene->screenPosition[entry]--;
if(scene->screenPosition[entry]==112) {
scene->phase[entry]=1;scene->a[entry]=2;scene->rerollDuration[entry]=1;scene->phaseTimer[entry]=0;scene->needsStateUpdate[entry]=1;scene->needsSpriteUpdate[entry]=1;
}break;
case 4:
scene->screenPosition[entry]++;
if(scene->screenPosition[entry]==168) {
scene->phase[entry]=5;scene->a[entry]=1;scene->exitsCompleted++;scene->needsStateUpdate[entry]=1;scene->needsSpriteUpdate[entry]=1;SoundManager_PlaySongById((u8 *)scene+0x814,199);
}break;
case 6:
scene->waitTimer[entry]++;
if(scene->waitTimer[entry]==300) {scene->waitTimer[entry]=0;scene->phase[entry]=3;scene->needsStateUpdate[entry]=1;}break;
case 1:
scene->phaseTimer[entry]++;
if(scene->phaseTimer[entry]==(scene->phaseDuration[entry]>>1)) {scene->phaseTimer[entry]=0;scene->phase[entry]=2;scene->b[entry]=1;scene->needsStateUpdate[entry]=1;}
if(scene->eventPending[entry]) {scene->eventsCompleted++;scene->eventPending[entry]=0;if(scene->eventsCompleted>5) SoundManager_PlaySongById((u8 *)scene+0x81C,188);}
break;
case 2:
scene->phaseTimer[entry]++;
if(scene->phaseTimer[entry]==(scene->phaseDuration[entry]>>1)) {scene->phaseTimer[entry]=0;scene->phase[entry]=4;scene->b[entry]=2;scene->needsStateUpdate[entry]=1;SoundManager_PlaySongById((u8 *)scene+0x814,166);}break;
}
}
}
