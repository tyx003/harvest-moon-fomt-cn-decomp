#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0803BC44(void*,i32,i32,i32);i32 func_0803C58C(void*,i32,i32,i32,i32);i32 func_080D30C8(void*,i32);
static inline i32 finish3(u8*o,i32 a,i32 c,i32 result){i32 x;if(result==3){x=func_080D30C8(o,*(i32*)(*(u8**)(o+4)+28));func_0803C58C(o+8,x,func_080D30C8(o,*(i32*)(*(u8**)(o+4)+32)),a,c);}return result;}
i32 func_0803D14C(u8*o,i32 a,i32 b,i32 c,i32 d){return finish3(o,a,c,func_0803BC44(o,b,c,d));}
