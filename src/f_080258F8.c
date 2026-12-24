/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D30D0(void*,void*,i32,void*); void *func_080D30C8(void*,void*);
void __4ToolUi(void*,i32); void func_08026FA0(void*,void*);
void __4FoodUi(void*,i32); void __7ArticleUi(void*,i32);
static inline u32 AppendItemByte(u32 a,u8*b,u32 n){return ((u32)*b<<n)|a;} void __12RucksackItemG4Food(void*,u32); void func_0800F020(void*,u32);
i32 func_080D099C(void); void func_080274B0(void*,i32);
u8 SoundManager_Unresolved_08008CD8(void*);void SoundManager_PlaySongById(void*,i32);
static __inline__ void *FindPlayableSound(void ***range){void **first,**last;first=range[0];last=range[1];while(first!=last){if(!SoundManager_Unresolved_08008CD8(*first))return *first;first++;}return last[-1];}
/* Dispatches reward commands that equip tools, grant items, and trigger sounds. */
void func_080258F8(u8 *controller,u32 command){
 struct {u32 record;struct {u32 a:8;u32 b:8;u32 c:8;} __attribute__((packed)) triple;u8 pad;u8 items[30];} reward;
 u8 *inventory,*itemData; void **firstEntry,**lastEntry; void *sound; u32 *methods;
 switch(command) {
 case 0:case 1:default: controller[60]=0;break;
 case 3: func_080D30C8(controller,(void*)(*(u32**)(controller+20))[32]);break;
 case 4: __4ToolUi(&reward.items[0],5);func_08026FA0(controller,&reward.items[0]);break;
case 5: __4ToolUi(&reward.items[1],13);func_08026FA0(controller,&reward.items[1]);break;
case 6: __4ToolUi(&reward.items[2],21);func_08026FA0(controller,&reward.items[2]);break;
case 7: __4ToolUi(&reward.items[3],29);func_08026FA0(controller,&reward.items[3]);break;
case 8: __4ToolUi(&reward.items[4],37);func_08026FA0(controller,&reward.items[4]);break;
case 9: __4ToolUi(&reward.items[5],45);func_08026FA0(controller,&reward.items[5]);break;
case 10: __4ToolUi(&reward.items[6],77);func_08026FA0(controller,&reward.items[6]);{void ***soundRange;soundRange=(void***)func_080D30C8(*(void**)controller,(void*)(**(u32***)controller)[83]);sound=FindPlayableSound(soundRange);}
SoundManager_PlaySongById(sound,182);break;
case 2: func_080274B0(controller,func_080D099C()%16+5);break;
case 11: inventory=*(u8**)(controller+20);itemData=(u8*)&reward.triple;__4FoodUi(itemData,54);{u32 v;v=*(u8*)itemData;v=AppendItemByte(v,(u8*)&reward.triple+1,8);v=AppendItemByte(v,(u8*)&reward.triple+2,16);__12RucksackItemG4Food(&reward.record,v);}func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 12: inventory=*(u8**)(controller+20);itemData=&reward.items[7];__7ArticleUi(itemData,17);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 13: inventory=*(u8**)(controller+20);itemData=&reward.items[8];__7ArticleUi(itemData,18);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 14: inventory=*(u8**)(controller+20);itemData=&reward.items[9];__7ArticleUi(itemData,19);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 15: inventory=*(u8**)(controller+20);itemData=&reward.items[10];__7ArticleUi(itemData,20);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 16: inventory=*(u8**)(controller+20);itemData=&reward.items[11];__7ArticleUi(itemData,21);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 17: inventory=*(u8**)(controller+20);itemData=&reward.items[12];__7ArticleUi(itemData,22);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 18: inventory=*(u8**)(controller+20);itemData=&reward.items[13];__7ArticleUi(itemData,23);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 19: inventory=*(u8**)(controller+20);itemData=&reward.items[14];__7ArticleUi(itemData,24);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 20: inventory=*(u8**)(controller+20);itemData=&reward.items[15];__7ArticleUi(itemData,25);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 21: inventory=*(u8**)(controller+20);itemData=&reward.items[16];__7ArticleUi(itemData,26);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 22: inventory=*(u8**)(controller+20);itemData=&reward.items[17];__7ArticleUi(itemData,27);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 23: inventory=*(u8**)(controller+20);itemData=&reward.items[18];__7ArticleUi(itemData,28);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 24: inventory=*(u8**)(controller+20);itemData=&reward.items[19];__7ArticleUi(itemData,29);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 25: inventory=*(u8**)(controller+20);itemData=&reward.items[20];__7ArticleUi(itemData,30);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 26: inventory=*(u8**)(controller+20);itemData=&reward.items[21];__7ArticleUi(itemData,31);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 27: inventory=*(u8**)(controller+20);itemData=&reward.items[22];__7ArticleUi(itemData,32);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 28: inventory=*(u8**)(controller+20);itemData=&reward.items[23];__7ArticleUi(itemData,33);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 29: inventory=*(u8**)(controller+20);itemData=&reward.items[24];__7ArticleUi(itemData,34);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 30: inventory=*(u8**)(controller+20);itemData=&reward.items[25];__7ArticleUi(itemData,35);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 31: inventory=*(u8**)(controller+20);itemData=&reward.items[26];__7ArticleUi(itemData,36);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 32: inventory=*(u8**)(controller+20);itemData=&reward.items[27];__7ArticleUi(itemData,37);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 33: inventory=*(u8**)(controller+20);itemData=&reward.items[28];__7ArticleUi(itemData,38);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
case 34: inventory=*(u8**)(controller+20);itemData=&reward.items[29];__7ArticleUi(itemData,51);func_0800F020(&reward.record,*itemData);func_080D30D0(controller,&reward.record,0,*(void**)(inventory+92));break;
}}
