/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_LoadFadeInEffect func_08003B58
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_TaskDestroy func_080094C0
//arg2 = 1 → BLDCNT 置 0x80 = 亮度增加模式，配合 level 从满到 0 → 从白屏淡入；arg3 = 1 → 同时做马赛克淡出。
//0x889 = 2185 = 65535/30，即过渡持续正好 30 帧。
//LoadFadeInEffect，我觉得是按下A键后，做一个从白屏马赛克淡入的过渡效果，持续 30 帧。
#include "prelude.h"
#undef EC
#define EC

typedef struct Obj { i32 a; i32 b; void *vptr; void *m; } Obj;

extern void * SceneContext_GetDisplayRegs(void *);
extern void * SceneContext_GetTaskQueue(void *);
EC void ScreenFade_StateConstruct(void *, void *);
EC void ScreenFade_StartTowardZero(void *, i32, i32, i32);
EC void SceneContext_UpdateFrame(void *);
EC void ScreenFade_TaskDestroy(void *, i32);
extern void *vtable_unk_080E5B80[];

static inline void Obj_ctor(Obj *this_, void *p) {
    this_->a = 0;
    this_->b = 0;
    this_->vptr = vtable_unk_080E5B80;
    ScreenFade_StateConstruct(&this_->m, p);
}

EC void DiaryMenu_LoadFadeInEffect(void *obj) {
    u16 v;
    u16 *pv = &v;
    Obj o;
    i32 *q;
    u8 *w;
    i32 x;
    w = SceneContext_GetDisplayRegs(obj);
    v = 0x3F;
    *(u16 *)(w + 0x50) = 0x3F;
    Obj_ctor(&o, SceneContext_GetDisplayRegs(obj));
    { i32 id = 0x889; ScreenFade_StartTowardZero(&o.m, id, 1, 1); }
    q = SceneContext_GetTaskQueue(obj);
    ((void (*)(void *, void *))(*(void **)((u8 *)q[2] + 0x10)))(q, &o);
    while ((x = o.a, (-x | x) < 0)) {
        SceneContext_UpdateFrame(obj);
    }
    ScreenFade_TaskDestroy(&o, 2);
}
