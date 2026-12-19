#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
void func_080004F4(i32);
i32 func_08000528(i32);
void func_0800998C(void*);
}
static inline void init(u16*p){i32 x=1;x&=func_08000528(1);*p=x;}
static inline void end(u16*p){if(*p)func_080004F4(*p);}
extern "C" void func_08009574(void*p){u16 v;init(&v);func_0800998C(p);end(&v);}
