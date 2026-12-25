/* HMcn semantic names: generated ABI aliases */
#define ScreenFade_StartTowardZero func_08009354
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct A { struct A *self; i16 hp; i32 value; u8 flag; u16 timer; } A;
static inline i32 ab(i32 x){if(x<0)x=-x;return x;} void ScreenFade_StartTowardZero(A*a,i16 b,i32 c,i32 d){A*p=a->self;i32 v=-ab(b);u32 f=((u32)-d|d)>>31;p->hp=v;p->value=c;p->flag=f;p->timer=65535;}
