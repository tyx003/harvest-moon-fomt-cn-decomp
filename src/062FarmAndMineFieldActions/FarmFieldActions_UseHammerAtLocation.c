/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_UseHammerAtLocation func_0801C7B0
#define FarmFieldActions_HitFarmPlotWithHammer func_0801C608
#include "prelude.h"

extern u8 D_080F0060[];
i32 DecodePlotChange(void *object, i32 arg1, void *out);
u8 FarmFieldActions_HitFarmPlotWithHammer(void *object, u16 a, u16 b, u8 c);
void func_0801CE98(void *object, i32 arg1, i32 a, i32 b, void *out);
void D_080AB0C4(i32 a, i32 b, i32 c, i32 d);

typedef struct { i32 a; u16 b; u16 c; u16 d; u16 e; } Rec12;
typedef struct { u8 f0; u8 pad[3]; i32 v4; i32 v8; i32 vC; u8 f10; } Rec20;

u8 FarmFieldActions_UseHammerAtLocation(u8 *object, i32 arg1, i32 arg2) {
    Rec12 rec;
    Rec20 r;
    u8 v;
    u8 *p = (u8 *)&rec;
    *(i32 *)p = 0;
    *(u16 *)(p + 4) = 0;
    *(u16 *)(p + 6) = 0;
    *(u16 *)(p + 8) = 0;
    *(u16 *)(p + 0xA) = 0;
    if (DecodePlotChange(object, arg1, &rec) << 0x18) {
        return (u8)FarmFieldActions_HitFarmPlotWithHammer(object, rec.d, rec.e, D_080F0060[arg2]);
    }
    r.f0 = 0;
    r.f10 = 1;
    func_0801CE98(object, arg1, D_080F0060[arg2], 1, &r);
    if (r.f0 != 0) {
        switch (r.v4) {
        default:
            return 0;
        case 6:
            D_080AB0C4(*(i32 *)(object + 0x1028), r.v8 + 0x10, r.vC + 0x20, 6);
            break;
        case 9:
            D_080AB0C4(*(i32 *)(object + 0x1028), r.v8 + 0x18, r.vC + 0x20, 9);
            break;
        }
    }
    v = r.f10;
    return v ^ 1;
}
