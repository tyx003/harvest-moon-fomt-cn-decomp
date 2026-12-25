/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E4FC0[], D_08100B18[];
void *func_080005D4(i32); i32 TilePaletteManager_PalettePool_AllocHandle(void *); void TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);
void SceneContext_SetDisplayFlagAndWait(void *); void SceneContext_UpdateFrame(void *); void SceneContext_InputUpdateKeys(void *);
u8 *SceneContext_GetDisplayRegs(void *); u32 *SceneContext_GetTaskQueue(void *);
void SoundManager_PlaySongById(void *, i32); void ScreenFade_StateConstruct(void *, void *);
void ScreenFade_StartTowardZero(void *, i32, i32, i32); void ScreenFade_StartTowardFull(void *, i32, i32, i32);
void func_0800EFCC(void *); void func_08050B18(void *, void *);
void func_080970B0(void *); void func_080977F4(void *); void func_080984A4(void *, void *);
void func_08098C18(void *, u32, u32, i32); void func_080CD0B0(void *);
void func_080D30CC(void *, i32, void *);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { u32 a, b, c, d, e; } Block958;
typedef struct {u8 pad[0x34a]; u16 v[8];} Ids;
typedef struct {u8 pad[0x2bb0]; u32 v[8];} Slots;
typedef struct { u32 v; struct { u8 q[3]; } e[0]; } Item958;
typedef union { u32 v; u16 h; struct Task958 *t; struct { u8 q[3]; } e[0]; } U958;
typedef struct Task958 { u32 state; u32 b; void **vt; u8 anim[4]; } Task958;
static inline void Dispatch958x(u8 *p, U958 *b) { u32 *r = SceneContext_GetTaskQueue(p); void **vt = (void **)r[2]; func_080D30CC(r, (i32)b->t, vt[4]); }
#define Dispatch958(p, t) Dispatch958x(p, &buf)
static inline void Clear958(void **slot) {
    void *zero = 0; void *o = *slot;
    if (zero != o) { if (o) func_080D30CC(o, 3, (*(void ***)((u8 *)o + 0x210))[2]); }
    *slot = zero;
}
static inline void Fade958(u8 *base, i32 key, i32 mode) { ScreenFade_StartTowardFull(base + 12, key, mode, 1); }
static inline void FadeIn958(u8 *base, i32 key, i32 mode) { ScreenFade_StartTowardZero(base + 12, key, mode, 1); }
static inline i32 Busy958(Task958 *t) { u32 x = t->state; return -x | x; }
static inline u16 SetH958(u16 *t, u16 v) { *t = v; return v; }
i32 func_080953A0(u8 *p) {
    U958 buf; i32 result, state, sw; u32 active; i16 timer; u32 done;
    result = 0; state = 0; active = 1; timer = 0;
    SceneContext_SetDisplayFlagAndWait(p);
    { u32 *slot = (u32 *)(p + 0x320); TilePaletteManager_PalettePool_ReleaseHandle(slot, slot[1]); slot[1] = TilePaletteManager_PalettePool_AllocHandle(slot); }
    { u32 *dst = (u32 *)(p + 0x2bb0); i32 i = 7; do { func_0800EFCC(&buf); *dst++ = buf.v; i--; } while (i >= 0); }
    { u8 z = 0; i32 i = 8; u8 *c = p + 0x2baf; do { *c-- = z; i--; } while (i >= 0); }
    func_080984A4(p, p + 0x334);
    { u16 *regs = (u16 *)SceneContext_GetDisplayRegs(p); *&buf.h = 63; regs[40] = buf.h; }
    {
#define task buf.t
    {
        Task958 *t = func_080005D4(16);
        u8 *b = SceneContext_GetDisplayRegs(p);
        t->state = 0; t->b = 0; t->vt = (void **)D_080E4FC0;
        ScreenFade_StateConstruct(t->anim, b);
        task = t;
        ScreenFade_StartTowardZero(t->anim, 0x889, 1, 1);
    }
    Dispatch958(p, task);
    p[0x33d2] = 2;
    done = 0;
    do {
        U958 t4;
        SceneContext_UpdateFrame(p);
        SceneContext_InputUpdateKeys(p);
        sw = state + HZ(state);
        switch (sw) {
        case 0:
            if (Busy958(task) >= 0) {
                u8 f = p[0x35d];
                if (!f) { *(u16 *)(p + 0x33d4) = f; p[0x33d2] = 0; state = 1; }
                else { u16 *count = (u16 *)(p + 0x33d4); u32 zero = 0; *count = 1; p[0x33d2] = zero; state = 7; }
            }
            break;
        case 1:
            if ((i8)p[0x33d2] == 2) {
                switch ((i8)p[0x33d3]) {
                case 0: func_08050B18(p + 128, (u8*)0x081005D8); state = 2; break;
                case 1: state = 8; break;
                case 2: result = 2; state = 9; break;
                }
            }
            break;
        case 2:
            { u8 *base = (u8 *)task; i32 key = 0x889; Fade958(base, key, 2); } Dispatch958(p, task); state = 3; break;
        case 3:
            if (Busy958(task) >= 0) { SoundManager_PlaySongById(p + 148, 173); timer = 120; state = 4; }
            break;
        case 4:
            timer--; if ((i16)timer < 0) {
                { u16 *temp; u8 *b = SceneContext_GetDisplayRegs(p); temp = &t4.h; *temp = 0x1040; *(u16 *)b = *temp; }
                Clear958((void **)(p + 124)); Clear958((void **)(p + 120));
                *(vu16 *)MEM_PALETTE = 0;
                active = 0;
                { u8 *base = (u8 *)task; i32 key = 0x889; FadeIn958(base, key, 2); } Dispatch958(p, task); state = 5;
            }
            break;
        case 5:
            if (Busy958(task) >= 0) {
                *(Block958 *)(p + 0x348) = *(Block958 *)(p + 0x334);
                func_080970B0(p); result = -1; state = 6;
            }
            break;
        case 6:
            if ((i8)p[0x33d2] == 2) { func_08050B18(p + 128, (u8*)0x081005D8); state = 9; }
            break;
        case 7:
            if ((i8)p[0x33d2] == 2) {
                switch ((i8)p[0x33d3]) { case 0: state = 8; break; case 1: result = 2; state = 9; break; }
            }
            break;
        case 8: {
            i32 i; i32 i1; u32 *dst; u32 one; u32 tbit;
            *(Block958 *)(p + 0x348) = *(Block958 *)(p + 0x334);
            i1 = 0; dst = (u32 *)(p + 0x2bb0); one = 1;
        top1:
                tbit = (p[0x35c] >> i1) ^ one; if (HZ(i1)) { *dst = tbit; } if (tbit & one) { Item958 t; ((Ids *)p)->v[i1] = 0; func_0800EFCC(&t); *dst = t.v; }
                dst++; i1++;
            if (i1 <= 7) goto top1;
            i = 0;
            do {
                i32 next; u16 x = ((Ids *)p)->v[i]; next = i + 1;
                if (!x) {
                    i32 j;
                    for (j = next; j <= 7; j++) {
                        if (((Ids *)p)->v[j]) { ((Ids *)p)->v[i] = ((Ids *)p)->v[j]; *(u32 *)((i << 2) + (u32)p + 0x2bb0) = *(u32 *)((j << 2) + 0x2bb0 + (u32)p); ((Ids *)p)->v[j] = 0; func_0800EFCC(&t4); *(u32 *)((j << 2) + 0x2bb0 + (u32)p) = t4.v; break; }
                    }
                }
                i = next;
            } while (i <= 6);
            result = 1; state = 9; break;
        }
        case 9:
            func_08050B18(p + 128, (u8*)0x081005D8); { u8 *base = (u8 *)task; i32 key = 0x889; Fade958(base, key, 1); } Dispatch958(p, task); state = 10; break;
        case 10:
            if (Busy958(task) >= 0) done = 1;
            break;
        }
        if (active) func_08098C18(p, ((u32)*(u16 *)(p + 0x346) << 20) >> 20, p[0x35c], 0);
        func_080CD0B0(p);
        func_080977F4(p);
    } while (!done);
    { u32 *slot = (u32 *)(p + 0x320); TilePaletteManager_PalettePool_ReleaseHandle(slot, slot[1]); slot[1] = 0; }
    {
        i32 ret = result + HZ(result);
        if (task) func_080D30CC(task, 3, task->vt[3]);
        return ret;
    }
    }
}
