#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080758E4(void *,i16);
typedef struct { u16 a[3]; u16 b; u16 c; i16 d; } ResetObj;
void func_08075A14(ResetObj *p,i32 a) { p->b=65535; p->d=-1; func_080758E4(p,(i16)a); }
