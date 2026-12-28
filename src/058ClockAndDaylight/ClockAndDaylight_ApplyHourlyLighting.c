/* HMcn semantic names: generated ABI aliases */
#define ClockAndDaylight_ApplyHourlyLighting func_08019ED0
#include "prelude.h"
#include "gbaio.h"

static inline u8 *Step32(u8 *q) { return q + 32; }
typedef struct { u8 a:5; u16 b:5; } BlendWeight;
typedef struct { u32 w[8]; } TileBlock;
typedef struct { u8 d[132]; } Pal132;
enum ObjType { OBJ_NONE = -1, OBJ_ZERO };

typedef void (*BlendFn)(void *, const void *, void *, BlendWeight);
typedef void (*BlendFnU32)(void *, const void *, void *, u32);
typedef i32 (*BlendFnRet)(void *, const void *, void *, u32);

i32 D_0801A654(i32, u32);
void D_080A574C(void *, i32);
u32 GetSeason(void *);
u8 D_080A4088(u8, u8, i32, i32);
void D_080A5834(void *, i32, i32);
void *func_080D314C(void *, void *, u32);

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define Z32(x) ((((u32)(x))>>31)>>1)
#define CZ(x) ({ u32 z1_ = ((u32)(x)) << 1; z1_ & 1; })
#define W1(s) do { s } while (0);
#define W2(s) W1(W1(s))
#define W4(s) W2(W2(s))
#define W8(s) W4(W4(s))
#define W16(s) W8(W8(s))
#define W32(s) W16(W16(s))
#define W64(s) W32(W32(s))

static inline void FillLine(u16 *first, u16 *last, const u32 *value) {
    for (; first != last; ++first) *first = *value;
}

static inline void FillLine2(u16 *first, u16 *last, const u32 *value) {
    for (; first != last; ++first) { do { *first = *value; } while (0); }
}

static inline void FillLineP2(u16 *first, u16 *buf_, const u32 *value) {
    u16 *last;
    W16(last = buf_ + 16;)
    for (; first != last; ++first) *first = *value;
}

static inline void FillLineR6(u16 *first, u16 *last, const u32 *value) {
    if (first == last) return;
    for (;;) {
        do {
            *first = *value;
            ++first;
        } while (0);
        W2(if (first == last) goto done;)
    }
done:;
}

static inline BlendWeight MakeBlend(u32 a, u32 b) {
    BlendWeight ct;
    BlendWeight *p = &ct;
    p->a = a;
    p->b = b;
    return ct;
}

#define BLEND_ONE(DST, SRC, A, B, COL) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; \
    color = (COL); \
    FillLine(buf, buf + 16, &color); \
    blendFn(dst_, buf, (SRC), *wp2_); } \
} while (0)

#define BLEND_P2_1ST(DST, SRC, A, B, COL) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; \
    color = (COL); \
    FillLineP2(buf, buf, &color); \
    blendFn(dst_, buf, (SRC), *wp2_); } \
} while (0)

#define BLEND_P3_1ST(DST, SRC, A, B, COL) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    u32 z0_ = 0; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; u32 c_; \
    c_ = (COL) + z0_; \
    color = c_; \
    FillLine(buf, buf + 16, &color); \
    dst_ += Z32(c_); \
    { i32 t_ = 0; { u32 x1_ = *(u32 *)(buf + 12); if (HZ(x1_)) { t_ = *(i16 *)(p + 2); } } { u32 x2_ = *(u32 *)(buf + 14); if (HZ(x2_)) { *(i32 *)p = t_; } } } \
    { u32 w4_; W8(w4_ = *wp2_;) blendFn(dst_, buf, (SRC), w4_); } } \
} while (0)

#define BLEND_TWO_STEP(DST, SRC, A, B, COL, K) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; \
    color = (COL); \
    FillLine2(buf, buf + 16, &color); \
    blendFn(dst_, buf, (SRC), *wp2_); \
    { u32 x_ = *(u32 *)(buf + (K)); if (HZ(x_)) { *(i32 *)p = *(i16 *)(p + 2); } } } \
} while (0)

#define BLEND_TWO_STEP_RET(DST, SRC, A, B, COL, K) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; \
    color = (COL); \
    FillLine2(buf, buf + 16, &color); \
    ((BlendFnRet)blendFn)(dst_, buf, (SRC), *wp2_); \
    { u32 x_ = *(u32 *)(buf + (K)); if (HZ(x_)) { *(i32 *)p = *(i16 *)(p + 2); } } } \
} while (0)

#define BLEND_TWO(DST, SRC, A, B, COL) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; \
    color = (COL); \
    FillLine2(buf, buf + 16, &color); \
    blendFn(dst_, buf, (SRC), *wp2_); } \
} while (0)

#define BLEND_R6(DST, SRC, A, B, COL) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    u32 z0_; \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; z0_ = Z32(a_); } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { u32 *wp2_ = (u32 *)&wt; u32 c_; \
    W2(c_ = (COL) + z0_;) \
    color = c_; \
    FillLineR6(buf, buf + 16, &color); \
    blendFn(dst_, buf, (SRC), *wp2_ + Z32(c_)); } \
} while (0)

#define BLEND_FN(DST, SRC, A, B, COL) do { \
    BlendWeight wt; \
    u32 color; \
    u8 *dst_; \
    BlendFnU32 fn_; \
    u32 z_; \
    u32 f0_; \
    u32 w4_; \
    u32 sh1_ = 1; \
    { u32 x0_ = *(u32 *)buf; if (HZ(x0_)) { *(u32 *)buf = 0; } } \
    f0_ = (MEM_IWRAM + 0xC2B); \
    { u32 t0_ = 2; z_ = t0_ >> sh1_; } \
    { \
        u32 x1_ = *(u32 *)(buf + 2); \
        if (HZ(x1_)) { \
            w4_ = 0; \
            dst_ = (DST); \
            goto after_fill_; \
        } \
    } \
    { BlendWeight *wp_ = &wt; { u32 a_ = (A); wp_->a = a_; } { u32 b_ = (B); wp_->b = b_; } } \
    dst_ = (DST); \
    { \
        u32 *wp2_ = (u32 *)&wt; \
        color = (COL); \
        FillLine2(buf, buf + 16, &color); \
        w4_ = *wp2_; \
    } \
after_fill_:; \
    W1(fn_ = (BlendFnU32)(z_ + f0_); fn_(dst_, buf, (SRC), w4_);) \
} while (0)

void ClockAndDaylight_ApplyHourlyLighting(u8 *obj, i32 hour, i32 minute, u8 force) {
    u16 buf[16];
    i32 initial;
    u8 *base;
    i32 phase;
    i32 mode;
    u32 i;
    u8 *p;
    u32 n;
    BlendFnU32 blendFn = (BlendFnU32)(MEM_IWRAM + 0xC2C);
    BlendFn blendFn2 = (BlendFn)(MEM_IWRAM + 0xC2C);

    { i32 o0_ = (i32)obj; W8(initial = D_0801A654(o0_, hour);) }
    if (*(i32 *)(obj + 0x1048) != initial || force) {
        *(i32 *)(obj + 0x1048) = initial;
        {
            u8 *o_ = obj + HZ(obj);
            i32 t;
            u32 *table;
            i32 m_;
            D_080A574C(*(void **)(o_ + 4), initial);
            t = **(i32 **)(o_ + 4);
            table = (u32 *)(*(u8 **)(o_ + 0x1038) + 8);
            switch ((enum ObjType)t) {
            case 0x2C ... 0x2D: m_ = 0; break;
            case 0x2E: m_ = 1; break;
            case 0x2F: m_ = 2; break;
            default: m_ = *table + HZ(o_); break;
            }
            base = obj + 0x19C;
            phase = *(i32 *)(obj + 0x1048);
            mode = m_ + CZ(p);
        }
        { u32 n22_ = 22; for (i = 0; i < n22_; i++) {
            { Pal132 *pals_ = (Pal132 *)(base + 0x20); p = (u8 *)&pals_[i]; }
            if (!p[0x83]) {
                W64(*(TileBlock *)(p + 32 + Z32(p)) = *(TileBlock *)p;)
                *(TileBlock *)(Step32(p + 32)) = *(TileBlock *)p;
                { u8 *p82_ = p + 130 + Z32(p); u32 one_ = 1 + Z32(p82_); *p82_ = one_; }
                continue;
            } else {
                switch (mode) {
                case 0: case 3: case 4:
                    switch (phase) {
                    case 3:
                        BLEND_P3_1ST(p + 32, p, 10, 20, 0x2529); BLEND_TWO(Step32(p + 32), p, 9, 21, 0x1BAA);
                        break;
                    case 0:
                        BLEND_FN(p + 32, p, 9, 21, 0x1BAA); { u8 *d2_; W16(d2_ = Step32(p + 32);) func_080D314C(d2_, p, 32); }
                        break;
                    case 1:
                        func_080D314C(p + 32, p, 32); BLEND_ONE(Step32(p + 32), p, 3, 27, ({ u32 e_ = 8; u32 c_ = (e_ << 5) | 0x20; c_ | (e_ << 10); }));
                        break;
                    case 2:
                        BLEND_P2_1ST(p + 32, p, 3, 27, ({ u32 e_ = 8; u32 c0_ = (e_ << 5) | 0x20; c0_ | (e_ << 10); })); BLEND_TWO_STEP(Step32(p + 32), p, 10, 20, 0x2529, 2);
                        break;
                    }
                    break;
                case 1: case 2:
                    switch (phase) {
                    case 3:
                        do{BLEND_ONE(p + 32, p, 10, 20, 0x2529);}while(0); BLEND_TWO_STEP(Step32(p + 32), p, 10, 20, 0x6A32, 4);
                        break;
                    case 0:
                        BLEND_R6(p + 32, p, 10, 20, 0x6A32); BLEND_TWO_STEP(Step32(p + 32), p, 10, 20, 0x6A32, 6);
                        break;
                    case 1:
                        BLEND_R6(p + 32, p, 10, 20, 0x6A32); BLEND_TWO(Step32(p + 32), p, 10, 20, 0x6A32);
                        break;
                    case 2:
                        BLEND_ONE(p + 32, p, 10, 20, 0x6A32); BLEND_TWO_STEP_RET(Step32(p + 32), p, 10, 20, 0x2529, 8);
                        break;
                    }
                    break;
                }
            }
            p[0x82] = 1;
        } }
        force = 1;
    }
    n = D_080A4088((u8)hour, (u8)minute, GetSeason(*(u8 **)(obj + 0x1038) + 16), *(i32 *)(obj + 0x1048));
    if (obj[0x104C] != n || force) {
        u32 j;
        u32 v, ve;
        obj[0x104C] = n;
        D_080A5834(*(void **)(obj + 4), obj[0x104C], 30 - obj[0x104C]);
        v = obj[0x104C];
        ve = 30 - v;
        { u32 n22_ = 22; for (j = 0; j < n22_; ) {
            u8 *q = obj + j * 132;
            BlendWeight w = MakeBlend(v, ve);
            blendFn2(q + 0x21C, q + 0x1DC, q + 0x1FC, w);
            { if ((i32)(j >> 1) < 0) {
                u64 d0_ = *(u64 *)(buf + 8);
                u64 d1_ = *(u64 *)(buf + 12);
                u8 *a4_ = *(u8 **)(buf + 10);
                *(u64 *)(buf + 12) = d0_;
                *(u64 *)(i32)*(i16 *)(a4_ + 2) = d1_;
            } }
            { u32 z_ = j >> 2; u32 one_ = 1 + (z_ >> 31); q[0x23E] = one_; j++; }
        } }
    }
 n=100; n=101; n=102; n=103; n=104;
    }
