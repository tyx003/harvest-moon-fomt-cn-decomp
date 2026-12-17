#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 a, b, c, d; u32 rest[3]; } Input;
void func_08099FC4(Input *out, Input *rec);

Input *func_0809A540(Input *out, u8 *recs, i32 index) {
    Input result;
    Input tmp;
    Input *p;
    i32 i;
    i32 n;

    result.a = 0;
    n = 0;
    for (i = 0; i < recs[0xA06]; i++) {
        p = (Input *)&recs[i * 0x14];
        if (p->a <= 0xAB && (i32)(((u8 *)p)[0x13] << 27) < 0) {
            if (n == index) {
                func_08099FC4(&tmp, p);
                result = tmp;
                break;
            }
            n += 1;
        }
    }
    *out = result;
    return out;
}
