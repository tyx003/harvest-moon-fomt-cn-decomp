/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 a, b, c; } P;
extern u32 D_08118CCC[];
void func_080CA480(P *);
P *func_080CAB0C(void *);
P *func_080CAAF8(void *, i32);
P *func_080CBF1C(void *, i32);
i32 func_080CD994(void *, i32, i32);
void func_08050B54(void *, u32, i32, i32);
void SoundManager_PlaySongById(void *, i32);

void func_0809040C(u8 *arg0, i32 arg1) {
    P pos;
    i32 flag;

    func_080CA480(&pos);
    if (arg1 == 0) {
        pos = *func_080CAB0C(*(void **)(arg0 + 0x78));
    } else if (arg1 <= 8) {
        pos = *func_080CAAF8(*(void **)(arg0 + 0x78), func_080CD994(arg0, arg1, 0));
    } else {
        pos = *func_080CBF1C(*(void **)(arg0 + 0x7C), func_080CD994(arg0, arg1, 0));
    }
    flag = 0;
    if (pos.b == 0 || pos.c == 0) {
        flag = 1;
    }
    if (flag == 0) {
        func_08050B54(arg0 + 0x80, D_08118CCC[0], 0, 0);
        *(u32 *)(arg0 + 0x108) = 1;
        SoundManager_PlaySongById(arg0 + 0xC, 0xC7);
    }
}
