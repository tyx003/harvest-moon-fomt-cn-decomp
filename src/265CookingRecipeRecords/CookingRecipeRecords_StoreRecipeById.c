#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0809A3F8(void *arg0, void *arg1) {
u8 *cur=arg0; i32 i=0; u8 n=cur[0xA06];
if(i<n) { u16 key=*(u16*)arg1; u32 mask=0xFFFFF000; u16 *src=(u16*)((u8*)arg1+2); u8 *countp=(u8*)arg0+0xA06;
do { if(*(u16*)cur==key) {cur[19]|=16;
{u32 lo=(((u32)*(u16*)((u8*)arg1+18)<<20)>>20); u16 hi=mask & *(u16*)(cur+18); hi |= lo; *(u16*)(cur+18)=hi;}
{u16 *cursor=src; u16 *dst=(u16*)(cur+2); i32 j=7; do {*dst=*cursor;cursor++;dst++;j--;}while(j>=0);} return;
}cur+=20;i++;}while(i<*countp);}}
