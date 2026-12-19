#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08009134(void);
void *func_08009170(void *);
void *func_08009184(void *);
i32 func_08009160(u16 *p);
i32 func_08009198(u16 *p) { u16 old = p[0]; i32 v = func_08009160(p) & ~old; p[2] = v; return v; }
void *func_080091AC(u16 *p, u16 a, u16 b);
void *func_080091F0(u16 *p);
