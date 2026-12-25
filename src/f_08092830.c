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

#define SEL (*(u8**)(p+0x8C))
#define F92(p,o) (*(u32*)((u8*)(p)+(o)))
typedef struct __attribute__((packed)){u8 value;u8 empty[0];} Flag92;
void func_08092220(u8 *, i32);
u8 *func_080005D4(i32);
void func_08000608(u8 *);
void TilePaletteManager_PalettePool_Release(u8 *, i32);
void TilePaletteManager_PalettePool_ReleaseHandle(u8 *, i32);
void TilePaletteManager_Unresolved_080079F0(u8 *, i32);
void TilePaletteManager_TilePool_ReleaseHandle(u8 *, i32);
void SceneContext_SetDisplayFlagAndWait(u8 *);
void SceneContext_UpdateFrame(u8 *);
void SceneContext_InputUpdateKeys(u8 *);
i32 SceneContext_InputGetNewKeys(u8 *);
u32 SceneContext_InputGetRepeatKeys(u8 *);
i32 SceneContext_GetTransferQueue(u8 *);
u16 *SceneContext_GetDisplayRegs(u8 *);
u8 *SceneContext_GetTaskQueue(u8 *);
void SoundManager_PlaySongById(u8 *, i32);
void ScreenFade_StateConstruct(u8 *, void *);
void ScreenFade_StartTowardZero(u8 *, i32, i32, i32);
void ScreenFade_StartTowardFull(u8 *, i32, i32, i32);
i32 func_0800F5D8(i32);
void func_08050B54(u8 *, i32, i32, i32);
i32 func_08050B7C(u8 *);
void func_08050BDC(u8 *, i32);
void func_08050BE8(u8 *);
void func_08092170(u8 *, i32);
void func_0809240C(u8 *, i32);
void func_0809253C(u8 *, i32);
void func_0809279C(u8 *, i32);
u8 *func_080CA7D4(u8 *, i32, u8 *, i32, i32,Flag92);
void func_080CA8A0(u8 *);
u8 *func_080CB96C(u8 *, i32, u8 *, i32, i32,Flag92);
void func_080CBB20(u8 *);
u8 *func_080CD1C0(u8 *, u8 *, i32);
void func_080CD254(u8 *);
void func_080CD318(u8 *);
void func_080CD410(u8 *);
void func_080CD4E0(u8 *);
void func_080CD58C(u8 *);
void func_080CDAA4(u8 *);
void func_080CDAD4(u8 *);
u8 *func_080CE410(u8 *, u8 *);
void func_080D30CC(void *,i32,void *);

static inline void Own92(u8 **slot,u8 *value){u8 *old=*slot;if(value!=old){if(old)func_080D30CC(old,3,(void*)F92(F92(old,0x210),8));}*slot=value;}
static inline void Msg92(u8 *m,i32 t){func_08050B54(m,t,0,0);}
static inline void OwnA(u8 **s,u8 *n){u8 *old=*s;if(n!=old&&old){u8 *m;F92(old,0x24)=0x080E4E68;m=old+0x1C;TilePaletteManager_PalettePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_PalettePool_Release(m,2);m-=8;TilePaletteManager_TilePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_Unresolved_080079F0(m,2);func_08000608(old);}*s=n;}
static inline void OwnB(u8 **s,u8 *n){u8 *old=*s;if(n!=old&&old){u8 *m=old+0x74;TilePaletteManager_PalettePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_PalettePool_Release(m,2);m-=8;TilePaletteManager_TilePool_ReleaseHandle(m,F92(m,4));TilePaletteManager_Unresolved_080079F0(m,2);F92(old,4)=0x080E4E68;func_08000608(old);}*s=n;}
static inline u16 setH(i16 *t,u16 v){*t=v;return v;}
static inline i32 busy(u8 *o){u32 v=*(u32*)o;return (i32)(-v|v);}
static inline void dispatch(u8 *q,u8 **slot){u8 *vt=*(u8**)(q+8);u8 *a=*slot;void *fn=*(void**)(vt+16);func_080D30CC(q,(i32)a,fn);}

void func_08092830(u8 *p) {
    i32 day;
    struct {i16 v; struct{u8 q[3];} e[0];} sp8;
    struct {u8 *o; struct{u8 q[3];} e[0];} objv;
#define obj objv.o
    i32 done;
    i32 confirmed;
    u32 b;
    i32 cur;

    SceneContext_SetDisplayFlagAndWait(p);
    func_080CDAA4(p);
    day = func_0800F5D8(F92(p,0x104));
    {
        u8 *m = func_080005D4(0x29C);
        i32 a = SceneContext_GetTransferQueue(p);
        u8 *c = SceneContext_GetTaskQueue(p);
        Own92((u8**)(p+0x78), func_080CA7D4(m, a, c, day, 0x080FFDD8, (Flag92){1}));
    }
    func_080CA8A0((u8*)F92(p,0x78));
    func_08092170(p, day);
    {
        u8 *m = func_080005D4(0x32C);
        i32 a = SceneContext_GetTransferQueue(p);
        u8 *c = SceneContext_GetTaskQueue(p);
        Own92((u8**)(p+0x7C), func_080CB96C(m, a, c, day, 0x080FFDE0, (Flag92){1}));
    }
    func_080CBB20((u8*)F92(p,0x7C));
    func_08092220(p, day);
    OwnA((u8**)(p+0x8C), func_080CD1C0(func_080005D4(0x8C), p, 1));
    OwnB((u8**)(p+0x90), func_080CE410(func_080005D4(0x88), p));
    func_0809240C(p, F92(SEL,4));
    {u16 *r = SceneContext_GetDisplayRegs(p); i16 *t = &sp8.v; *t = 0x3F; r[40] = 0x3F;}
    {
        u8 *c = func_080005D4(16);
        u16 *q = SceneContext_GetDisplayRegs(p);
        F92(c,0) = 0;
        F92(c,4) = 0;
        F92(c,8) = 0x080E4FC0;
        ScreenFade_StateConstruct(c + 12, q);
        obj = c;
        ScreenFade_StartTowardZero(c + 12, 0x889, 1, 1);
    }
    dispatch(SceneContext_GetTaskQueue(p), &obj);
    done = 0;
    confirmed = 0;
top:
    SceneContext_UpdateFrame(p);
    SceneContext_InputUpdateKeys(p);
    func_080CDAD4(p);
    b = (u32)busy(obj) >> 31;
    if (b) goto top;
    if (done) goto out;
    cur = F92(SEL,4);
    switch ((i32)F92(p,0x108)) {
    case 0:
        if ((u16)(SceneContext_InputGetRepeatKeys(p) & 0x40)) { func_080CD254(SEL); goto snd; }
        if ((u16)(SceneContext_InputGetRepeatKeys(p) & 0x80)) { func_080CD318(SEL); goto snd; }
        if ((u16)(SceneContext_InputGetRepeatKeys(p) & 0x10)) { func_080CD4E0(SEL); goto snd; }
        if ((u16)(SceneContext_InputGetRepeatKeys(p) & 0x20)) { func_080CD410(SEL); goto snd; }
        {
            i32 hit = 0; u32 k, m;
            if ((k = SceneContext_InputGetRepeatKeys(p) >> 8, m = 1, m &= k) || (k = SceneContext_InputGetRepeatKeys(p) >> 8, m = 2, m &= k)) hit = 1;
            if (hit) {
                func_080CD58C(SEL);
            snd:
                SoundManager_PlaySongById(p + 12, 0xCB);
            } else if ((u16)(SceneContext_InputGetNewKeys(p) & 1)) {
                func_0809253C(p, F92(SEL,4));
            } else if ((u16)(SceneContext_InputGetNewKeys(p) & 2)) {
                u8 *m = p + 0x80;
                Msg92(m, 0x080FFDE8);
                func_08050BDC(m, 0x43);
                confirmed = 1;
                F92(p,0x108) = 2;
            }
        }
        if (cur != F92(SEL,4)) func_0809240C(p, F92(SEL,4));
        break;
    case 1:
        if (F92(p,0x88) == 3) {
            u8 *m = p + 0x80;
            i32 r = func_08050B7C(m);
            switch (r) {
            case 1:
                Msg92(m, 0x080FFE18);
                func_08050BDC(m, 0x43);
                func_0809279C(p, F92(SEL,4));
                confirmed = 1;
                F92(p,0x108) = 2;
                break;
            case 2:
                Msg92(m, 0x080FFE48);
                func_08050BDC(m, 0x43);
                F92(p,0x108) = r;
                break;
            }
        }
        break;
    case 2:
        if (F92(p,0x88) == 3) {
            func_08050BE8(p + 0x80);
            if (confirmed) {
                if (busy(obj) >= 0) {
                    done = 1;
                    ScreenFade_StartTowardFull(obj + 12, 0x889, 1, 1);
                    dispatch(SceneContext_GetTaskQueue(p), &obj);
                }
                F92(p,0x108) = b;
            } else {
                func_0809240C(p, F92(SEL,4));
            }
            F92(p,0x108) = 0;
        }
        break;
    }
    goto top;
out:
    func_080D30CC(obj, 3, (void*)F92(F92(obj,8),12));
}
