#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_080D05AC(void *, i32);
void func_080D2F04(void *, void *, i32);
void func_0804E7F0(u32, i32, u32, u32, u32 *);
u32 func_0804E2D4(u32 arg0, i32 arg1, u32 arg2, u32 arg3, i32 arg4) {
u32 sp4[8],sp24[8],sp44[8],sp64[8]; u32 w; u16 h; u32 sp84; i32 sp88; i32 temp_r6,temp_r7,temp_r8,third; i32 var_r1,var_r1_2,var_r2; u32 temp_r0,temp_r2,temp_r4,temp_r5;
temp_r0=func_080D05AC(sp4,arg4);
if((u32)(temp_r0-1)<=1U){
temp_r4=arg2>>3; sp84=temp_r4; temp_r2=arg3>>3; w=(u16)arg0; h=arg0>>16;
if(temp_r4<w&&temp_r2<h){
var_r1=0; if(!(arg2&7))var_r1=1;
if(var_r1!=0){
var_r1_2=0; if(!(arg3&7))var_r1_2=1;
if(var_r1_2!=0){
sp88=0; if((u32)(temp_r4+1)<w)sp88=1;
var_r2=0; temp_r5=temp_r2+1; if(temp_r5<h)var_r2=1;
temp_r6=((w*temp_r2+temp_r4)<<5)+arg1; func_080D2F04(sp4,(void*)temp_r6,8);
if(var_r2!=0){temp_r7=((w*temp_r5+temp_r4)<<5)+arg1;func_080D2F04(sp44,(void*)temp_r7,8);}
if(sp88!=0&&temp_r0>1U){third=temp_r6+0x20;func_080D2F04(sp24,(void*)third,8);
if(var_r2!=0){temp_r8=(sp84+w*temp_r5);temp_r8=(temp_r8<<5)+arg1;temp_r8+=0x20;func_080D2F04(sp64,(void*)temp_r8,8);}}
}else goto block_19;
}else{block_19:func_0804E7F0(arg0,arg1,arg2,arg3,sp4);}
}return temp_r0;}return 0U;}
