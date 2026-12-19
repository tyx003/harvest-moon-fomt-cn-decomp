#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 pad[20];u16 flags;u8 count;} Slots;
void func_0809E8FC(Slots*p,u32 i){u32 mask=1<<i;u32 v=p->flags;v|=mask;p->flags=v;}
i32 func_0809E8DC(Slots*p,u32 i);
