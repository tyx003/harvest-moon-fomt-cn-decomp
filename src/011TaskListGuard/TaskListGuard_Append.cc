/* HMcn semantic names: generated ABI aliases */
#define TaskListGuard_Append func_080095C8
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {

i32 func_08000528(i32);void func_080004F4(i32);void IntrusiveTaskList_Append(void*,void*);
}
struct Guard { u16 flag; Guard(u16 v) { i32 mask=v; mask &= func_08000528(v); flag=mask; } ~Guard() {if(flag) func_080004F4(flag);} };
extern "C" void TaskListGuard_Append(void*a,void*b) {Guard g(1);IntrusiveTaskList_Append(a,b);}
