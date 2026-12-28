#define ActorStateSetup_InitializeState8 func_08024A1C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080005D4(i32);
i32 func_0802AFF4(i32,void*);
i32 func_0809C0CC(void*,i32);
i32 func_080D30C8(void*,i32);
typedef struct {i16 a,b,c,d;} Rect24;
void func_080321A0(Rect24*,void*);
void func_08024930(u8 *p);
Rect24 *func_08024990(Rect24 *out,u8*p);
i32 func_08024A08(u8*p);
void ActorStateSetup_InitializeState8(u8*p){p[60]=8;p[61]=255;}
