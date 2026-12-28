#define HarvestSpriteActor_TryAssignTaskTarget func_08033FF4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void sub_0801FEA8(void*,void*);void func_08032E88(void*,i32,i32,void*,i32,i32);i32 func_0809E094(i32);void func_0809E21C(void*,void*);void func_0809E3C0(void*,i32,void*);i32 HarvestSpriteActor_TryAssignTaskTarget(u8*p){u8 out[8];i32 pos[2];u32 x;i32 base,v,result;u8*flag;flag=p+65;if(*flag){result=0;}else{base=*(i32*)p;sub_0801FEA8(pos,p);v=func_0809E094(*(i32*)(p+52));func_08032E88(out,*(i32*)(p+60),base,pos,v,*(i32*)(p+56));if((out[0]<<28)==0){*flag=1;result=0;}else{func_0809E3C0(*(void**)(p+56),p[48],out);x&=0xFFFF0000;func_0809E21C(*(void**)(p+52),&x);result=1;}}return result;}
