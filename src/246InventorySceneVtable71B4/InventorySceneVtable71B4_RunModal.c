/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed)) {u8 value; u8 empty[0];} FlagE;
#define FW(p,o) (*(i32*)((u8*)(p)+(o)))
extern u8 D_080E4FC0[], func_080FFA30[], func_080FFAA0[], func_080FFA9C[];
u8 *func_080005D4(i32);
void func_08000608(u8 *);
void TilePaletteManager_PalettePool_Release(u8 *, i32);
void TilePaletteManager_PalettePool_ReleaseHandle(u8 *, i32);
void TilePaletteManager_Unresolved_080079F0(u8 *, i32);
void TilePaletteManager_TilePool_ReleaseHandle(u8 *, i32);
void SceneContext_SetDisplayFlagAndWait(u8 *);
void SceneContext_UpdateFrame(u8 *);
void SceneContext_InputUpdateKeys(u8 *);
u32 SceneContext_InputGetNewKeys(u8 *);
u32 SceneContext_InputGetRepeatKeys(u8 *);
i32 SceneContext_GetTransferQueue(u8 *);
u16 *SceneContext_GetDisplayRegs(u8 *);
u8 *SceneContext_GetTaskQueue(u8 *);
void SoundManager_PlaySongById(u8 *, i32);
void ScreenFade_StateConstruct(u8 *, void *);
void ScreenFade_StartTowardZero(u8 *, i32, i32, i32);
void ScreenFade_StartTowardFull(u8 *, i32, i32, i32);
i32 func_0800F5D8(i32);
i32 func_08050B7C(u8 *);
void func_08050B98(u8 *, void *, void *, i32, i32, i32, i32, i32);
void func_0808C1A4(u8 *, i32);
void func_0808C380(u8 *, i32);
void func_0808C434(u8 *, i32);
void func_0808C418(u8 *);
void func_0808C3FC(u8 *);
u8 func_0808CA04(u8 *, i32, i32);
u8 func_0808C510(u8 *, i32, i32);
void func_0808D894(u8 *, i32, i32);
void func_0808DF84(u8 *, i32);
void func_0808E19C(u8 *, i32);
u8 *func_080CA7D4(u8 *, i32, u8 *, i32, void *, FlagE);
void func_080CA8A0(u8 *);
u8 *func_080CB96C(u8 *, i32, u8 *, i32, void *, FlagE);
void func_080CBB20(u8 *);
u8 *func_080CD1C0(u8 *, u8 *, i32);
void func_080CD254(u8 *);
void func_080CD318(u8 *);
void func_080CD410(u8 *);
void func_080CD4E0(u8 *);
void func_080CD58C(u8 *);
void func_080CDAA4(u8 *);
void func_080CDAD4(u8 *);
u8 *func_080CDB0C(u8 *, u8 *);
void func_080CDBEC(u8 *, i32);
void func_080CDDA8(u8 *);
u8 *func_080CE410(u8 *, u8 *);
void func_080CE494(u8 *, i32, i32);
void func_080CE4E0(u8 *);
i32 func_080CE860(u8 *);
i32 func_080CE864(u8 *);
void func_080D30CC(void *, i32, void *);

static inline void OwnW(u8 **slot,u8 *value){u8 *old=*slot;if(value!=old){if(old)func_080D30CC(old,3,(void*)FW(FW(old,0x210),8));}*slot=value;}
static inline void OwnA(u8 **const s,u8 *const n,u8 ***const o){u8 *old=*s;*o=s;if(n!=old&&old){u8 *m;FW(old,0x24)=0x080E4E68;m=old+0x1C;TilePaletteManager_PalettePool_ReleaseHandle(m,FW(m,4));TilePaletteManager_PalettePool_Release(m,2);m-=8;TilePaletteManager_TilePool_ReleaseHandle(m,FW(m,4));TilePaletteManager_Unresolved_080079F0(m,2);func_08000608(old);}*s=n;}
static inline void OwnB(u8 **const s,u8 *const n,u8 ***const o){u8 *old=*s;*o=s;if(n!=old&&old){u8 *m=old+0x74;TilePaletteManager_PalettePool_ReleaseHandle(m,FW(m,4));TilePaletteManager_PalettePool_Release(m,2);m-=8;TilePaletteManager_TilePool_ReleaseHandle(m,FW(m,4));TilePaletteManager_Unresolved_080079F0(m,2);FW(old,4)=0x080E4E68;func_08000608(old);}*s=n;}
#define KA(m) ({u32 kk=SceneContext_InputGetRepeatKeys(p); u32 mm=(m); do{kk&=mm;}while(0); kk;})
#define KP(m) ({u32 kk=SceneContext_InputGetNewKeys(p); u32 mm=(m); do{kk&=mm;}while(0); kk;})
static inline void OwnD(u8 **const s,u8 *const n,u8 ***const o){u8 *old=*s;*o=s;if(n!=old&&old)func_080CDBEC(old,3);*s=n;}
static inline i32 busy(u8 *o){u32 v=*(u32*)o;return (i32)(-v|v);}
static inline void dispatch(u8 *q,u8 **slot){u8 *vt=*(u8**)(q+8);u8 *a=*slot;void *fn=*(void**)(vt+16);func_080D30CC(q,(i32)a,fn);}

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void func_0808E23C(u8 *p) {
    i32 kind;
    struct {i16 v; struct{u8 q[3];} e[0];} sp10;
    struct {u8 *o; struct{u8 q[3];} e[0];} objv;
#define obj objv.o
    u8 **detail;
    u8 **list;
    u8 **other;
    i32 done;
    i32 prev;

    SceneContext_SetDisplayFlagAndWait(p);
    func_080CDAA4(p);
    kind = func_0800F5D8(FW(p,0x100));
    {
        u8 *m = func_080005D4(0x29C);
        i32 a = SceneContext_GetTransferQueue(p);
        u8 *c = SceneContext_GetTaskQueue(p);
        OwnW((u8**)(p+0x78), func_080CA7D4(m, a, c, kind, func_080FFAA0 + 4, (FlagE){1}));
    }
    func_080CA8A0(*(u8**)(p+0x78));
    func_0808C1A4(p, kind);
    {
        u8 *m = func_080005D4(0x32C);
        i32 a = SceneContext_GetTransferQueue(p);
        u8 *c = SceneContext_GetTaskQueue(p);
        OwnW((u8**)(p+0x7C), func_080CB96C(m, a, c, 8, func_080FFAA0 + 12, (FlagE){0}));
    }
    func_080CBB20(*(u8**)(p+0x7C));
    {
        OwnD((u8**)(p+0x94), func_080CDB0C(func_080005D4(200), p), &detail);
    }
    func_0808C380(p, FW(*detail,0xBC));
    func_080CDDA8(*detail);
    OwnA((u8**)(p+0x8C), func_080CD1C0(func_080005D4(0x8C), p, 1), &list);
    OwnB((u8**)(p+0x90), func_080CE410(func_080005D4(0x88), p), &other);
    do{func_0808C434(p, FW(*list,4));}while(0);
    {u16 *r = SceneContext_GetDisplayRegs(p); i16 *t = &sp10.v; *t = 0x3F; r[40] = 0x3F;}
    {
        u8 *c = func_080005D4(16);
        u16 *q = SceneContext_GetDisplayRegs(p);
        FW(c,0) = 0;
        FW(c,4) = 0;
        *(u8**)(c+8) = D_080E4FC0;
        ScreenFade_StateConstruct(c + 12, q);
        obj = c;
        ScreenFade_StartTowardZero(c + 12, 0x889, 1, 1);
    }
    dispatch(SceneContext_GetTaskQueue(p), &obj);
    done = 0;
top:
    SceneContext_UpdateFrame(p);
    SceneContext_InputUpdateKeys(p);
    func_080CDAD4(p);
    if (busy(obj) < 0) goto top;
    if (done) goto out;
    do{prev = FW(*list,4);}while(0);
    switch ((u32)FW(p,0x108)) {
    case 0:
        if (KA(0x40)) {
            i32 t = FW(*list,4);
            if (t > 9) if (t <= 13) func_0808C418(p);
            do{func_080CD254(*list);}while(0);
            goto snd;
        }
        if (KA(0x80)) {
            if (FW(*list,4) > 13) func_0808C3FC(p);
            do{func_080CD318(*list);}while(0);
            goto snd;
        }
        if (KA(0x10)) { do{func_080CD4E0(*list);}while(0); goto snd; }
        if (KA(0x20)) { do{func_080CD410(*list);}while(0); goto snd; }
        {
            i32 hit = 0; u32 k, m;
            if ((k = SceneContext_InputGetRepeatKeys(p) >> 8, m = 1, m &= k) || (k = SceneContext_InputGetRepeatKeys(p) >> 8, m = 2, m &= k)) hit = 1;
            if (hit) {
                do{func_080CD58C(*list);}while(0);
            snd:
                SoundManager_PlaySongById(p + 12, 0xCB);
            } else if (KP(1)) {
                u8 *b = *other;
                if (b[0x84] == 0) {
                    i32 t = FW(*list,4);
                    if (t <= 8) func_080CE494(b, t, 0);
                    else func_080CE494(b, t, FW(*detail,0xBC));
                } else {
                  i32 t4 = FW(*list,4);
                  if (t4 == func_080CE860(b)) {
                    if (func_080CE860(*other) > 9) {
                        i32 d = FW(*detail,0xBC);
                        if (d != func_080CE864(*other)) {
                            if (func_0808CA04(p, func_080CE860(*other), FW(*list,4))) {
                                do{func_0808C434(p, FW(*list,4));}while(0);
                                SoundManager_PlaySongById(p + 12, 0xC5);
                                do{func_080CE4E0(*other);}while(0);
                            } else if (FW(p,0x108) != 1) SoundManager_PlaySongById(p + 12, 0xC7);
                            goto done0;
                        }
                    }
                    {
                        i32 t = func_080CE860(*other);
                        if (func_0808C510(p, t, func_080CE864(*other))) {
                            do{func_0808C434(p, FW(*list,4));}while(0);
                            SoundManager_PlaySongById(p + 12, 0xC5);
                            func_080CE4E0(*other);
                        } else {
                            if (FW(p,0x108) != 1) SoundManager_PlaySongById(p + 12, 0xC7);
                        }
                    }
                    done0:;
                } else {
                    if (func_0808CA04(p, func_080CE860(*other), FW(*list,4))) {
                        do{func_0808C434(p, FW(*list,4));}while(0);
                        SoundManager_PlaySongById(p + 12, 0xC5);
                        func_080CE4E0(*other);
                    } else if (FW(p,0x108) != 1) SoundManager_PlaySongById(p + 12, 0xC7);
                  }
                }
            } else if (KP(2)) {
                u8 *b = *other;
                if (b[0x84]) func_080CE4E0(b);
                else if (busy(obj) >= 0) {
                    done = 1;
                    {i32 id=0x889; ScreenFade_StartTowardFull(obj + 12, id, 1, 1);}
                    dispatch(SceneContext_GetTaskQueue(p), &obj);
                }
            } else if (KP(8)) {
                do{func_0808DF84(p, FW(*list,4));}while(0);
            }
        }
        if (prev != FW(*list,4)) func_0808C434(p, FW(*list,4));
        break;
    case 1:
        if (FW(p,0x88) == 3) {
            func_08050B98(p + 0x80, func_080FFA30 + 0x64, func_080FFA9C, 0, 0, 0, 0, 0);
            FW(p,0x108) = 2;
        }
        break;
    case 2:
        if (FW(p,0x88) == 3) {
            i32 r = func_08050B7C(p + 0x80);
            switch (r) {
            case 1: do{func_0808D894(p, func_080CE860(*other), FW(*list,4));}while(0); break;
            case 2: func_080CE4E0(*other); break;
            }
            goto tail4;
        }
        break;
    case 3:
        if (FW(p,0x88) == 3) {
            {u32 z=HZ(p); if(z){FW(p,0x104)=0;}}
            if (func_08050B7C(p + 0x80) == 1) func_0808E19C(p, FW(*list,4));
            do{func_0808C434(p, FW(*list,4));}while(0);
            FW(p,0x108) = 0;
        }
        break;
    case 4:
        if (FW(p,0x88) == 3) {
        tail4:
            do{func_0808C434(p, FW(*list,4));}while(0);
            FW(p,0x108) = 0;
        }
        break;
    }
    goto top;
out:
    func_080D30CC(obj, 3, (void*)FW(FW(obj,8),12));
}
