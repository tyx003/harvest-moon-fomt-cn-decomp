#include "prelude.h"

#define AnimatedTilemapWindow_CloseImmediately func_0803BB4C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_0803B840(i32);
extern void func_0803BB90(void*,i32,i32,i32,i32,i32,i32,i32,i32);
extern void *func_08000368(i32);
extern void *ConstructSpriteResourceSet(void*);
extern u8 D_080E77F0[];
i32 func_0803BC44(i32 *p);
void *func_0803BD0C(void *p,i32 a,i32 b,i32 c,i32 d,i32 e);
typedef struct __attribute__((packed)) {u8 pad[11]; u32 low:7; u32 state:8;} Status;
void AnimatedTilemapWindow_CloseImmediately(Status *p){if(p->state) p->state=0;}
void func_0803BB1C(Status *p);
