#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct O { void **vt; } O;
void *sub_080005E8(u32);
O *sub_08004B6C(void *);
O *sub_08004C5C(void *);
void sub_080D3960(O *,i32,void *);
i32 func_080CFA7C(i32);
void sub_080D3958(void *);
extern void *D_03000CD4;
O **sub_080D3C70(O **out);O **sub_080D3C34(O **out);
void sub_080D3C0C(i32 a);
u32 func_080D3330(const char *s) {
const char *start=s;
if(!((u32)s&3)) {
const u32 *p=(const u32 *)s;
while(!(((*p+0xfefefeff)&~*p)&0x80808080)) p++;
s=(const char *)p;
}
while(*s) s++;
return s-start;
}
