#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0803BC44(void *,i32,i32,i32);
i32 func_0803C58C(void *,i32,i32,i32,i32);
i32 func_080D35BC(void *,i32);
i32 func_0803D1A0(void *,void *);
u8 *func_080E0620(u8 *,u8 *,u32 *,i32,i32);
extern u8 D_080F12C2[];
i32 func_0803D14C(void *p,i32 a,i32 b,i32 c,i32 d);
static inline u32 day_index(i32 a) { return 30*a-1; }
i32 func_0803D2B8(i32 a,i32 b) {
 u32 v=day_index(a)+b;
 u8 *start=D_080F12C2;
 u8 *end=start+14;
 u8 *p=func_080E0620(start,end,&v,0,0);
 i32 result=0;
 if(p!=end && v>=*p)result=1;
 return result;
}
i32 func_0803D698(u8 *p);
i32 func_0803D8D8(u8 *p);
