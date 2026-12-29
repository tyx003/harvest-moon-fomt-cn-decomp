/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SoundManager_PlaySongById func_08008B74
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
extern i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
extern void *SceneContext_GetTransferQueue(void *);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    do { new_finish = new_start; } while (0);
    do { do { new_finish = UCopy(v->begin, pos, new_finish); } while (0); } while (0);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        do { new_finish = UFillN(n, new_finish, x); } while (0);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec; do { ec = new_start + len; } while (0); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem *x0) { const Elem *x = x0;
    if (v->end != v->cap) {
        do { do { if (v->end != 0) { *v->end = *x; } } while (0); } while (0);
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}

static inline void Upload(Vec *v, Elem *buf, u32 src, i32 slot, u16 cnt, const Elem *x, i32 base) {
    DmaTransfer_BuildCopyDescriptor(buf, src, (slot << 5) + base, cnt);
    PushBack(v, x);
}

static inline i32 PalSlot(void *h) { return TilePaletteManager_PalettePool_HandleToIndex(h, *(i32 *)((u8 *)h + 4)); }
static inline i32 ObjSlot(void *h) { return TilePaletteManager_TilePool_ResolveHandle(h, *(i32 *)((u8 *)h + 4)); }

static inline Elem *MakeUp(Elem *e, i32 a, i32 b, i32 c) { DmaTransfer_BuildCopyDescriptor(e, a, b, c); return e; }

static inline void SetH(i16 *p, i32 v) { *p = v; }
static inline u16 FrameAt(u32 **f, u32 k) { return *(u16 *)((u8 *)*f + k); }
static inline void AddTo(i32 *dst, i32 *src, i32 k) { *dst = *src + k; }
static inline void PoseVel(u8 *self, i16 *p, i32 vel, i32 pose) { *p = pose; *(i32 *)(self + 0x227C) = vel; }
static inline void PoseFlags(u8 *self, i16 *p, u16 flags, i32 pose) { *p = pose; *(i16 *)(self + 0x228E) = flags; }
i32 func_0805E634(void *);
static inline void Tick(i32 *dst, void *a) { *dst = func_0805E634(a); }

typedef struct { u32 ptr; u16 count; } Tex;
typedef struct { u32 a, b; Tex obj; Tex pal; u32 c, d; } Res;

void SoundManager_PlaySongById(void *, u16);
void func_0805E5A4(void *, i32);
void func_0800DF30(void *, i32);
i32 func_080D099C(void);
extern const i32 D_080F9BB4[];
extern const u8 D_080F9BAA[];
u16 func_0800DF64(void *);
void func_0800FDA4(i32, i32, i32);
i16 func_08054AC4(void *);
i32 func_0805E634(void *);
u16 func_080D2F2C(i32);

#define B(o) (*(u8 *)(self + (o)))
#define H(o) (*(i16 *)(self + (o)))
#define UH(o) (*(u16 *)(self + (o)))
#define W(o) (*(i32 *)(self + (o)))
typedef struct { u16 lo; i16 hi; } Fx;
#define HI(o) (W(o) >> 16)

i32 func_080536F0(u8 *self) {
    Res res;
    Elem e;
    u32 art;
    i32 ret;

    ret = 0;
    if (B(0x2321) & 1) {
        return 0;
    }

    switch (H(0x232A)) {
    case 0:
        func_0805E5A4(self + 0x200, 0x8A);
        H(0x232A)++;
        break;
    case 2:
        func_0805E5A4(self + 0x200, 0x8A);
        break;
    case 4:
        W(0x22D0) = 0x4000;
        W(0x22D4) = 0x1000;
        H(0x22DE) = 0;
        func_0805E5A4(self + 0x200, 0x92);
        H(0x232A)++;
        break;
    case 5:
        { i16 t = H(0x22D8); H(0x22DA) = t; }
        W(0x22D0) += W(0x22D4);
        if (W(0x22D0) > 0x30000) {
            W(0x22D0) = 0x30000;
        }
        H(0x22D8) -= HI(0x22D0);
        if (H(0x22D8) < 48) {
            H(0x22D8) = 143;
            W(0x22D0) = 0x4000;
            W(0x22D4) = 0x1000;
            H(0x22DE)++;
        }
        if (H(0x2328) == 16) {
            i16 hi = H(0x22DA);
            i16 lo = H(0x22D8);
            i16 range;
            if (hi < H(0x22D8)) {
                lo = 48;
            }
            range = hi - lo;
            if (range > 1) {
                lo = lo + (func_080D099C() >> 8) % range;
                if (lo < 48) {
                    lo = 48;
                }
            }
            H(0x22D8) = lo;
            H(0x232A) = 7;
        }
        break;
    case 7:
        if ((i8)(B(0x230) << 5) < 0) {
            func_0805E5A4(self + 0x200, 0x96);
            B(0x2320) = 0;
            H(0x232A)++;
        }
        break;
    case 8:
        if ((i8)(B(0x230) << 6) < 0) {
            if (++B(0x2320) == 3) {
                i32 d, div;
                W(0x2294) = 0x500000;
                W(0x2298) = 0x440000;
                if (H(0x22D8) == 48) {
                    W(0x2270) = 999;
                } else {
                    W(0x2270) = (143 - H(0x22D8)) * 10 + (func_080D099C() >> 8) % 10;
                }
                H(0x2290) = func_08054AC4(self);
                if (W(0x2270) == 0) {
                    d = -10;
                } else if (W(0x2270) <= 219) {
                    d = 16;
                } else if (W(0x2270) <= 699) {
                    d = 32;
                } else {
                    d = 48;
                }
                AddTo(&W(0x22A0), &W(0x2270), d + 16);
                W(0x2270) <<= 16;
                W(0x22A0) <<= 16;
                W(0x22A8) = 0x200;
                W(0x22A4) = func_080D2F2C((W(0x22A0) >> 8) * 4) << 8;
                W(0x2274) = (W(0x22A4) >> 3) * 5;
                if (W(0x2274) < 0x10000) {
                    W(0x2274) = 0x10000;
                }
                W(0x2278) = W(0x2274);
                W(0x22B4) = W(0x22A0) >> 2;
                if (W(0x22A0) > 0x12C0000) {
                    div = 16;
                } else if (W(0x22A0) > 0xC80000) {
                    div = 12;
                } else {
                    div = 8;
                }
                W(0x22AC) = W(0x22B4) / div;
                W(0x22B0) = W(0x22AC);
                W(0x22B8) = W(0x22B4) * 3;
                if (H(0x2290) != 2) {
                    W(0x22BC) = W(0x22B4) / (div + 12);
                } else {
                    W(0x22B8) += W(0x22B4) >> 1;
                    W(0x22BC) = (W(0x22B4) - (W(0x22B4) >> 1)) / (div + 12);
                }
                SoundManager_PlaySongById(self + 0x1C, 0x95);
                W(0x229C) = 0;
                { u8 one; H(0x22C0) = (one = 1) + ((u16)(u32)self>>16); B(0x34C) = one; }
            }
        }
        if ((i8)(B(0x230) << 5) < 0) {
            func_0805E5A4(self + 0x200, 0x195);
            H(0x232A)++;
        }
        break;
    case 9:
        break;
    }

    switch (H(0x22C0)) {
    case 1:
        W(0x229C) += W(0x22A4);
        W(0x2294) = W(0x229C) + 0x500000;
        if (W(0x229C) < W(0x22B4)) {
            if (W(0x229C) > W(0x22B0)) {
                W(0x2298) -= 0x10000;
                W(0x22B0) += W(0x22AC);
            }
        } else if (W(0x229C) >= W(0x22B8)) {
            W(0x2298) += 0x10000;
            W(0x22B8) += W(0x22BC);
            if (HI(0x2298) > 80) {
                W(0x2298) = 0x500000;
                if (H(0x22C2) == 0) {
                    B(0x3BC) = 1;
                    H(0x22C2) = 1;
                }
            }
        }
        W(0x22A4) -= W(0x22A8);
        if (W(0x22A4) < 0) {
            W(0x22A4) = 0;
            H(0x22C0) = 0;
        }
        break;
    case 0:
        func_0805E5A4(self + 0x318, 0xC9);
        break;
    case 2: {
        i32 anim;
        W(0x2294) = W(0x2268);
        W(0x2298) = W(0x226C);
        anim = 0xB9;
        switch (H(0x2288)) {
        case 0x34C: anim = 0xB9; break;
        case 0x34F: anim = 0xBC; break;
        case 0x33F: anim = 0xB0; break;
        case 0x367: anim = 0xC0; break;
        case 0x36B: anim = 0xC4; break;
        case 0x36F: anim = 0xC8; break;
        }
        func_0805E5A4(self + 0x318, anim);
        break;
    }
    }

    if (H(0x228A) != H(0x2288)) {
        func_0805E5A4(self + 0x238, H(0x2288));
        H(0x228A) = H(0x2288);
    }

    if (UH(0x228E) & 1) {
        if (W(0x2268) > W(0x2294) - 0x100000) {
            W(0x227C) -= W(0x2274) >> 4;
            if (W(0x227C) < W(0x2274) >> 1) {
                W(0x227C) = W(0x2274) >> 1;
            }
        } else {
            W(0x227C) += W(0x2274) >> 4;
            if (W(0x227C) > W(0x2274)) {
                W(0x227C) = W(0x2274);
            }
        }
        W(0x2268) += W(0x227C);
        { i16 y = (W(0x2268) >> 16) - 96; H(0x22C4) = y; }
        if (H(0x22C4) > HI(0x2270)) {
            H(0x22C4) = HI(0x2270);
        }
        B(0x384) = 1;
    } else {
        B(0x384) = 0;
    }

    switch (H(0x2292)) {
    case 0:
        switch (H(0x2290)) {
        case 1: case 2: case 3: case 4: case 5: case 8:
            H(0x2292) = 1;
            break;
        case 6:
            PoseFlags(self, &H(0x2288), 0, 0x33B);
            W(0x2284) = 60;
            H(0x2292) = 8;
            break;
        case 7:
            W(0x2284) = 60;
            H(0x2292) = 13;
            break;
        }
        break;
    case 1:
        if (W(0x2294) - 0x100000 > W(0x2268)) {
            PoseVel(self, &H(0x2288), 0, 0x343);
            H(0x228E) = 3;
            switch (H(0x2290)) {
            case 1:
                W(0x2284) = 0;
                H(0x2292) = 2;
                break;
            case 2:
                W(0x2284) = 0;
                H(0x2292) = 5;
                break;
            case 3:
                if (W(0x2270) <= 0xDBFFFF) {
                    W(0x2270) = W(0x2270) > 0x13FFFF ? W(0x2270) - 0x140000 : 0;
                }
                if (W(0x2270) <= 0x13FFFF) {
                    W(0x2274) -= W(0x22A4) >> 3;
                } else {
                    W(0x2274) -= W(0x22A4) >> 4;
                }
                H(0x2292) = 10;
                break;
            case 4:
                W(0x2270) = W(0x2270) > 0x3BFFFF ? W(0x2270) - 0x1E0000 : 0;
                H(0x2292) = 5;
                break;
            case 5: case 8:
                H(0x2292) = 7;
                break;
            }
        }
        break;
    case 2:
        if (W(0x2268) - 0x600000 >= W(0x2270)) {
            W(0x2268) = W(0x2270) + 0x600000;
            W(0x227C) = W(0x2274) >> 1;
            W(0x2284) = 60;
            H(0x228E) = 0;
            SetH(&H(0x2288), 0x33F);
            H(0x22C0) = 2;
            H(0x2292) = 3;
        } else {
            if ((++W(0x2284) & 0x3F) == 0 && (func_080D099C() & 1)) {
                SoundManager_PlaySongById(self + 0x1C, 0xA9);
            }
        }
        break;
    case 3:
        W(0x2268) += W(0x227C);
        if (--W(0x2284) < 0) {
            SetH(&H(0x2288), 0x34F);
            H(0x2292) = 4;
        }
        break;
    case 4:
        ret = 1;
        break;
    case 5:
        if (W(0x2268) - 0x600000 >= W(0x2270) - 0x100000) {
            SoundManager_PlaySongById(self + 0x1C, 0xA9);
            W(0x2280) = 0x10000;
            H(0x2292)++;
        } else {
            if ((++W(0x2284) & 0x3F) == 0 && (func_080D099C() & 1)) {
                SoundManager_PlaySongById(self + 0x1C, 0xA9);
            }
        }
        break;
    case 6: {
        i32 v;
        W(0x226C) -= W(0x2280);
        v = W(0x2280) - 0x1000;
        W(0x2280) = v;
        if (W(0x226C) > 0x4FFFFF) {
            if (H(0x2290) == 2) {
                W(0x226C) = 0x500000;
                W(0x2280) = 0;
                W(0x227C) = W(0x2274) >> 1;
                W(0x2284) = 60;
                H(0x228E) = 0;
                SetH(&H(0x2288), 0x33F);
                H(0x2292) = 3;
            } else {
                PoseFlags(self, &H(0x2288), 0, 0x33B);
                W(0x2284) = 60;
                H(0x2292) = 12;
            }
        } else if (v > 0x8000) {
            SetH(&H(0x2288), 0x367);
        } else if (v < -0x8000) {
            SetH(&H(0x2288), 0x36F);
        } else {
            UH(0x228E) &= 0xFFFD;
            SetH(&H(0x2288), 0x36B);
            if (H(0x2290) == 2) {
                H(0x22C0) = 2;
            }
        }
        break;
    }
    case 7:
        if (W(0x2268) - 0x600000 > 0xC7FFFF) {
            if (W(0x227C) == 0) {
                SetH(&H(0x2288), 0x33B);
                H(0x228E) = 0;
                W(0x2284) = 60;
                H(0x2292) = 8;
            } else {
                SetH(&H(0x2288), 0x33F);
                W(0x2274) -= W(0x2278) >> 6;
                if (W(0x2274) < 0) {
                    W(0x2274) = 0;
                }
            }
        } else {
            if ((++W(0x2284) & 0x3F) == 0 && (func_080D099C() & 1)) {
                SoundManager_PlaySongById(self + 0x1C, 0xA9);
            }
        }
        break;
    case 8:
        if (--W(0x2284) < 0) {
            if (H(0x2290) != 8) {
                W(0x2284) = 60;
                SetH(&H(0x2288), 0x338);
                H(0x2292) = 9;
            } else {
                W(0x2284) = 30;
                SetH(&H(0x2288), 0x338);
                H(0x2292) = 14;
                func_0805E5A4(self + 0x3F8, 2);
                B(0x42C) = 1;
            }
        }
        break;
    case 9:
        if (--W(0x2284) < 0) {
            W(0x2284) = 0;
            ret = 1;
        }
        break;
    case 10:
        if (W(0x2268) - 0x600000 >= W(0x2270)) {
            W(0x227C) = 0x8000;
            W(0x2284) = 30;
            if (HI(0x2270) < 20) {
                W(0x2284) = 15;
            }
            H(0x228E) = 0;
            SetH(&H(0x2288), 0x33F);
            H(0x2292) = 11;
        } else {
            if ((++W(0x2284) & 0x3F) == 0 && (func_080D099C() & 1)) {
                SoundManager_PlaySongById(self + 0x1C, 0xA9);
            }
        }
        break;
    case 11:
        W(0x2268) += W(0x227C);
        if (--W(0x2284) < 0) {
            W(0x2284) = 60;
            SetH(&H(0x2288), 0x347);
            H(0x2292) = 12;
        }
        break;
    case 12:
        if (--W(0x2284) < 0) {
            W(0x2284) = 60;
            SetH(&H(0x2288), 0x338);
            H(0x2292) = 13;
        }
        break;
    case 13:
        if (--W(0x2284) < 0) {
            W(0x2284) = 0;
            if (H(0x22C0) == 0) {
                ret = 1;
            }
        }
        break;
    case 14:
        if (--W(0x2284) < 0) {
            B(0x42C) = 0;
            W(0x2284) = 30;
            SetH(&H(0x2288), 0x338);
            H(0x2292) = 15;
        }
        break;
    case 15:
        if (--W(0x2284) < 0) {
            W(0x2284) = 60;
            SetH(&H(0x2288), 0x344);
            H(0x2292) = 16;
        }
        break;
    case 16:
        if (--W(0x2284) < 0) {
            if ((func_080D099C() >> 4) & 1) {
                i32 r, i, idx, id;
                u8 *tbl;
                u32 *artp;
                u32 **frames;
                Tex *pal;
                Tex *obj;
                Elem *ep;
                Vec *queue;
                Vec *queue2;
                u8 *h;
                i32 dest;
                u32 src;
                u16 cnt;
                u8 *a;
                void **m;

                r = (func_080D099C() >> 4) % 100;
                idx = 7;
                i = 0;
                tbl = (u8 *)0x080F9BAA;
                artp = &art;
                frames = (u32 **)(self + 0x434);
                do { pal = &res.pal; } while (0);
                ep = &e;
                obj = &res.obj;
                if (r < tbl[i]) {
                    idx = i;
                } else {
                w167_top:
                    r -= D_080F9BAA[i];
                    i++;
                    if (i <= 7) {
                        if (r >= D_080F9BAA[i]) {
                            goto w167_top;
                        }
                        idx = i;
                    }
                }
                id = D_080F9BB4[idx];
                H(0x23A4) = id;
                func_0800FDA4(W(8) + 0x1C38, id, 1);
                a = self + 0x430;
                func_0800DF30(artp, id);
                func_0805E5A4(a, func_0800DF64(artp));
                m = *(void ***)a;
                res = ((Res (*)(void *, i32))((void **)*m)[4])(m, FrameAt(frames, *(u16 *)(a + 12) * 4));

                queue = SceneContext_GetTransferQueue(self);
                src = res.pal.ptr;
                dest = PalSlot(self + 0x4F8);
                cnt = res.pal.ptr != 0 ? pal->count : 0;
                {
                    Vec *saved; i32 d2; do { do { do { do { saved = queue; } while (0); } while (0); } while (0); } while (0);
                    d2 = (dest << 5) + (MEM_PALETTE + 0x200);
                    MakeUp(&e, src, d2, cnt); PushBack(saved, ep);
                }

                queue2 = SceneContext_GetTransferQueue(self);
                src = res.obj.ptr;
                dest = ObjSlot(self + 0x4F0);
                cnt = res.obj.ptr != 0 ? obj->count : 0;
                {
                    Vec *saved; i32 d2; do { do { do { do { saved = queue2; } while (0); } while (0); } while (0); } while (0);
                    d2 = (dest << 5) + (MEM_VRAM + 0x10000);
                    MakeUp(&e, src, d2, cnt); PushBack(saved, ep);
                }

                B(0x464) = 1;
            } else {
                H(0x2290) = 9;
            }
            H(0x228C) = 0;
            W(0x2284) = 30;
            SetH(&H(0x2288), 0x338);
            H(0x2292) = 17;
        }
        break;
    case 17:
        if (W(0x2284) & 1) {
            H(0x228C)++;
        }
        if (--W(0x2284) < 0) {
            H(0x2292) = 4;
            ret = 1;
        }
        break;
    }

    {
        i16 y = HI(0x2268);
        if (y - UH(0x2330) > 127) {
            H(0x2330) = y - 128;
        }
    }
    Tick(&W(0x230), self + 0x200);
    Tick(&W(0x268), self + 0x238);
    if (B(0x34C) == 1) {
        Tick(&W(0x348), self + 0x318);
    }
    if (B(0x384) == 1) {
        Tick(&W(0x380), self + 0x350);
    }
    if (B(0x3BC) == 1) {
        Tick(&W(0x3B8), self + 0x388);
        if ((i8)(B(0x3B8) << 5) < 0) {
            B(0x3BC) = 0;
        }
    }
    if (B(0x42C) == 1) {
        Tick(&W(0x428), self + 0x3F8);
    }
    return ret;
}
