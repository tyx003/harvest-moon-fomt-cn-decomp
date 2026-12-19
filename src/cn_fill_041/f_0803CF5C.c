#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_084E03EC[];
void func_080D314C(void *, const void *, i32);
void func_080D323C(void *, i32, i32);
i32 func_080D0B86(i32,i32);
i32 __umodsi3(i32,i32);
void func_0803CF5C(u8 **obj,u8 enabled) {
 u8 tmp[32]; u8 *p=*obj;
 if(enabled) { u8 *src=D_084E03EC; src+=0x140; func_080D314C(p+0x228,src,32); p[0x2B0]=1; }
 else { func_080D323C(tmp,0,32); func_080D314C(p+0x228,tmp,32); p[0x2B0]=1; }
}
void func_0803CFB4(u8 **obj,i32 value);
void func_0803D078(u8 **obj,u32 value);
