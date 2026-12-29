#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a[4];} EPair;
EPair *func_0800E904(EPair*,i32);
i32 func_0809CE50(i32,i32); i32 func_0809CEA8(i32,i32); i32 func_0809D1D4(i32,i32); i32 func_0809D210(i32,i32);
extern u8 D_0810362C[],D_08103768[],D_08103A8C[],D_08103B00[];
extern u32 D_08103604[],D_08103730[],D_08103A78[],D_08103AD8[];
void func_0809DBEC(i32 arg0,i32 arg1,i32 arg2){
EPair first,second; u8 *tab; i32 idx,n,temp;
func_0800E904(&first,arg2+0x1BD8);
if((i32)((u32)first.a[0]<<22)>0x4CC00000){
temp=(i32)&second; func_0800E904((EPair*)temp,arg2+0x1BD8);
temp=(((u32)second.a[0]<<22)>>22)-0x134;
{ i32 i; u32 *offs; u8 *src; n=func_0809D1D4(arg0,temp); tab=D_0810362C; src=tab+n*10; offs=D_08103604;
for(i=4;i>=0;i--) *(u8*)(arg1+*offs++)=*src++; }
{ i32 i; u32 *offs; u8 *src; n=func_0809D210(arg0,temp); tab=D_08103768; src=tab+n*14; offs=D_08103730;
for(i=9;i>=0;i--) *(u8*)(arg1+*offs++)=*src++; }
}else{
temp=(i32)&second; func_0800E904((EPair*)temp,arg2+0x1BD8);
temp=(((u32)second.a[0]<<22)>>22)-0x34;
{ i32 i; u32 *offs; u8 *src; n=func_0809CE50(arg0,temp); tab=D_08103A8C; src=tab+n*5; offs=D_08103A78;
for(i=9;i>=0;i--) *(u8*)(arg1+*offs++)=*src++; }
{ i32 i; u32 *offs; u8 *src; n=func_0809CEA8(arg0,temp); tab=D_08103B00; src=tab+n*10; offs=D_08103AD8;
for(i=13;i>=0;i--) *(u8*)(arg1+*offs++)=*src++; }
}}
