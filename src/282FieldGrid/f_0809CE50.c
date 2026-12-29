#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809D30C(u8 *p,i32 x,i32 y);
i32 func_0809D438(void *,u32,i32);
i32 func_0809D3EC(u8 *p,i32 x,i32 y,i32 a);
u32 func_0809D1D4(void *unused,u32 n);
i32 func_0809CE50(void *unused,u32 n){
i32 result=0;u32 threshold;
if(n){if(n<=9)return 1;if(n<=99){result=2;for(threshold=20;threshold<=99&&n>=threshold;threshold+=20)result++;}
else if(n==100)return 7;
else if(n<=249){result=8;for(threshold=130;threshold<=249&&n>=threshold;threshold+=30)result++;}
else {result=14;if(n<=254)result=13;}}
return result;}
