#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0809BB7C(u8 *p){u32 i=0;u32 zero=0;u8 *q=p;do{q[0]=zero;q[12]=zero;q[6]=zero;q++;i++;}while(i<=5);return p;}
