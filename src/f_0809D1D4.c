#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809D1D4(void *unused, u32 n, u32 threshold) {
    u32 result = n;
    if (result <= 9)
        return result;
    result = 25;
    if (n != 255) {
        result = 24;
        if (n <= 79) {
            result = 10;
            threshold = 19;
            while (threshold <= 79) {
                if (n < threshold)
                    break;
                if (n == threshold) {
                    result++;
                    break;
                }
                result += 2;
                threshold += 10;
            }
        }
    }
    return result;
}
