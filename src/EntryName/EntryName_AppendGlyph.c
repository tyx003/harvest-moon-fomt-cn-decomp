/* HMcn semantic names: generated ABI aliases */
#define EntryName_AppendGlyph func_08006AC0
#include "prelude.h"

extern u8 D_080E7E2E[];

void EntryName_AppendGlyph(u8 *arg0) {
    u8 buf[4];
    u8 *bufp;
    u8 *base;
    u8 *hist;
    u32 pos;
    u32 off;
    u32 v;

    do{do{bufp = buf;}while(0);}while(0);
    ((volatile u8 *)bufp)[0] = D_080E7E2E[(i8)arg0[0x4544] * 2 + (i8)arg0[0x4545] * 31 + 0xBA * *(u32 *)(arg0 + 0x4540)];
    do{v = D_080E7E2E[(i8)arg0[0x4544] * 2 + ({ i32 row = (i8)arg0[0x4545] * 31 + 1; row; }) + 0xBA * *(u32 *)(arg0 + 0x4540)];}while(0);
    do{do{bufp[1] = v;}while(0);}while(0);
    pos = arg0[0x4550];
    do{off = pos * 2;}while(0);
    do{hist = arg0 + 0x455C;}while(0);
    if (hist[off] == buf[0] && hist[({ u32 t = off + 1; t; })] == v) {
        arg0[0x4550] = ({ u32 t = pos + 1; t; });
    } else {
        u8 *h;
        u32 p2;
        p2 = arg0[0x4550] * 2;
        h = arg0 + 0x455C;
        h[p2] = buf[0];
        p2 = arg0[0x4550] * 2 + 1;
        h[p2] = buf[1];
        arg0[0x4550]++;
    }
    if (arg0[0x4550] > 5) {
        arg0[0x4544] = 12;
        arg0[0x4545] = 6;
        arg0[0x4550] = 5;
    }
}
