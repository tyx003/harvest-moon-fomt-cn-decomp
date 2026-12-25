/* HMcn semantic names: generated ABI aliases */
#define GameState_RaiseCounterC func_080114A8
#include "prelude.h"

typedef struct { u8 a:1,b:1,c:1,d:1,rest:4; } Flags115;
void sub_0801150C(Flags115 *p);
typedef struct { u32 pad:13; u32 value:5; u32 rest:14; } Field11478;
i32 sub_08011478(Field11478 *p,u32 n);
typedef struct { u16 pad; u16 a:2,value:7,rest:7; } __attribute__((packed,aligned(2))) Field114AC;
i32 sub_080114AC(Field114AC *p,u32 n);
typedef struct { u8 pad[3]; u8 a:1,value:6,rest:1; } Field114DC;
i32 GameState_RaiseCounterC(Field114DC *p,u32 n) { if(n>99)n=99; { i32 result; if(p->value>=n) result=0; else { p->value=n;result=1; } return result; } }
