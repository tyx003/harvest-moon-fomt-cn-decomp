#define SavedActorVariantSprite_Construct func_0802203C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed)) { u8 x; u8 empty[0]; } OneB;
i32 func_080220B4(i32); i32 func_080220C8(i32); void *func_08032250(void*,void*,i32,i32,i32,i32,i32,OneB); void *SavedActorVariantSprite_Construct(void *p,void *x,i32 y){ i32 a; a=func_080220B4(y); func_08032250(p,x,5,13,a,func_080220C8(y),0,(OneB){0}); ((u32*)p)[1]=0x080E58F4; return p; }
