#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809A490(u8 *p,u16 id){i32 result=0;u32 off;u8 *q;switch(id){case 155:off=0xA00;break;case 156:off=0xA01;break;case 157:off=0xA02;break;case 158:off=0xA03;break;case 159:off=0xA04;break;case 160:off=0xA05;break;default:goto end;}q=p+off;if(*q==0){*q=1;result=1;}end:return result;}
