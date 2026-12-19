#include "prelude.h"
#undef EC

typedef struct { i32 id; i32 b; u16 c; u16 d; i32 kind; } S1CEC;
typedef struct { i32 id; i32 b; u16 c; u16 d; } E1CEC;
extern E1CEC D_08103F00[];

S1CEC func_080A16F4(int unused, int idx) {
    S1CEC s;
    u8 *base = (u8 *)D_08103F00;
    int off = idx * 12;
    E1CEC *e = (E1CEC *)(base + off);
    s.id = e->id;
    base += 4;
    s.b = *(i32 *)(base + off);
    s.c = e->c;
    s.d = e->d;
    switch (s.id) {
    case 19:
    case 21:
        s.kind = 1;
        break;
    case 20:
        s.kind = 2;
        break;
    default:
        s.kind = 0;
        break;
    }
    return s;
}
