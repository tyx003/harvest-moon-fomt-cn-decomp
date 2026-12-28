#include "prelude.h"
#include "gbaio.h"
#undef EC

i32 GameDate_GetEffectiveSeason(void *); u8 *func_080A40D0(u32);
typedef struct { u8 a:5; u16 b:5; } BlendWeight;
typedef void (*BlendRowFn)(void *, const void *, void *, u32);
enum ObjType { OBJ_NONE = -1, OBJ_ZERO };
static inline void FillLine(u16 *first, u16 *last, const u32 *value) { for (; first != last; ++first) *first = *value; }
static inline u8 **DstAA(u8 *o) { return (u8 **)(o + 28); }
#define BLEND_ROWS(BASE, W, C) ({ u8 *base_ = (BASE); BlendWeight *w_ = (W); u32 color = (C); u32 last; BlendRowFn f; \
    FillLine(line_buf, line_buf + 16, &color); \
    row_i = 0; dst_row = base_; f = (BlendRowFn)(MEM_IWRAM + 0xC2C); \
    do { f(dst_row, line_buf, dst_row, *(u32 *)w_); dst_row += 32; row_i++; last = 15; } while (row_i < last); })
#define BLOCK_A(A, B, COL) { i32 off_ = block_index << 2; u8 *b_; u8 **dst; BlendWeight wt; BlendWeight *p; do{ b_ = obj + 28; }while(0); dst = (u8 **)(b_ + off_); p = &wt; {u32 a_ = A; p->a = a_;} {u32 b_ = B; p->b = b_;} BLEND_ROWS(*dst, p, COL); }
#define BLEND_ROWS_B(BASE, W, C) ({ u8 *base_ = (BASE); BlendWeight *w_ = (W); u32 color = (C); u32 last; BlendRowFn f; \
    FillLine(line_buf, line_buf + 16, &color); \
    row_i = 0; dst_row = base_; f = (BlendRowFn)(MEM_IWRAM + 0xC2C); \
    do { f(dst_row, line_buf, dst_row, *(u32 *)w_); dst_row += 32; row_i++; last = 15; } while (row_i < last); })
#define BLOCK_B(A, B, COL) { i32 off_ = block_index << 2; u8 *b_; u8 **dst; u32 cc_; BlendWeight wt; BlendWeight *p; do{ b_ = obj + 28; }while(0); dst = (u8 **)(b_ + off_); p = &wt; {u32 a_ = A; p->a = a_;} {u32 b_ = B; p->b = b_; cc_=b_<<5;} BLEND_ROWS_B(*dst, p, cc_+35); }
#define LASTAA 15

/* Draws the blend rows for block `block_index` of object `obj`. The fixed block chosen depends
 * on the object's type, the map's flag at +36, and the first/second season-based passes. */
void func_080A9CA8(u8 *obj, i32 mode, i32 block_index) {
    u16 line_buf[16];
    i32 season, anim_kind, first_pass, second_pass, plain_case, type_id;
    u32 row_i; u8 *dst_row;
    u8 *info;
    season = GameDate_GetEffectiveSeason(*(u8 **)(obj + 148) + 16);
    type_id = *(i32 *)obj;
    info = *(u8 **)(obj + 148) + 8;
    switch ((enum ObjType)type_id) {
    case 44 ... 45: anim_kind = 0; break;
    case 46: anim_kind = 1; break;
    case 47: anim_kind = 2; break;
    default: anim_kind = *(i32 *)info; break;
    }
    first_pass = 1 ^ func_080A40D0(*(u32 *)(obj + 4))[36];
    second_pass = 1 ^ func_080A40D0(*(u32 *)(obj + 4))[36];
    plain_case = 0;
    if (func_080A40D0(*(u32 *)(obj + 4))[36] == 0 && (u32)(anim_kind - 1) <= 1) plain_case = 1;
    if (plain_case) {
        BLOCK_A(10, 20, 0x31AE)
    } else {
        if (first_pass) switch (mode) {
            case 0: BLOCK_B(9, 21, 0x2C3) break;
            case 1: break;
            case 2: BLOCK_A(3, 27, 31) break;
        }
        if (second_pass) switch (season) {
            case 0: BLOCK_A(4, 26, 0x3DF) break;
            case 1: break;
            case 2: BLOCK_A(4, 26, 0x559F) break;
        }
    }
}
