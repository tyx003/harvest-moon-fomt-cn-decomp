/* HMcn semantic names: generated ABI aliases */
#define TaskListGuard_Clear func_08009574
#define IntrusiveTaskList_Clear func_0800998C
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
void func_080004F4(i32);
i32 func_08000528(i32);
void IntrusiveTaskList_Clear(void*);
}
static inline void init(u16*p){i32 x=1;x&=func_08000528(1);*p=x;}
static inline void end(u16*p){if(*p)func_080004F4(*p);}
extern "C" void TaskListGuard_Clear(void*p){u16 v;init(&v);IntrusiveTaskList_Clear(p);end(&v);}
