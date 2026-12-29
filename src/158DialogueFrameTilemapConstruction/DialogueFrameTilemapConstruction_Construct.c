#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E6CA8[];
typedef struct {u32 a,b,vt;u32 x:5;u32 y:10;u32 z:4;u32 w:4;} ObjEF8;
ObjEF8 *func_08050C70(ObjEF8*p,i32 a,i32 b,i32 c,i32 d){p->a=0;p->b=0;p->vt=(u32)D_080E6CA8;p->x=a;p->y=b;p->z=c;p->w=d;return p;}
