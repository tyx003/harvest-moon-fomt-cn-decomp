/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008B90 func_08008B90
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
// 来源：移植自美版工程 harvest-moon-fomt-decomp 的 src/sub_0800100C.c
//   （美版地址 0x0800100C = 中文版 0x08000FF8，两版函数长度同为 2528 B / 0x9E0）
//
// 中文版与美版的差异（已在本文件中改好）：
//   1. 符号名（func_ 前缀重命名 + vtable_unk_080E5B80 + __builtin_new）；
//   2. 三处任务队列/对象虚调用为间接调用（美版源为直调形状，CN ROM 为
//      _call_via_r2 形）；
//   3. p+0x6BE0 / p+0x6C00 两处动画资源 id 全部 +1（US 1/2/3/4/5/6 -> CN
//      2/3/4/5/6/7，与 080019D8 移植时的 1->2、4->5 规律一致）；
//   4. 其余常量（动画 id/歌曲 id/定时值/坐标）经 asm 逐站核对与美版一致。

#include "prelude.h"
#undef EC
#define EC

typedef struct Obj {
    i32 f0;
    i32 f4;
    void **vt;
    u32 m;
} Obj;

extern u8 vtable_unk_080E5B80[];
EC void SceneContext_SetDisplayFlagAndWait(void *);
extern void IntroScene_ExecutePhase(void *) asm("func_080019D8");
EC u16 * SceneContext_GetDisplayRegs(void *);
EC void * SceneContext_GetTaskQueue(void *);
EC void * __builtin_new(u32 size);
EC void ScreenFade_StateConstruct(void *, void *);
EC void ScreenFade_StartTowardZero(void *, i32, i32, i32);
EC void ScreenFade_StartTowardFull(void *, i32, i32, i32);
EC void SoundManager_PlaySongById(void *, i32);
EC void SoundManager_Unresolved_08008B90(void *, i32);
EC void SceneContext_UpdateFrame(void *);
EC void SceneContext_InputUpdateKeys(void *);
EC i32 SceneContext_InputGetNewKeys(void *);
EC void func_0805E5A4(void *, i32);
EC void func_08000640(void *);
EC i32 func_080003A0(void *);
extern void IntroScene_RunSegment(void *) asm("func_080024E0");
EC i32 rand(void);

#define F32(o) (*(i32 *)(p + (o)))
#define F16(o) (*(i16 *)(p + (o)))
#define F8(o) (*(i8 *)(p + (o)))
#define BIT2(o) ((i32)(*(u8 *)(p + (o)) << 29) < 0)
#define VT(o) (*(void ***)((u8 *)(o) + 8))

#define KeyDown(p, m) ({ i32 kk = SceneContext_InputGetNewKeys(p); do { kk &= (m); } while (0); kk; })

int IntroScene_PlayFrame(u8 *p) asm("func_08000FF8");
int IntroScene_PlayFrame(u8 *p)
{
    volatile u16 v;
    Obj * volatile h;
    u8 buf[8];
    u32 cnt;
    u8 v10;
    u8 v8;
    u8 v6;
    int q0, q1, q2, q3;
    void *o2;
    void **vt;
    u16 c;
    u16 zq[1];
    int sw;

    SceneContext_SetDisplayFlagAndWait(p);
    IntroScene_ExecutePhase(p);
    {
        u8 *d = (u8 *)SceneContext_GetDisplayRegs(p);
        v = 0x3F;
        *(u16 *)(d + 0x50) = 0x3F;
    }
    {
        Obj *obj = (Obj *)__builtin_new(0x10);
        void *a = SceneContext_GetDisplayRegs(p);
        obj->f0 = 0;
        obj->f4 = 0;
        obj->vt = (void **)vtable_unk_080E5B80;
        ScreenFade_StateConstruct(&obj->m, a);
        h = obj;
        ScreenFade_StartTowardZero(&obj->m, 0x889, 1, 0);
    }
    o2 = SceneContext_GetTaskQueue(p);
    vt = VT(o2);
    ((void (*)(void *, void *))vt[4])(o2, h);
    SoundManager_PlaySongById(p + 8, 0x23);
    { i16 *m = &F16(0x6C64); i32 k; zq[0] = 0; k = 0x400; *m = k;
    F16(0x6C66) = 0;
    F16(0x6C68) = 0;
    F16(0x6C6A) = k; }
    F16(0x6D32) = 3;
    F16(0x6D30) = 0xE0;
    F8(0x6C6D) = zq[0];
    F8(0x6C6C) = zq[0];
    cnt = 0;
    v10 = 0;
    v8 = 0;
    v6 = 0;
    q0 = 0;
    q1 = 0;
    q2 = 0;
    q3 = 0;

    do {
        rand();
        SceneContext_UpdateFrame(p);
        SceneContext_InputUpdateKeys(p);
        if (q0 == 0) {
            int t = KeyDown(p, 1) || KeyDown(p, 2) || KeyDown(p, 8);
            if (t)
                F16(0x6D32) = 0xB;
        }
        switch (F16(0x6D32)) {
        case 3:
            {
                i32 x = h->f0;
                if ((-x | x) >= 0)
                    F16(0x6D32) = 4;
            }
            break;
        case 4:
            { i32 z0; u16 *q = (u16 *)&F16(0x6D30); i32 a = *q - 1; z0 = 0; *q = a; if ((i16)a < 0) *q = z0; }
            F32(0x6AB8) -= 0xB000;
            if (F32(0x6AB8) < 0x700000)
                F32(0x6AB8) = 0x700000;
            if (F16(0x6D30) == 0 && F32(0x6AB8) == 0x700000) {
                func_0805E5A4(p + 0x6AA0, 0x194);
                F32(0x6D2C) = 0x5A;
                F16(0x6D32) = 5;
            }
            break;
        case 5:
            switch (--F32(0x6D2C)) {
            case 0x3C:
                func_0805E5A4(p + 0x6AA0, 0x192);
                break;
            case 0x1E:
                func_0805E5A4(p + 0x6AA0, 0x195);
                break;
            }
            if (F32(0x6D2C) <= 0) {
                func_0805E5A4(p + 0x6AA0, 0x1FD);
                SoundManager_PlaySongById(p + 0xC, 0x67);
                F16(0x6D32) = 6;
            }
            break;
        case 6:
            if (BIT2(0x6AB4)) {
                func_0805E5A4(p + 0x6AA0, 0x195);
                v10 = 1;
                v8 = 1;
                F16(0x6D32) = 7;
            }
            break;
        case 7:
            F32(0x6AD8) -= 0x14000;
            if (F32(0x6AD8) <= 0x800000) {
                F32(0x6D2C) = 0x3C;
                func_0805E5A4(p + 0x6AA0, 0x1C2);
                v6 = 1;
                F32(0x6AD8) = 0x800000;
                F16(0x6D32) = 8;
            }
            break;
        case 8:
            if (--F32(0x6D2C) <= 0)
                F16(0x6D32) = 9;
            break;
        case 9:
            F32(0x6BBC) += 0x18000;
            if (F32(0x6BBC) >= 0) {
                F32(0x6BBC) = 0;
                F8(0x6C6C) = 1;
                q1 = 1;
                v6 = 3;
                F16(0x6D32) = 10;
            }
            break;
        case 10:
            F16(0x6C64) -= 0x10;
            F16(0x6C6A) -= 0x10;
            if (F16(0x6C64) == 0x100) {
                q0 = 1;
                F16(0x6D32) = 12;
            }
            break;
        case 11:
            F16(0x6D30) = 0;
            F32(0x6AB8) = 0x700000;
            func_0805E5A4(p + 0x6AA0, 0x192);
            func_0805E5A4(p + 0x6AC0, 0x338);
            F32(0x6AD8) = 0x800000;
            q1 = 0;
            v6 = 0;
            v10 = 2;
            v8 = 2;
            F8(0x6C6C) = 9;
            F32(0x6BBC) = 0;
            { i16 *m = &F16(0x6C64); i32 k = 0x100; *m = k;
            F16(0x6C6A) = k; }
            q0 = 1;
            F16(0x6D32) = 12;
            break;
        case 12:
            { int t; func_08000640(buf);
            t = func_080003A0(buf);
            if (t == 0) {
                F8(0x6C6D) = 1;
                F8(0x6C6E) = 0;
                F32(0x6BF8) = 0x500000;
                func_0805E5A4(p + 0x6BE0, 3);
                F32(0x6C58) = 0x500000;
            } else {
                F8(0x6C6D) = 2;
                F8(0x6C6E) = 1;
                F32(0x6BF8) = 0x180000;
                F32(0x6C18) = 0x880000;
                func_0805E5A4(p + 0x6C00, 6);
                F32(0x6C58) = 0x880000;
            }
            }
            F32(0x6D2C) = 0x924;
            F16(0x6D32) = 13;
            break;
        case 13:
            if (F8(0x6C6D) == 2) {
                int t = KeyDown(p, 0x20) || KeyDown(p, 0x10);
                if (t) {
                    if ((F8(0x6C6E) ^= 1) == 0) {
                        func_0805E5A4(p + 0x6BE0, 3);
                        func_0805E5A4(p + 0x6C00, 5);
                        F32(0x6C58) = 0x180000;
                    } else {
                        func_0805E5A4(p + 0x6BE0, 2);
                        func_0805E5A4(p + 0x6C00, 6);
                        F32(0x6C58) = 0x880000;
                    }
                    F32(0x6D2C) = 0x708;
                    SoundManager_PlaySongById(p + 0xC, 0xCB);
                }
            }
            { int t = KeyDown(p, 1) || KeyDown(p, 8);
            if (t) {
                if (F8(0x6C6E) == 0)
                    func_0805E5A4(p + 0x6BE0, 4);
                else
                    func_0805E5A4(p + 0x6C00, 7);
                F32(0x6D2C) = 0x3C;
                SoundManager_PlaySongById(p + 0xC, 0xC5);
                F16(0x6D32) = 14;
            } else if (--F32(0x6D2C) <= 0) {
                F16(0x6D32) = 15;
            } }
            break;
        case 14:
            if (--F32(0x6D2C) <= 0) {
                q2 = 1;
                F16(0x6D32) = 15;
            }
            break;
        case 15:
            { Obj *e = h; i32 id = 0x889; ScreenFade_StartTowardFull(&e->m, id, 1, 0); }
            o2 = SceneContext_GetTaskQueue(p);
            vt = VT(o2);
            ((void (*)(void *, void *))vt[4])(o2, h);
            F16(0x6D32) = 16;
            break;
        case 16:
            {
                i32 x = h->f0;
                if ((-x | x) >= 0)
                    q3 = 1;
            }
            break;
        }

        if (q1 != 0) {
            if (BIT2(0x6AB4)) {
                func_0805E5A4(p + 0x6AA0, 0x192);
                q1 = 0;
            }
        }

        { sw = v6; switch (sw) {
        case 1:
            func_0805E5A4(p + 0x6AC0, 0x370);
            SoundManager_PlaySongById(p + 0xC, 0xA9);
            v6 = 2;
            break;
        case 2:
            if (BIT2(0x6AD4))
                SoundManager_Unresolved_08008B90(p + 0xC, 0xA9);
            break;
        case 3:
            if (BIT2(0x6AD4)) {
                func_0805E5A4(p + 0x6AC0, 0x338);
                v6 = 0;
            }
            break;
        }

        } { sw = v10; switch (sw) {
        case 1:
            if (F32(0x6B18) > 0xBC0000) {
                F32(0x6B18) -= 0x6000;
                break;
            }
        case 2:
            func_0805E5A4(p + 0x6B00, 0x2B6);
            F32(0x6B18) = 0xBC0000;
            v10 = 0;
            break;
        }

        } { sw = v8; switch (sw) {
        case 1:
            if (F32(0x6B38) < 0x400000) {
                F32(0x6B38) += 0x8000;
                break;
            }
        case 2:
            func_0805E5A4(p + 0x6B20, 0x928);
            F32(0x6B38) = 0x400000;
            do { v8 = 0; } while (0);
            break;
        }

        } switch (F8(0x6C6C)) {
        case 1:
            F32(0x6B5C) += 0x10000;
            F32(0x6B7C) = F32(0x6B5C);
            F32(0x6B58) -= 0x10000;
            F32(0x6B78) += 0x10000;
            if (F32(0x6B5C) >= 0x600000)
                F8(0x6C6C) = 2;
            break;
        case 2:
            F32(0x6B5C) += 0x10000;
            F32(0x6B7C) = F32(0x6B5C);
            F32(0x6B58) += 0x10000;
            F32(0x6B78) -= 0x10000;
            if (F32(0x6B5C) < 0x940000)
                break;
            F8(0x6C6C) = 3;
        case 3:
        case 9:
            F32(0x6B58) = 0x1C0000;
            F32(0x6B78) = 0xD40000;
            F32(0x6B7C) = F32(0x6B5C) = 0x940000;
            if (F8(0x6C6C) == 3) {
                do { cnt = 0x1E; } while (0);
            } else {
                func_0805E5A4(p + 0x6B40, 0x71C);
                func_0805E5A4(p + 0x6B60, 0x71C);
                cnt = 0;
            }
            F8(0x6C6C) = 4;
        case 4:
            { sw = (cnt << 24) + 0xFF000000;
            cnt = (u32)sw >> 24;
            if (sw < 0) {
                func_0805E5A4(p + 0x6B40, 0x71C);
                func_0805E5A4(p + 0x6B60, 0x71C);
                F8(0x6C6C) = 5;
            } }
            break;
        }

        { u16 c2; *(u16 *)((u8 *)SceneContext_GetDisplayRegs(p) + 0x10) = (v = (c2 = F16(0x6D30)), c2); }
        { u16 c2; *(u16 *)((u8 *)SceneContext_GetDisplayRegs(p) + 0x14) = (v = (c2 = F16(0x6D30)), c2); }
        { u16 c2; *(u16 *)((u8 *)SceneContext_GetDisplayRegs(p) + 0x18) = (v = (c2 = F16(0x6D30)), c2); }
        { u16 c2; *(u16 *)((u8 *)SceneContext_GetDisplayRegs(p) + 0x1C) = (v = (c2 = F16(0x6D30)), c2); }
        IntroScene_RunSegment(p);
    } while (q3 == 0);

    {
        Obj *e = h;
        if (e)
            ((void (*)(void *, void *))VT(e)[3])(e, (void *)3);
    }
    return q2;
}
