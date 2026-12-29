/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SceneContext_SetDisplayFlagAndWait(void *);
u16 *SceneContext_GetDisplayRegs(void *);
void *func_080005D4(u32);
void *ScreenFade_StateConstruct(void **, void *);
void ScreenFade_StartTowardZero(void *, i16, i32, i32);
void ScreenFade_StartTowardFull(void *, i16, i32, i32);
void func_08054CD0(void *);
void func_08054FF4(void *);
void SoundManager_PlaySongById(void *, i32);
void SceneContext_UpdateFrame(void *);
void SceneContext_InputUpdateKeys(void *);
u32 SceneContext_InputGetNewKeys(void *);
void func_08054E3C(void *, i32);
void func_08055654(void *);
i32 SceneContext_GetTransferQueue(void *);
i32 SceneContext_GetTaskQueue(void *);
void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
void func_08052068(i32, void *, i32);
void func_08052078(i32, void *, i32);
void func_0809ACA4(void *);
void func_080533C4(void *);
i32 func_080536F0(void *);
void *func_080CFA7C(u32);
void func_080CFAE4(void *);
void *func_080D3378(i32);
int func_080D099C(void);
extern u32 D_080E4FC0[];

typedef struct {
    u8 pad0[8];
    u8 *base;
    u8 padC[0x18 - 0xC];
    void *player18;
    void *player1c;
    u8 pad20[0x34C - 0x20];
    u8 f34C;
    u8 pad34D[0x464 - 0x34D];
    u8 f464;
    u8 pad465[0x558 - 0x465];
    u8 gfx[0x1800];
    u8 idx1D58;
    u8 cnt1D59;
    u8 pad1D5A[0x225C - 0x1D5A];
    i32 f225C;
    u8 pad2260[4];
    u16 f2264, f2266;
    i32 f2268, f226C;
    u8 pad2270[0x2288 - 0x2270];
    u16 f2288, f228A, pad228C, f228E, f2290, f2292;
    u8 pad2294[0x22C0 - 0x2294];
    u16 f22C0, f22C2, f22C4, f22C6, f22C8, f22CA;
    u8 f22CC, f22CD, f22CE;
    u8 pad22CF[0x22D8 - 0x22CF];
    u16 f22D8;
    u8 pad22DA[2];
    u8 f22DC;
    u8 pad22DD;
    u16 f22DE;
    u8 pad22E0[0x2321 - 0x22E0];
    u8 f2321;
    u16 f2322;
    u8 f2324, f2325, f2326;
    u8 pad2327;
    u16 f2328, f232A, f232C, f232E, f2330;
} UI;
#define CHK(f,o) typedef char chk_##f[((unsigned)&((UI*)0)->f==o)?1:-1];
CHK(f225C,0x225C) CHK(f2264,0x2264) CHK(f2268,0x2268) CHK(f2288,0x2288) CHK(f228E,0x228E) CHK(f2292,0x2292) CHK(f22C0,0x22C0) CHK(f22CE,0x22CE) CHK(f22D8,0x22D8) CHK(f22DC,0x22DC) CHK(f22DE,0x22DE) CHK(f2321,0x2321) CHK(f2322,0x2322) CHK(f2326,0x2326) CHK(f2328,0x2328) CHK(f2330,0x2330) CHK(cnt1D59,0x1D59) CHK(f464,0x464)

typedef struct { u32 a:10; u32 b:3; u32 c:8; } BF;
typedef struct { u8 pad[0x1C9C]; BF bf; } Base;
typedef void (*RecFn)(void *, i32);
typedef void (*DlgFn)(void *, void *);
typedef struct { i32 a, b; RecFn *vt; void *sub; } Rec;
typedef struct { i32 pad[2]; DlgFn *vt; } Dlg;
typedef struct { i32 f0, f1, f2, f3; } Elem;
typedef struct { Elem *x; i32 y; } W;
typedef struct { u8 a; u8 pad; u16 b; } SortRec;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
typedef struct { RecFn *vt; } Obj;

typedef struct {
    u16 h;
    Rec *rec;
    Elem v;
    SortRec sel;
    u32 count;
    u32 one;
    W w;
} Frame;

typedef struct {
    Elem *pd;
    W *pw;
    Elem *pos;
} Ptrs;


static inline Elem *VBegin(Vec *v) { return v->begin; }

static inline void DestroyR(Elem *last, Elem *first) {
    for (; first != last; ++first) ;
}

static inline void Construct(Elem *p, Elem *v) {
    if (p != 0) *p = *v;
}

static inline void *MallocAlloc(u32 n) {
    void *r = func_080CFA7C(n);
    if (r == 0) r = func_080D3378(n);
    return r;
}

static inline Elem *AllocElems(u32 n) {
    return n != 0 ? (Elem *)MallocAlloc(n * sizeof(Elem)) : 0;
}

static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; ++first, ++result) Construct(result, first);
    return result;
}

static inline Elem *UFillN(Elem *first, u32 n, Elem *x) {
    Elem *cur = first;
    for (; n > 0; --n, ++cur) Construct(cur, x);
    return cur;
}

static inline void VSet(Vec *v, Elem *s, Elem *f, Elem *e) {
    v->begin = s;
    v->end = f;
    v->cap = e;
}

static inline u32 *MaxRef(u32 *a, u32 *b) {
    return *a < *b ? b : a;
}

static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; ++first) ;
}

static inline void Dealloc(Elem *p) {
    if (p != 0) func_080CFAE4(p);
}

static inline Elem *MakeUpload(Elem *e, i32 s, i32 d, i32 n) {
    DmaTransfer_BuildCopyDescriptor(e, s, d, n);
    return e;
}

void **func_08052714(void **arg0, UI *ui) {
    Frame fr;
    u32 sp30;
    i32 flag34;
    i32 flag38;
    Elem *pd;
    W *pw;
    Elem *pos;
    Vec *v;
    i32 len;
    i32 bytes;
    Elem *mem;
    Elem *cur;
    Elem *dst;
    Elem *finish;
    u16 *scr0;

    sp30 = 0;
    SceneContext_SetDisplayFlagAndWait(ui);
    {
        u16 *scr = SceneContext_GetDisplayRegs(ui);
        fr.h = 0xBF;
        scr[0x28] = fr.h;
    }
    {
        u16 *scr = SceneContext_GetDisplayRegs(ui);
        fr.h = 0x10;
        scr[0x2A] = fr.h;
    }
    {
        Rec *tmp;
        u16 *scr;
        tmp = func_080005D4(0x10);
        scr = SceneContext_GetDisplayRegs(ui);
        tmp->a = sp30;
        tmp->b = sp30;
        tmp->vt = (RecFn *)D_080E4FC0;
        ScreenFade_StateConstruct(&tmp->sub, scr);
        fr.rec = tmp;
    }
    func_08054CD0(ui);
    func_08054FF4(ui);
    ui->f228A = 0x33B;
    SoundManager_PlaySongById((u8 *)ui + 0x18, 0x21);
    ui->f2328 = sp30;
    flag34 = 0;
    flag38 = 0;
    pd = &fr.v;
    pw = &fr.w;
    do {
        SceneContext_UpdateFrame(ui);
        SceneContext_InputUpdateKeys(ui);
        func_080D099C();
        if (ui->f2321 & 2) {
            if ((u16)(SceneContext_InputGetNewKeys(ui) & 8)) {
                ui->f2321 = ui->f2321 ^ 1;
                SoundManager_PlaySongById((u8 *)ui + 0x1c, 0xb8);
            }
            if (ui->f2321 & 1) {
                func_08055654(ui);
                continue;
            }
        }
        switch ((i16)ui->f2328) {
        case 0:
        case 10: {
            Dlg *dlg;
            ui->f2268 = 0xC0 << 0xF;
            ui->f226C = 0xA0 << 0xF;
            ui->f2290 = 0;
            ui->f228E = 0;
            ui->f2288 = 0x33B;
            ui->f2330 = 0;
            ui->f22D8 = 0x8F;
            ui->f22C4 = 0;
            if (flag38 == 1) {
                func_08054E3C(ui, (i16)ui->f2264);
                ui->f2328 = 0xB;
            } else {
                func_08054E3C(ui, 0x80);
                ui->f2328 = 1;
            }
            ui->f34C = 0;
            ui->f22C2 = 0;
            ui->f232A = 0;
            ui->f22C0 = 0;
            ui->f2292 = 0;
            { Rec *r = fr.rec; i32 id = 0x889; ScreenFade_StartTowardZero(&r->sub, id, 1, 1); }            dlg = (Dlg *)SceneContext_GetTaskQueue(ui);
            dlg->vt[4](dlg, fr.rec);
            break;
        }
        case 1: {
            u8 t;
            t = fr.rec->a != 0;
            if (t != 0) break;
            ui->f232C = t;
            if (flag38 == 0) {
                ui->f2328 = 2;
                break;
            }
            ui->f2328 = 3;
            break;
        }
        case 2:
            if ((i16)ui->f232C != 2) break;
            if ((i16)ui->f232E == 1) {
                ui->f2321 = 0;
                flag38 = 1;
                ui->f2328 = 0x1B;
            } else {
                ui->f232A = 4;
                ui->f2328 = 3;
            }
            break;
        case 3:
            if ((i16)ui->f232C != 2) break;
            ui->f232A = 4;
            ui->f2328 = 4;
            break;
        case 4:
            if ((i16)ui->f22DE > 2 && (i16)ui->f22D8 <= 0x6F) {
                ui->f2321 = 1;
                ui->f232C = 0;
                ui->f2328 = 5;
            }
            break;
        case 5:
            if ((i16)ui->f232C != 2) break;
            ui->f232C = 0;
            ui->f2328 = 6;
            break;
        case 6:
            if ((i16)ui->f232C != 2) break;
            ui->f232C = 0;
            if (ui->f2324 == 0) {
                ui->f2328 = 7;
            } else {
                ui->f2328 = 8;
            }
            break;
        case 7:
        case 8:
        case 9:
            if ((i16)ui->f232C != 2) break;
            if ((i16)ui->f232E == 0) {
                flag38 = 1;
            } else {
                ui->f2321 = 0;
                ui->f232A = 2;
                flag38 = 2;
            }
            ui->f2328 = 0x1B;
            break;
        case 11: {
            u8 t;
            t = fr.rec->a != 0;
            if (t != 0) break;
            ui->f2321 = t;
            ui->f232A = 2;
            ui->f2322 = 0x3C;
            ui->f2328 = 0xC;
            break;
        }
        case 12:
            ui->f2322 = ui->f2322 - 1;
            if ((i16)ui->f2322 < 0) {
                SoundManager_PlaySongById((u8 *)ui + 0x1c, 0xBB);
                ui->f22D8 = 0x8F;
                ui->f2322 = 0x3C;
                ui->f225C = 1;
                ui->f2328 = ui->f2328 + 1;
            }
            break;
        case 13:
            ui->f2322 = ui->f2322 - 1;
            if ((i16)ui->f2322 < 0) {
                ui->f225C = 0;
                ui->f232A = 4;
                ui->f2328 = ui->f2328 + 1;
            }
            break;
        case 14:
            if ((u16)(SceneContext_InputGetNewKeys(ui) & 1)) {
                ui->f2328 = 0x10;
                ui->f2321 = 2;
            }
            break;
        case 15:
            break;
        case 16: {
            i32 n;
            if (sp30 == 0) break;
            ui->f2321 = 0;
            switch ((i16)(ui->f2290 - 1)) {
            case 0:
            case 1:
                if ((i16)ui->f22D8 < (i32)ui->f22DC) {
                    ui->f2264 = ui->f2264 + 2;
                } else {
                    ui->f2264 = ui->f2264 + 1;
                }
                if ((i16)ui->f2264 > 0xFA) ui->f2264 = 0xFA;
                SoundManager_PlaySongById((u8 *)ui + 0x1c, 0xBC);
                ui->f2322 = 0x3C;
                ui->f225C = 3;
                ui->f2328 = 0x11;
                break;
            case 2:
            case 3:
            case 4:
            case 6:
                if ((i16)ui->f22D8 < (i32)ui->f22DC + 0x10) {
                    ui->f2266 = (i16)ui->f2266 > 0 ? ui->f2266 - 1 : 0;
                }
                SoundManager_PlaySongById((u8 *)ui + 0x1c, 0xB7);
                ui->f2322 = 0x3C;
                ui->f225C = 2;
                ui->f2328 = 0x13;
                break;
            case 5:
                ui->f232C = 0;
                ui->f2328 = 0x1A;
                break;
            case 7:
                SoundManager_PlaySongById((u8 *)ui + 0x1c, 0xBC);
                ui->f232C = 0;
                ui->f2328 = 0x14;
                break;
            case 8:
                SoundManager_PlaySongById((u8 *)ui + 0x1c, 0xB7);
                ui->f232C = 0;
                ui->f2328 = 0x15;
                break;
            }
            break;
        }
        case 17:
            ui->f2322 = ui->f2322 - 1;
            if ((i16)ui->f2322 < 0) {
                ui->f225C = 0;
                ui->f2322 = 0x80;
                if ((i16)ui->f22C4 > (i16)ui->f22C6) ui->f22C6 = ui->f22C4;
                if (ui->f2324 == 0) {
                    ui->f22CD = 1;
                } else if (ui->f2325 == 0) {
                    ui->f22CD = 2;
                    ui->f22C8 = ui->f22C4;
                } else {
                    ui->f22CD = 4;
                    ui->f22CA = ui->f22C4;
                }
                ui->f22CE = 0;
                ui->f2328 = 0x12;
            }
            break;
        case 18:
            ui->f2322 = ui->f2322 - 1;
            if ((i16)ui->f2322 < 0) {
                ui->f22CC = 7;
                ui->f22CD = 0;
                ui->f232C = 0;
                ui->f2328 = 0x16;
            }
            break;
        case 19:
            ui->f2322 = ui->f2322 - 1;
            if ((i16)ui->f2322 < 0) {
                ui->f225C = 0;
                ui->f232C = 0;
                ui->f2328 = 0x16;
            }
            break;
        case 20:
            if ((i16)ui->f232C == 2) {
                ui->f464 = 0;
                ui->f232C = 0;
                ui->f2328 = 0x16;
            }
            break;
        case 21:
            if ((i16)ui->f232C == 2) {
                ui->f232C = 0;
                ui->f2328 = 0x16;
            }
            break;
        case 22: {
            i32 n;
            ui->f2326 = ui->f2326 + 1;
            n = ui->f2325 + 1;
            ui->f2325 = n;
            if (ui->f2324 == 0) {
                ui->f2328 = 0x17;
                break;
            }
            if ((u8)n == 1) {
                ui->f2328 = 0x18;
                break;
            }
            ui->f2328 = 0x19;
            break;
        }
        case 23:
            if ((i16)ui->f232C != 2) break;
            if ((i16)ui->f232E == 0) flag38 = 1;
            else flag38 = 0;            ui->f2328 = 0x1B;
            break;
        case 24:
            if ((i16)ui->f232C != 2) break;
            flag38 = 1;
            ui->f2328 = 0x1B;
            break;
        case 25:
        case 26:
            if ((i16)ui->f232C != 2) break;
            flag38 = 0;
            ui->f2328 = 0x1B;
            break;
        case 27: {
            Dlg *dlg;
            { Rec *r = fr.rec; i32 id = 0x889; ScreenFade_StartTowardFull(&r->sub, id, 1, 1); }
            dlg = (Dlg *)SceneContext_GetTaskQueue(ui);
            dlg->vt[4](dlg, fr.rec);
            ui->f2328 = ui->f2328 + 1;
            break;
        }
        case 28: {
            u8 t;
            SortRec *selp;
            SortRec *q;
            i32 best;
            i32 i;
            i32 j;
            u32 m;
            t = fr.rec->a != 0;
            if (t != 0) break;
            if (flag38 != 0) {
                ui->f2328 = t;
                break;
            }
            ((Base *)ui->base)->bf.c = ui->f2264;
            ((Base *)ui->base)->bf.b = ui->f2326 > 6 ? 7 : ui->f2326;
            ((Base *)ui->base)->bf.a = (i16)ui->f22C6;
            if (ui->f2324 == 1) {
                selp = &fr.sel;
                selp->a = (u8)flag38;
                selp->b = (u16)flag38;
                best = 10;
                if ((i16)ui->f22C8 < (i16)ui->f22CA) ui->f22C8 = ui->f22CA;
                for (i = 0; i < 10; i++) {
                    SortRec *p = &fr.sel;
                    func_08052068((i32)(ui->base + 0x2C4C), p, i);
                    if ((i16)p->b > (i16)ui->f22C8) continue;
                    best = i;
                    break;
                }
                if (best <= 9) {
                    if (best < 9) {
                        for (j = 9; j > best; j--) {
func_08052068((i32)(ui->base + 0x2C4C), &fr.sel, j - 1);
func_08052078((i32)(ui->base + 0x2C4C), &fr.sel, j);
                        }
                    }
do { SortRec *p = &fr.sel; p->a = 0; } while (0);
{ u16 v = ui->f22C8; SortRec *s = &fr.sel; s->b = v; func_08052078((i32)(ui->base + 0x2C4C), s, best); }
                    if (best == 0) func_0809ACA4(ui->base + 0x1C70);
                }
            }
            flag34 = 1;
            break;
        }
        }
        sp30 = (u16)func_080536F0(ui);
        SceneContext_GetDisplayRegs(ui)[0xE] = fr.h = ui->f2330;
        if (ui->cnt1D59 <= 0x13) {
            ui->cnt1D59++;
        } else {
            ui->cnt1D59 = (u32)ui >> 16 >> 16;
            ui->idx1D58 = (ui->idx1D58 + 1) & 3;
            {
                Vec *t = (Vec *)SceneContext_GetTransferQueue(ui);
                u8 idx = ui->idx1D58;
                v = t;
                MakeUpload(&fr.v, idx * 0x600 + (i32)ui + 0x558, MEM_VRAM, 0x600);
            }
            {
                Elem *x = pd;
                if (v->end != v->cap) {
                    Construct(v->end, x);
                    ++v->end;
                } else {
                    Elem *pos = v->end;
                    u32 len;
                    Elem *new_start;
                    Elem *new_finish;
                    fr.one = 1;
                    fr.count = v->end - v->begin;
                    len = fr.count + *MaxRef(&fr.count, &fr.one);
                    new_start = AllocElems(len);
                    new_finish = new_start;
                    new_finish = UCopy(v->begin, pos, new_finish);
                    if (fr.one == 1) {
                        Construct(new_finish, x);
                        ++new_finish;
                    } else {
                        new_finish = UFillN(new_finish, fr.one, x);
                    }
                    { Elem *e = v->end; Destroy(v->begin, e); }
                    Dealloc(v->begin);
                    VSet(v, new_start, new_finish, new_start + len);
                }
            }
        }
        func_080533C4(ui);
        func_08055654(ui);
    } while (flag34 == 0);
    fr.v.f0 = 0;
    fr.w.x = pd;
    pw->y = 0;
    pd->f0 = 0;
    *arg0 = 0;
    if (fr.v.f0 != 0) {
        Obj *o;
        o = (Obj *)fr.v.f0;
        o->vt[2](o, 3);
    }
    if (fr.rec != 0) fr.rec->vt[3](fr.rec, 3);
    return arg0;
}
