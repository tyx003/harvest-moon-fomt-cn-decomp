#include "prelude.h"
#undef EC
i32 func_08020F78(void *object, i32 arg1, u8 arg2);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i16 a,b,c,d;} Rect202;
Rect202 func_08020034(i16 *p);
i32 func_0802007C(void);
i32 func_08021054(void *);
i32 func_0809B580(void *,i32 *);
void func_080201A4(void *p,i32 n){i32 tmp;if(*(i32 *)(*(u8 **)((u8 *)p+52)+32)==5)func_08021054(p);{u32 v=(u16)n;tmp=((tmp&0xFFFF0000)|v)&0xFF00FFFF;}func_0809B580(*(void **)((u8 *)p+52),&tmp);func_08020F78(p,0,*((u8 *)p+32));}
i32 func_08020260();
i32 func_080D30C8(void *,i32);
void func_08020208(u8 *p);
