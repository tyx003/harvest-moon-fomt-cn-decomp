/* HMcn semantic names: generated ABI aliases */
#define InputManager_InitFromValue func_08009184
#define InputManager_ConstructDefault func_080091F0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *InputManager_InitFromValue(void *object);
void *InputManager_ConstructDefault(void *arg0){volatile i32 dead;u16 t;i32 z;u16*p;u16*end;InputManager_InitFromValue(arg0);t=*(u16*)((u8*)arg0+4);z=0;*(u16*)((u8*)arg0+8)=t;*(u16*)((u8*)arg0+10)=30;*(u16*)((u8*)arg0+12)=4;dead=z;p=(u16*)((u8*)arg0+14);end=(u16*)((u8*)arg0+34);while(p!=end){*p=0;p++;}return arg0;}
