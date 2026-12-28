#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 get(u16 *p){return p[2];} u8 func_08025890(u16 *p){i32 x=get(p);if(x<=8)return 1;return 0;}
