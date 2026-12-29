#include "prelude.h"
#undef EC
extern u8 D_081008A4[], D_08100248[], D_08100180[];
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_081008A4[],D_08100248[],D_08100180[];
typedef struct State State;
typedef struct {u32 pad[13]; void(*update)(State*,i32,i32,i32,i32); void(*set)(State*,i32,i32); u32 gap;u8(*check)(State*);u32 gap2;u8(*check2)(State*);} VT;
struct State {VT*vt;u32 x;void*state;u8 flag;u8 pad[7];i32* ptr;i32 a,b,c,d;};
void func_08093B84(State*p,i32 n);
void func_08093C6C(State*p);
void func_08093A88(State*p){if(p->vt->check(p)){if(p->vt->check2(p))p->state=D_08100248;else p->state=D_08100180;}}
void func_08093A74(State*p);
