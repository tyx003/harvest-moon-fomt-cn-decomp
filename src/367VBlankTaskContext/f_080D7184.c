/* HMcn semantic names: generated ABI aliases */
#define TaskListGuard_Destroy func_080095A4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 key; u16 pad; u32 value; } EntryD7F18;

EntryD7F18 *func_080D7684(EntryD7F18 *p, EntryD7F18 *end, u32 *key);

void func_080004F4();
void func_08000528(i32);
void func_08000608(void *);
void func_080D07C4(i32, i32);
extern u32 D_080E5B88[], D_080E5BA0[], D_080E4F4C[], D_080E4F58[];
extern i32 D_03000410;

void func_080D70FC(void *arg0, i32 arg1);

void TaskListGuard_Destroy(void *, i32);

void func_080D728C(void *arg0, i32 arg1);

void func_080D7184(void *arg0, i32 arg1) {
    u8 *obj = (u8 *)arg0 - 0x1C;
    *(i32 *)(obj + 0x30) = (i32)D_080E4F4C;
    *(i32 *)(obj + 8) = (i32)D_080E4F58;
    func_080D70FC(arg0, 0);
    TaskListGuard_Destroy(obj, arg1);
}
