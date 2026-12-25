/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_TaskDestroy func_080094C0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *SceneContext_GetDisplayRegs(void *);
extern int *SceneContext_GetTaskQueue(void *);
extern void ScreenFade_StateConstruct(void *, void *);
extern void ScreenFade_StartTowardZero(void *, int, int, int);
extern void func_08078150(void *);
extern void SceneContext_UpdateFrame(void *);
extern void ScreenFade_TaskDestroy(void *, int);
extern int D_080E4FC0[];

struct Obj { int a; int b; void *vptr; void *m; };

static inline void Obj_ctor(struct Obj *this, void *p) {
    this->a = 0;
    this->b = 0;
    this->vptr = D_080E4FC0;
    ScreenFade_StateConstruct(&this->m, p);
}

void func_08077868(void *obj) {
    u16 v;
    u16 *pv = &v;
    struct Obj o;
    int *q;
    char *w;
    int x;
    w = SceneContext_GetDisplayRegs(obj);
    v = 0x3F;
    *(u16 *)(w + 0x50) = 0x3F;
    Obj_ctor(&o, SceneContext_GetDisplayRegs(obj));
    { int id = 0x889; ScreenFade_StartTowardZero(&o.m, id, 1, 1); }
    q = SceneContext_GetTaskQueue(obj);
    ((void (*)(int *, void *))(*(int *)(q[2] + 0x10)))(q, &o);
    while ((x = o.a, (-x | x) < 0)) {
        func_08078150(obj);
        SceneContext_UpdateFrame(obj);
    }
    ScreenFade_TaskDestroy(&o, 2);
}
