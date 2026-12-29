/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))

void *func_080005D4(i32);                            /* extern */
i32 TilePaletteManager_PalettePool_AllocHandle(void *);                           /* extern */
i32 TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
i32 SceneContext_SetDisplayFlagAndWait(void *);                       /* extern */
i32 SceneContext_UpdateFrame(void *);                       /* extern */
i32 SceneContext_InputUpdateKeys(void *);                       /* extern */
void *SceneContext_GetDisplayRegs(void *);                         /* extern */
void *SceneContext_GetTaskQueue(void *);                         /* extern */
i32 ScreenFade_StateConstruct(void *, void *);               /* extern */
void ScreenFade_StartTowardZero(void *, i16, i32, i32);        /* extern */
void ScreenFade_StartTowardFull(void *, i16, i32, i32);        /* extern */
i32 func_08050B18(void *, i32);                  /* extern */
i32 func_080977F4(void *);                       /* extern */
i32 func_080984A4(void *, void *);               /* extern */
i32 func_08098C18(void *, u32, u8, i32);         /* extern */
i32 func_0809A3F8(i32, void *);                  /* extern */
i32 func_080CD0B0(void *);                       /* extern */
i32 func_080D3368(void *, void *, i32);          /* extern */

/* Runs a modal dialogue choice until it closes and returns the selected outcome. */
i32 func_080975A0(void *dialogue, i32 mode) {
    struct {i16 mask;void *owner;} frame;
#define dialogueMask frame.mask
#define popup frame.owner
    i16 *unusedPointer;
    i16 unusedValue;
    i32 openingState;
    i32 closingState;
    i32 done;
    i32 phase;
    i32 choiceResult;
    i8 answer;
    void *input;
    void *view;
    void *viewAfterClose;
    void *inputState;
    void *initialHandle;
    void *popupObject;
    void *activeHandle;
    void *popupBody;

    choiceResult = 0;
    phase = 0;
    SceneContext_SetDisplayFlagAndWait(dialogue);
    initialHandle = dialogue + 0x320;
    TilePaletteManager_PalettePool_ReleaseHandle(initialHandle, M2C_FIELD(initialHandle, i32 *, 4));
    M2C_FIELD(initialHandle, i32 *, 4) = TilePaletteManager_PalettePool_AllocHandle(initialHandle);
    if (mode == 0) {
        func_080984A4(dialogue, dialogue + 0x348);
    } else {
        func_080984A4(dialogue, dialogue + 0x334);
    }
    input = SceneContext_GetDisplayRegs(dialogue);
    {i16 *v;v=&dialogueMask;*(volatile i16*)((u8*)v+(u32)input-(u32)input)=63;}
    M2C_FIELD(input, i16 *, 0x50) = 0x3F;
    popupObject = func_080005D4(0x10);
    inputState = SceneContext_GetDisplayRegs(dialogue);
    M2C_FIELD(popupObject, i32 *, 0) = 0;
    M2C_FIELD(popupObject, i32 *, 4) = 0;
    M2C_FIELD(popupObject, i32 *, 8) = 0x080E4FC0;
    popupBody = popupObject + 0xC;
    ScreenFade_StateConstruct(popupBody, inputState);
    popup = popupObject;
    ScreenFade_StartTowardZero(popupBody, 0x889, 1, 1);
    view = SceneContext_GetTaskQueue(dialogue);
    ((void(*)(void*,void*))(*(void*** )((u8*)view+8))[4])(view,popup);
    M2C_FIELD(dialogue, u8 *, 0x33D2) = 2U;
    done = 0;
dialogueLoop:
    SceneContext_UpdateFrame(dialogue);
    SceneContext_InputUpdateKeys(dialogue);
    switch ((i8)phase) {                               /* switch 1; irregular */
    case 0:                                         /* switch 1 */
        openingState = M2C_FIELD(popup, i32 *, 0);
        if ((i32) ((0 - openingState) | openingState) >= 0) {
            if(mode==0){M2C_FIELD(dialogue,i16*,0x33D4)=8;}else{M2C_FIELD(dialogue,i16*,0x33D4)=9;}
            M2C_FIELD(dialogue, u8 *, 0x33D2) = 0U;
            phase = 1;
        }
        break;
    case 1:                                         /* switch 1 */
        if ((i8) M2C_FIELD(dialogue, u8 *, 0x33D2) == 2) {
            answer = (i8) M2C_FIELD(dialogue, u8 *, 0x33D3);
            switch (answer) {                    /* switch 2; irregular */
            case 0:                                 /* switch 2 */
                func_0809A3F8(M2C_FIELD(dialogue, i32 *, 0x8C) + 0x2214, dialogue + 0x348);
                choiceResult = -1;
                phase = 2;
                break;
            case 1:                                 /* switch 2 */
                choiceResult = -1;
                phase = 2;
                break;
            case 2:                                 /* switch 2 */
                choiceResult = 1;
                phase = 2;
                break;
            }
        }
        break;
    case 2:                                         /* switch 1 */
        func_08050B18(dialogue + 0x80, 0x081005D8);
        ScreenFade_StartTowardFull(popup + 0xC, 0x889, 1, 1);
        viewAfterClose = SceneContext_GetTaskQueue(dialogue);
        ((void(*)(void*,void*))(*(void*** )((u8*)viewAfterClose+8))[4])(viewAfterClose,popup);
        phase = 3;
        break;
    case 3:                                         /* switch 1 */
        closingState = M2C_FIELD(popup, i32 *, 0);
        if ((i32) ((0 - closingState) | closingState) >= 0) {
            done = 1;
        }
        break;
    }
    if (mode == 0) {
        func_08098C18(dialogue, (u32) (M2C_FIELD(dialogue, u16 *, 0x35A) << 0x14) >> 0x14, M2C_FIELD(dialogue, u8 *, 0x35C), 0);
    } else {
        func_08098C18(dialogue, (u32) (M2C_FIELD(dialogue, u16 *, 0x346) << 0x14) >> 0x14, M2C_FIELD(dialogue, u8 *, 0x35C), 0);
    }
    func_080CD0B0(dialogue);
    func_080977F4(dialogue);
    if (done == 0) {
        goto dialogueLoop;
    }
    activeHandle = dialogue + 0x320;
    TilePaletteManager_PalettePool_ReleaseHandle(activeHandle, M2C_FIELD(activeHandle, i32 *, 4));
    M2C_FIELD(activeHandle, i32 *, 4) = 0;
    done=choiceResult;
    if (popup != NULL) {
        ((void(*)(void*,i32))(*(void***)((u8*)popup+8))[3])(popup,3);
    }
    return done;
}
