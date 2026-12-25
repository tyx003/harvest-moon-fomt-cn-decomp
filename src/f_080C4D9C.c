/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC

extern u8 D_08107ADC[][4];
void SceneContext_UpdateFrame(void*);
u16 *SceneContext_GetDisplayRegs(void*);
u8 *SceneContext_GetTaskQueue(void*);
void SoundManager_PlaySongById(void*,i32);
void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_080C2780(void*);
void func_080C75A0(u32*,void*,u8);
u16 func_080D099C(void);
typedef void (*DialogNotifyFn)(void*,i32);
/* Scene phase 2, board reveal (ModalSceneMain dispatches phases 0-6 by *(scene+0x89C)).
 * Recentres the actor at (120,152), reads this round's {delay, count, finishWait} from
 * D_08107ADC[*(i32*)(scene+0x8B0)], deals the count entries to unique random cells of the
 * 5x5 board (25 cells, cellTaken[] holds used ones), then reveals them one at a time every
 * `delay` frames: song 190 plays, the reveal panel (scene+0x8C5) parks at the cell, the
 * cell's sprite appears after 20 frames. After the last entry it queues dialog message
 * 0x889 into the scene's dialog at +0x544 and hands it to the screen's dialog handler;
 * once the dialog reports finished (word0 == 0) the scene advances to phase 3. */
void func_080C4D9C(u8 *scene) {
u8 cellTaken[25];
u16 dispValue;u32 cellPos1,cellPos2;
i32 record;i32 timer,wait,delay,count,finishWait,i,j,n,next,state,busy;
u8 *q,*nextEntry,*cfg,*handler;
u16 *out;
scene[0x8B4]=120;scene[0x8B5]=152;*(i32*)(scene+0x8BC)=2;scene[0x8C4]=1;
timer=0;wait=0;
{u32 table,roundIndex;table=(u32)D_08107ADC;roundIndex=*(i32*)(scene+0x8b0);roundIndex*=4;cfg=(u8*)(roundIndex+table);}
delay=cfg[0];count=cfg[1];finishWait=cfg[2];
out=&dispValue;
for(i=0;i<25;i++){scene[0x904+i*4]=0;scene[0x905+i*4]=0;}n=count-1;
for(i=0;i<15;i++){scene[0x8C8+i*4]=0;scene[0x8C9+i*4]=0;}for(i=0;i<25;i++)cellTaken[i]=0;
{u8 *q;i=0;if(i<count){q=scene+0x8CA;do{u16 range;range=25-i;*q=((u32)func_080D099C()*range)>>16;q+=4;i++;}while(i<count);}
}cellTaken[scene[0x8CA]]=1;
for(i=0;i<n;i=next) {
do{do{do{do{next=i+1;}while(0);}while(0);}while(0);}while(0);nextEntry=scene+next*4;j=nextEntry[0x8CA];nextEntry[0x8CA]=255;
while(j>=0) {nextEntry[0x8CA]++;if(!cellTaken[nextEntry[0x8CA]])j--;}
{u8*e;do{do{do{do{e=scene+next*4;}while(0);}while(0);}while(0);}while(0);cellTaken[e[0x8CA]]=1;}
}
if(count<=14){u8*e=scene+count*4;e[0x8C8]=1;}
{u16 *dest;dest=SceneContext_GetDisplayRegs(scene);*out=0x1640;*dest=0x1640;}
func_080C2780(scene);
record=0;
while(*(i32*)(scene+0x89C)==2) {
SceneContext_UpdateFrame(scene);
state=*(i32*)(scene+0x8A0);
switch(state) {
case 0:
if(timer==0) {
if(scene[record*4+0x8C8]) {*(i32*)(scene+0x8A0)=1;break;}
scene[0x8C5]=1;SoundManager_PlaySongById(scene+0x818,190);
func_080C75A0(&cellPos1,scene,scene[record*4+0x8CA]);{u8 v=cellPos1+8;scene[0x97D]=v;}
func_080C75A0(&cellPos2,scene,scene[record*4+0x8CA]);{u8 v=(cellPos2>>8)+24;scene[0x97E]=v;}
} else if(timer==20) {u8*e=scene+scene[record*4+0x8CA]*4;e[0x904]=1;}
else if(timer==delay) {timer=-1;scene[0x8C5]=state;record++;}
timer++;break;
case 1:
if(wait==finishWait) {
*(i32*)(scene+0x8A0)=2;
q=*(u8**)(scene+0x544);busy=*(i32*)q;
if(((-busy)|busy)>=0) {
ScreenFade_StartTowardFull(q+12,0x889,1,1);
handler=SceneContext_GetTaskQueue(scene);
((DialogNotifyFn)*(void**)(*(u8**)(handler+8)+16))(handler,*(i32*)(scene+0x544));
}
}
wait++;break;
case 2:
busy=**(i32**)(scene+0x544);
if(((u32)((-busy)|busy)>>31)==0) {*(i32*)(scene+0x8A0)=0;*(i32*)(scene+0x89C)=3;}
break;
}
func_080C2780(scene);
}
}
