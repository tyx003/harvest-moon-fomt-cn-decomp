/* HMcn semantic names: generated ABI aliases */
#define SoundManager_Unresolved_08008B2C func_08008B2C
#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_00000005[]; extern i32 D_0813AC0C[][3]; u32 __umodsi3(u32,u32); i32 SoundManager_Unresolved_08008B2C(u32 n) { u16 count=(u32)D_00000005; if(n>=count) n=__umodsi3(n,count); return D_0813AC0C[n][0]; }
