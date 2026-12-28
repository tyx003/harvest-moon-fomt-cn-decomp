/* HMcn semantic names: generated ABI aliases */
#define FieldPaletteCache_SetPaletteSlotColors func_0801B77C
#include "prelude.h"
// WVFX_TC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/tc_longcall
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define W1(s) do { s } while (0);
#define W2(s) W1(W1(s))
#define W4(s) W2(W2(s))
#define W8(s) W4(W4(s))

static inline u8 *Next32(u8 *p) { return p + 0x20; }
typedef struct { u8 a:5; u16 b:5; } BlendWeight;
typedef struct { u32 w[8]; } Blk32;
enum ObjType { OBJ_NONE = -1, OBJ_ZERO };

void *func_080A40D0(i32);
void func_080D314C(void *, void *, u32);
extern void sub_03000C2C(void *, const void *, void *, ...) __attribute__((long_call));

static inline void FillLine(u16 *first, u16 *last, const u32 *value) {
    for (; first != last; ++first) *first = *value;
}

static inline void FillLineP2(u16 *first, u16 *buf_, const u32 *value) {
    u16 *last;
    W2(last = buf_ + 16;)
    for (; first != last; ++first) *first = *value;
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
    sub_03000C2C(dst_, buf, (SRC), *wp2_); } \
} while (0)

void FieldPaletteCache_SetPaletteSlotColors(u8 *obj, void *src, i32 idx, u8 flag) {
    u16 buf[16];
    u8 *rec; u8 *second; u8 *rec2;
    u32 e; u32 m32; u32 o1;
    u32 v0; u32 ve0;
    u32 v; u32 ve; u32 sel; i32 r6v;

    if (*(u8 *)((u8 *)func_080A40D0(*(i32 *)(*(u8 **)(obj + 4) + 4)) + 0x24) != 0) {
        u8 *r = obj + 0x1BC;
        r = r + idx * 0x84;
        func_080D314C(r, src, 0x20);
        r[0x82] = 1;
        W2(r[0x83] = flag;)
        return;
    }
    {
        i32 type = *(i32 *)(*(u8 **)(obj + 4));
        u32 *table = (u32 *)(*(u8 **)(obj + 0x1038) + 8);
        switch ((enum ObjType)type) {
        case 0x2C ... 0x2D: sel = 0; break;
        case 0x2E: sel = 1; break;
        case 0x2F: sel = 2; break;
        default: sel = *table; break;
        }
    }
    {
        v0 = *(u8 *)(obj + 0x104C);
        ve0 = 30;
        W8(second = obj + 0x19C;)
        W8(r6v = *(i32 *)(obj + 0x1048);)
        v = v0 + HZ(obj);
        ve = ve0 - v0;
    }
    {
        u8 *r = obj + 0x1BC;
        r = r + idx * 0x84;
        func_080D314C(r, src, 0x20);
        { u8 *r82_ = r + 0x82; o1 = 1; *r82_ = o1; }
        r[0x83] = flag;
        rec = r;
    }
    if (flag == 0) {
        *(Blk32 *)(rec + 0x20) = *(Blk32 *)rec;
        *(Blk32 *)(Next32(rec + 0x20)) = *(Blk32 *)rec;
        rec[0x82] = o1;
        goto tail;
    }
    if (sel > 4) goto setbyte;
    switch (sel) {
    case 0: case 3: case 4:
        switch (r6v) {
        case 3:
            BLEND_ONE(rec + 0x20, rec, 10, 20, 0x2529);
            do { BLEND_ONE(Next32(rec + 0x20), rec, 9, 21, 0x1BAA); } while (0);
            break;
        case 0:
        {
            BlendWeight wt;
            u32 color;
            u8 *dst_;
            { BlendWeight *wp_ = &wt; { u32 a_ = 9; wp_->a = a_; } { u32 b_ = 21; wp_->b = b_; } }
            dst_ = rec + 0x20;
            {
                u32 *wp2_ = (u32 *)&wt;
                color = 0x1BAA;
                FillLine(buf, buf + 16, &color);
                sub_03000C2C(dst_, buf, rec, *wp2_);
            }
            func_080D314C(Next32(rec + 0x20), rec, 0x20);
            break;
        }
        case 1:
        {
            BlendWeight wt;
            u32 color;
            u8 *dst_;
            func_080D314C(rec + 0x20, rec, 0x20);
            { BlendWeight *wp_ = &wt; { u32 a_ = 3; wp_->a = a_; } { u32 b_ = 27; wp_->b = b_; } }
            dst_ = Next32(rec + 0x20);
            {
                u32 *wp2_ = (u32 *)&wt;
                color = ({ e = 8; ((e << 5) | (m32 = 0x20)) | (e << 10); });
                m32 = (u32)rec;
                FillLineP2(buf, buf, &color);
                sub_03000C2C(dst_, buf, rec, *wp2_);
            }
            break;
        }
        case 2:
        {
            BlendWeight wt;
            u32 color;
            {
                u8 *dst_;
                { BlendWeight *wp_ = &wt; { u32 a_ = 3; wp_->a = a_; } { u32 b_ = 27; wp_->b = b_; } }
                dst_ = rec + 0x20;
                {
                    u32 *wp2_ = (u32 *)&wt;
                    u32 e_, c_;
                    u16 *first_, *last_;
                    const u32 *val_;
                    W4(e_ = 8;)
                    c_ = (e_ << 5) | 0x20;
                    c_ |= (e_ << 10);
                    color = c_;
                    first_ = buf;
                    last_ = buf + 16;
                    val_ = &color;
                    for (; first_ != last_; ++first_) { do { *first_ = *val_; } while (0); }
                    if ((((u32)dst_ & 64) >> 7)) {
                        u32 q0_, q1_;
                        W8(q0_ = (u32)rec + 1;)
                        W4(q1_ = (u32)rec + 2;)
                        *(u32 *)dst_ = q0_;
                        W2(*(u32 *)(dst_ + 4) = q1_;)
                        *(u32 *)(buf + 4) = (u32)first_ ^ (u32)last_;
                    }
                    sub_03000C2C(dst_, buf, rec, *wp2_);
                }
            }
            do { BLEND_ONE(Next32(rec + 0x20), rec, 10, 20, 0x2529); } while (0);
            break;
        }
        }
        break;
    case 1: case 2:
        switch (r6v) {
        case 3:
            BLEND_ONE(rec + 0x20, rec, 10, 20, 0x2529);
            do { BLEND_ONE(Next32(rec + 0x20), rec, 10, 20, 0x6A32); } while (0);
            break;
        case 0:
            BLEND_ONE(rec + 0x20, rec, 10, 20, 0x6A32);
            do { BLEND_ONE(Next32(rec + 0x20), rec, 10, 20, 0x6A32); } while (0);
            break;
        case 1:
            BLEND_ONE(rec + 0x20, rec, 10, 20, 0x6A32);
            do { BLEND_ONE(Next32(rec + 0x20), rec, 10, 20, 0x6A32); } while (0);
            break;
        case 2:
            BLEND_ONE(rec + 0x20, rec, 10, 20, 0x6A32);
            do { BLEND_ONE(Next32(rec + 0x20), rec, 10, 20, 0x2529); } while (0);
            break;
        }
        break;
    }
setbyte:
    rec[0x82] = 1;
tail:
    {
        u8 *b_ = second + 0x20;
        if ((((u32)b_ & 64) >> 7)) {
            W4(e = 8;)
            *(u32 *)(buf + 4) = e;
            m32 = 0x20;
            *(u32 *)(buf + 8) = m32;
            *(u32 *)(buf + 12) = 2;
            *(u32 *)(buf + 16) = 3;
        }
        { i32 off_ = idx * 0x84; W8(rec2 = b_ + off_;) }
        if ((((u32)rec2 & 64) >> 7)) { W8(rec2 = b_ + 1;) W8(rec2 = b_ + 2;) }
    }
    sub_03000C2C(rec2 + 0x60, rec2 + 0x20, rec2 + 0x40, MakeBlend(v, ve));
    rec2[0x82] = 1;
}
