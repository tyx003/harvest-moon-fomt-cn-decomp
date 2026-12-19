#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0805A3B0 (matched), with its names changed by decomp.wtf */
i32 func_0805DCAC(i32,i32,i32,i32,i32);
i32 func_080D0680(i32,i32);
void func_0805DC04(i32 obj,i32 x,i32 y,i32 style,i32 value,i32 places,i32 suffix){
 i32 power,digit,started;
 power=places;
 if(power>1){
 power--; digit=10;
 while(power>1){digit*=10;power--;}
 power=digit;
 }else power=1;
 started=0;
 while(power>0){
 if(power==1)started=1;
 digit=func_080D0680(value,power);
 if(digit!=0 || started!=0){func_0805DCAC(obj,x,y,digit,style);started=1;}
 x+=16;
 value-=digit*power;
 power=func_080D0680(power,10);
 }
 if(suffix!=0)func_0805DCAC(obj,x,y,suffix,style);
}
