#define ActorStateSetup_ResetStateAndCounters func_08024A08
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i16 a,b,c,d;} Rect24;
Rect24 func_080321A0(void*);
i32 func_080D30C8(void*,i32);
static inline Rect24 make24(i32 x,i32 y){Rect24 a; a.a=x-7;a.b=y-9;a.c=x+7;a.d=y+5;return a;}
Rect24 func_08024990(u8*p);
typedef struct {u8 pad[60];u8 a,b,c;u8 pad2[103];u16 d;} Obj24;
void ActorStateSetup_ResetStateAndCounters(Obj24*p){p->a=0;p->c=0;p->d=0;}
