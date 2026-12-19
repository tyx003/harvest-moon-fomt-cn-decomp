#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E6D10[];
typedef struct {i32 pad0,pad1;u32 vt;i32 a,b;u16 f:14;u8 i:1;u8 j:1;} Obj12EC;
typedef struct __attribute__((packed)) {u8 v;} BA;Obj12EC *func_08051064(Obj12EC*obj,i32 a,i32 b,i32 c,BA d){obj->pad0=0;obj->pad1=0;obj->vt=(u32)D_080E6D10;obj->a=a;obj->b=b;obj->f=c;obj->i=0;obj->j=d.v;return obj;}
