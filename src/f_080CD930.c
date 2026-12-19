#include "prelude.h"
#undef EC

struct SrcStruct0CE150 { u8 pad[0x78]; void *a; void *b; };

void func_080CB954(i32 *out, void *ptr);
void func_080CCD68(i32 *out, void *ptr);
void func_080CB944(i32 *out, void *ptr, int index);
void func_080CCD44(i32 *out, void *ptr, i32 idx);

i32 *func_080CD930(i32 *dest, struct SrcStruct0CE150 *src, i32 idx, i32 fallback) {
    i32 v0;
    i32 v1;
    i32 v2;
    i32 v3;
    i32 result = fallback;

    switch (idx) {
    case 0:
        if (src->a != NULL) {
            func_080CB954(&v0, src->a);
            result = v0;
        }
        break;
    case 9:
        if (src->b != NULL) {
            func_080CCD68(&v1, src->b);
            result = v1;
        }
        break;
    default:
        if (idx <= 8) {
            if (src->a != NULL) {
                int j = idx - 1;
                func_080CB944(&v2, src->a, j);
                result = v2;
            }
        } else {
            if (src->b != NULL) {
                int k = idx - 10;
                func_080CCD44(&v3, src->b, k);
                result = v3;
            }
        }
        break;
    }
    *dest = result;
    return dest;
}
