#include "prelude.h"
#define ActorMotion_ConstructBase func_0802B6D8
#define ActorMotion_Construct func_0802B754
#define ActorMotion_CreateSpriteController func_0802B7A4
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(i32);
i32 func_08024708(void*,i32,i32);
i32 func_0802BCC0(void*,i32);
void func_0800E904(void*,i32);
void func_08031E70(void*,i32,void*,i32,i32);
void ActorMotion_ConstructBase(void*);
void func_0801FB54(void*);
extern u8 D_080E67B8[],D_080E5A34[];
void *func_0802B69C(void *p,i32 a,i32 b);
i32 func_0802B680(i32 a,i32 b);
i32 ActorMotion_CreateSpriteController(i32 a) {return func_0802BCC0(func_080005D4(0xD0),a);}
typedef struct {u8 a,b; u16 pad; u32 w[6]; u8 c,pad2;u16 d;u8 e,f;} Tail;
void *ActorMotion_Construct(void *p);
