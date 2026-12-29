#include "prelude.h"
#undef EC

typedef struct {u16 id:10;u16 rest:6;} __attribute__((packed,aligned(2))) ItemIdBits;
typedef struct {u8 pad[58];u8 a:5;u8 b:2;u8 c:1;u8 d:3;u8 e:2;u8 f:3;} NpcAvailabilityBits;
void func_0809DDC4(void*,i32);void func_0809DF20(void*,i32);void *func_080A00E8(void*,u32);void *func_080A02B0(void*,u32);
static inline i32 IsNpcEligibleForPenalty(u32 i,u8*p){i32 ok=1;u32 v;switch(i){case 34:v=((NpcAvailabilityBits*)p)->e;goto check;case 33:v=((NpcAvailabilityBits*)p)->b;check:if(v!=2)return 0;break;case 32:ok=0;break;}return ok;}
/* Applies item-specific relationship penalties to affected NPCs. */
void func_080A0EBC(u8 *npcRoster,ItemIdBits *item,u8 *gameState){
u32 npcId;void *npc;
switch(item->id){
case 0:case 1:case 3:case 4:case 5:case 6:case 7:case 8:
for(npcId=1;npcId<=42;npcId++){
if(IsNpcEligibleForPenalty(npcId,gameState)){npc=func_080A00E8(npcRoster,npcId);if(npc)func_0809DDC4(npc,1);}
switch(npcId){case 3:case 12:case 19:case 21:case 25:case 31:func_0809DF20(func_080A02B0(npcRoster,npcId),200);break;}
}break;
case 10:case 11:
func_0809DDC4(npcRoster+112,5);
func_0809DDC4(npcRoster+132,5);
func_0809DDC4(npcRoster+152,5);
func_0809DF20(npcRoster+152,500);
break;
case 12:
func_0809DDC4(npcRoster+552,5);
break;
case 13:
func_0809DDC4(npcRoster+680,5);
break;
case 14:
func_0809DDC4(npcRoster+404,5);
func_0809DDC4(npcRoster+424,5);
func_0809DDC4(npcRoster+528,5);
func_0809DF20(npcRoster+528,500);
break;
case 15:case 16:
func_0809DDC4(npcRoster+444,5);
func_0809DDC4(npcRoster+464,5);
func_0809DDC4(npcRoster+484,5);
func_0809DF20(npcRoster+484,500);
break;
case 19:case 20:
func_0809DDC4(npcRoster+508,5);
func_0809DDC4(npcRoster+528,5);
func_0809DF20(npcRoster+528,500);
break;
case 21:case 22:case 23:
func_0809DDC4(npcRoster+592,5);
func_0809DDC4(npcRoster+612,5);
func_0809DF20(npcRoster+612,500);
break;
case 24:case 25:case 26:case 27:
func_0809DDC4(npcRoster+300,5);
func_0809DDC4(npcRoster+320,5);
func_0809DDC4(npcRoster+340,5);
func_0809DF20(npcRoster+340,500);
break;
case 28:
func_0809DDC4(npcRoster+828,5);
func_0809DDC4(npcRoster+864,5);
func_0809DDC4(npcRoster+900,5);
func_0809DDC4(npcRoster+936,5);
func_0809DDC4(npcRoster+972,5);
func_0809DDC4(npcRoster+1008,5);
func_0809DDC4(npcRoster+1044,5);
break;
case 30:
func_0809DDC4(npcRoster+364,5);
func_0809DDC4(npcRoster+384,5);
break;
case 31:case 32:case 33:case 34:
func_0809DDC4(npcRoster+260,5);
func_0809DDC4(npcRoster+280,5);
break;
case 36:
func_0809DDC4(npcRoster+636,5);
break;
case 38:
func_0809DDC4(npcRoster+216,5);
func_0809DDC4(npcRoster+240,5);
break;
case 40:
func_0809DDC4(npcRoster+656,5);
break;
case 41:case 42:
func_0809DDC4(npcRoster+176,5);
func_0809DDC4(npcRoster+196,5);
break;
}
}
