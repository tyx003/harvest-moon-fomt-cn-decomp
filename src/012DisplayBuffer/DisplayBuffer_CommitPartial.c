/* HMcn semantic names: generated ABI aliases */
#define SceneContext_ClearDisplayFlagAndWait func_0800877C
#define SceneContext_Unresolved_08008AE8 func_08008AE8
#define ScreenFade_GetStep func_080094AC
#define ScreenFade_TaskIsActive func_080094E8
#define DisplayBuffer_CommitPartial func_08009718
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i16 ScreenFade_GetStep(u8 *object);

u32 ScreenFade_TaskIsActive(u8 *arg0);

void func_080D2F04(void *src, u32 dest, u32 control);
void func_080D2F08(void *src, u32 dest, u32 control);

void DisplayBuffer_CommitPartial(u8 *arg0) {
    func_080D2F04(arg0, (u32)&REG_DISPCNT, 0x10);
    func_080D2F08(arg0 + 0x40, (u32)&REG_WIN0H, 0x04000005);
    REG_BG1HOFS = *(u16 *)(arg0 + 0x14);
}

void *SceneContext_Unresolved_08008AE8(void *);
void WaitForVBlank(void *);
void IntrusiveTaskList_NodeDestroy(void *, i32);
void func_080D30CC(void *, void *, void *);
extern u8 D_080E5B3C[];

void SceneContext_ClearDisplayFlagAndWait(u8 **p);

i32 sub_080006B8(i32 arg0, i32 arg1, i32 arg2, i32 arg3);

i32 sub_08000678(i32 arg0);
