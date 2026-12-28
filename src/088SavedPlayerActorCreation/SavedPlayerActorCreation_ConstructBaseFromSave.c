#include "prelude.h"
#define SavedPlayerActorCreation_ConstructBaseFromSave func_0802B69C
#undef EC
void *SavedPlayerActorCreation_ConstructBaseFromSave(void *object, i32 arg1, i32 base);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(i32);
i32 func_08024708(void*,i32,i32);
i32 func_0802BCC0(void*,i32);
void func_0800E904(void*,i32);
void func_08031E70(void*,i32,void*,i32,i32);
void func_0802B6D8(void*);
void func_0801FB54(void*);
extern u8 D_080E67B8[],D_080E5A34[];
void *SavedPlayerActorCreation_ConstructBaseFromSave(void *p,i32 a,i32 b) {
 i32 tmp[2];
 func_0800E904(tmp,b+0x1BD8);
 func_08031E70(p,a,tmp,2,0x192);
 *(void**)((u8*)p+20)=D_080E67B8;
 return p;
}
i32 func_0802B680(i32 a,i32 b);
i32 func_0802B7A4(i32 a);
typedef struct {u8 a,b; u16 pad; u32 w[6]; u8 c,pad2;u16 d;u8 e,f;} Tail;
void *func_0802B754(void *p);
