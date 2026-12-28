#include "prelude.h"
#define PlayerActor_OrientOffset func_08031D70
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08031D60(void *unused,i32 id);
void PlayerActor_OrientOffset(void *unused,i32 *p,i32 mode){i32 t;switch(mode){case 0:t=p[0];p[0]=p[1];p[1]=t;break;case 1:t=p[0];p[0]=-p[1];p[1]=-t;break;case 2:p[0]=-p[0];break;}}
i32 func_08031D34(u8 *p);
typedef struct {u16 a,duration;} AnimFrame;
typedef struct {AnimFrame *frames;u16 count,pad;} AnimRange;
u32 func_08031E24(void *p,i32 id);
