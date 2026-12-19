#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 flags:6,rest:2;} __attribute__((packed)) Flags50;
u32 func_08050C48(u8 **p,u32 mask);
u32 func_08050C24(u8 **p,u32 mask){Flags50 *f=(Flags50 *)(*p+0x550);u32 old=f->flags;f->flags=old&~mask;return old;}
