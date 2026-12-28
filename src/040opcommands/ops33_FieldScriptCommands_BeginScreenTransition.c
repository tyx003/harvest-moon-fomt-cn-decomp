/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops33_BeginScreenTransition func_0801284C
#include "prelude.h"

typedef struct __attribute__((packed)) {u8 v;} Flag129;
extern void StopSoundEffect(void*,i16,i32,i32);
extern void StartSoundEffect(void*,i16,i32,i32);
void FieldScriptCommands_ops33_BeginScreenTransition(u8 *obj,u32 kind,i32 mode,u8 f,Flag129 a4){
u8 a=a4.v;u8 *o=*(u8**)(obj+4);i32 value,flag,color;u16 h;u8 *q;u8 z;
switch(kind){case 0:value=2;flag=0;break;case 1:value=1;flag=0;break;case 2:value=2;flag=1;break;case 3:value=1;flag=1;break;case 4:value=0;flag=1;break;default:return;}
switch(mode){case 0:color=0x1112;break;case 1:color=0x889;break;case 2:color=0x444;break;default:return;}
if(f){StopSoundEffect(*(void**)(o+0xA0),color,value,flag);q=o+0x9C;*(u32*)q=0x12;q+=0x4C;*q=0;z=0;if(value==2)z=1;o[0xE9]=z;}
else{if(a){void *p=*(void**)(o+0xA8);(*(void(**)(void*))(*(u32*)p+0xB8))(p);}
StartSoundEffect(*(void**)(o+0xA0),color,value,flag);*(u32*)(o+0x9C)=0x13;o[0xE8]=f;z=0;if(value==2)z=1;o[0xE9]=z;
h=*(u16*)(o+0x10);h|=0xE00;*(u16*)(o+0x10)=h;
if(value==1)*(u16*)(o+0x60)|=0x80;else *(u16*)(o+0x60)|=0xC0;}}
