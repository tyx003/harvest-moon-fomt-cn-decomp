#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 lo:4;u8 hi:4;} Cell;
i32 func_0809D2DC(i32 *); i32 func_0809D2F0(i32 *); i32 func_0809D438(u8 *,i32,i32);
i32 func_0809D320(u8 *base,i32 col,i32 row,i32 arg3) {
i32 result=0; u8 *p=base+(col*2+row*56);
if ((p[4]<<28)==0) {
i32 i,j;
result=func_0809D438(base,p[5]>>2,arg3);
if(result==1) {
((Cell *)(p+4))->lo=2;
result=0;i=0;
while(i<func_0809D2F0((i32 *)base)) { j=0; while(j<func_0809D2DC((i32 *)base)) { u8 *q=base+(j*2+i*56); if((q[5]>>2)==1)q[5]&=3;j++;}i++;}
} else {((Cell *)(p+4))->lo=1;}
{u8 *q=base; q+=col*2+row*56; q[5]&=3;}
} return result;
}
