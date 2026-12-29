#include "prelude.h"

#define AnimatedTilemapWindow_GetState func_0803BC30
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed)) { u8 pad[11]; u16 unused:7; u16 value:8; } PackedBEB0;
u32 AnimatedTilemapWindow_GetState(PackedBEB0 **pp) { return (*pp)->value; }
