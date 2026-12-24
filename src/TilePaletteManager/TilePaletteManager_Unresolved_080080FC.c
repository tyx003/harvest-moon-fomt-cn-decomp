/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080080FC func_080080FC
#include "prelude.h"

/* 美版 sub_08008108（0x08008108, 156 B）；CN = US - 0xC。 */

typedef struct N0 {
    u32 a;
} N0;
typedef struct N1 {
    u8 a, b;
    N0 c[2];
} N1;
typedef struct N2 {
    u8 a, b;
    N1 c[2];
} N2;
typedef struct N3 {
    u8 a, b;
    N2 c[2];
} N3;
typedef struct N4 {
    u8 a, b;
    N3 c[2];
} N4;
typedef struct N5 {
    u8 a, b;
    N4 c[2];
} N5;
static inline void i0(N0 *p) { p->a = 0; }
static inline void i1(N1 *p) {
    N0 *q;
    i32 n;
    p->a = 0;
    p->b = 1;
    q = p->c;
    n = 1;
    do {
        i0(q);
        q++;
    } while (--n != -1);
}
static inline void i2(N2 *p) {
    N1 *q;
    i32 n;
    p->a = 0;
    p->b = 1;
    q = p->c;
    n = 1;
    do {
        i1(q);
        q++;
    } while (--n != -1);
}
static inline void i3(N3 *p) {
    N2 *q;
    i32 n;
    p->a = 0;
    p->b = 1;
    q = p->c;
    n = 1;
    do {
        i2(q);
        q++;
    } while (--n != -1);
}
static inline void i4(N4 *p) {
    N3 *q;
    i32 n;
    p->a = 0;
    p->b = 1;
    q = p->c;
    n = 1;
    do {
        i3(q);
        q++;
    } while (--n != -1);
}
void *TilePaletteManager_Unresolved_080080FC(N5 *p) {
    N4 *q;
    i32 n;
    p->a = 0;
    p->b = 1;
    q = p->c;
    n = 1;
    do {
        i4(q);
        q++;
    } while (--n != -1);
    return p;
}
