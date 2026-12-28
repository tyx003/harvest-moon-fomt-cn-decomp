#include "prelude.h"
#define EntitySpriteController_ClearAuxiliaryAnimationMode func_08032838
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805E5D8(void*);
i32 func_080D30C8(void*,i32);
void func_08032250(void*,i32,i32,i32,i32,i32,i32,u8);
extern u8 D_080E5CA4[];
void func_080327EC(u8*p);
typedef struct {u8 pad[16];void*q;u8 pad2[16];u16 n,max;} Obj32A;
void func_080327C4(Obj32A*p);
void EntitySpriteController_ClearAuxiliaryAnimationMode(u8*p){u32 v,mask;p+=138;v=*p;mask=-4;mask &=v;*(volatile u8*)p=mask;}
void *func_08032794(void*p,i32 a);
