#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 *func_080D323C(u8 *dest,u32 value,u32 len) {
u8 *p=dest;
if(len>3&&!((u32)dest&3)){
u8 *q=dest; u32 w;
value&=255;w=value;w=(w<<8)|w;w=(w<<16)|w;
while(len>15){*(u32*)q=w;q+=4;*(u32*)q=w;q+=4;*(u32*)q=w;q+=4;*(u32*)q=w;q+=4;len-=16;}
while(len>3){*(u32*)q=w;q+=4;len-=4;}p=q;}
while((i32)len-- != 0){*p++=value;}
return dest;}
