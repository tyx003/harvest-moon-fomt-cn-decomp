#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 sub_0800061C(void *);
i32 SetLocation__5ActorRC13ActorLocation(i32,i32 *);
i32 sub_080D3960(void *,i32,i32);
i32 sub_0802004C(void *,i32,i32 *,i32);
i32 sub_08023FC4(void *,i32,u8);
i32 sub_08024034(void *);
void sub_08023908(void *p,i32 flags);
void *sub_080238BC(void *p,i32 a,i32 b);
i32 func_08023598(u32 x){switch(x){case 0:default:return 9;case 1:return 11;case 2:return 12;}}
i32 sub_08023804(u32 x);
