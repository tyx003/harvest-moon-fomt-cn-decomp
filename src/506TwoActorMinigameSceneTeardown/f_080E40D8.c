/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))

i32 func_08000608(i32);
i32 TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);
i32 TilePaletteManager_PalettePool_Release(void *, i32);
i32 SceneContext_Destroy(void *, i32);
i32 func_08050A98(i32, i32);
i32 func_080D30CC(void **, i32, i32);

void func_080E40D8(void *arg0, i32 arg1) {
    i32 *var_r4;
    i32 *var_r4_2;
    i32 *var_r4_3;
    i32 *var_r4_4;
    i32 *var_r4_5;
    i32 *var_r4_6;
    i32 *var_r4_7;
    i32 *var_r4_8;
    i32 *var_r4_9;
    i32 *var_r4_10;
    i32 *var_r4_11;
    void *var_r4_12;
    void *var_r4_13;
    void *var_r4_14;
    void *var_r4_15;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r0_3;
    void *temp_r0_4;
    void *temp_r0_5;
    void *temp_r0_6;
    void *temp_r0_7;
    void *temp_r0_8;
    void *temp_r0_9;
    void *temp_r0_10;
    void *temp_r0_11;
    void *temp_r0_12;
    void *temp_r0_13;
    void *temp_r0_14;
    void **temp_r1;
    void **temp_r1_2;
    void **temp_r1_3;
    void **temp_r1_4;
    void **temp_r1_5;
    void **temp_r1_6;
    void **temp_r1_7;
    void **temp_r1_8;
    void **temp_r1_9;
    void **temp_r1_10;

    temp_r0 = arg0 + 0xAEC;
    if (temp_r0 != NULL) {
        var_r4 = arg0 + 0xB14;
        if (temp_r0 != var_r4) {
            do {
                var_r4 -= 1;
                func_08000608(*var_r4);
            } while ((arg0 + 0xAEC) != var_r4);
        }
    }
    func_08000608(M2C_FIELD(arg0, i32 *, 0xAC8));
    func_08000608(M2C_FIELD(arg0, i32 *, 0xAA4));
    func_08000608(M2C_FIELD(arg0, i32 *, 0xA80));
    func_08000608(M2C_FIELD(arg0, i32 *, 0xA7C));
    temp_r0_2 = arg0 + 0xA34;
    if (temp_r0_2 != NULL) {
        var_r4_2 = arg0 + 0xA3C;
        if (temp_r0_2 != var_r4_2) {
            do {
                var_r4_2 -= 1;
                func_08000608(*var_r4_2);
            } while ((arg0 + 0xA34) != var_r4_2);
        }
    }
    func_08000608(M2C_FIELD(arg0, i32 *, 0xA30));
    temp_r0_3 = arg0 + 0x9E8;
    if (temp_r0_3 != NULL) {
        var_r4_3 = arg0 + 0x9F0;
        if (temp_r0_3 != var_r4_3) {
            do {
                var_r4_3 -= 1;
                func_08000608(*var_r4_3);
            } while ((arg0 + 0x9E8) != var_r4_3);
        }
    }
    func_08000608(M2C_FIELD(arg0, i32 *, 0x9E4));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x9C0));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x9BC));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x998));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x994));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x970));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x96C));
    temp_r0_4 = arg0 + 0x924;
    if (temp_r0_4 != NULL) {
        var_r4_4 = arg0 + 0x92C;
        if (temp_r0_4 != var_r4_4) {
            do {
                var_r4_4 -= 1;
                func_08000608(*var_r4_4);
            } while ((arg0 + 0x924) != var_r4_4);
        }
    }
    temp_r0_5 = arg0 + 0x91C;
    if (temp_r0_5 != NULL) {
        var_r4_5 = arg0 + 0x924;
        if (temp_r0_5 != var_r4_5) {
            do {
                var_r4_5 -= 1;
                func_08000608(*var_r4_5);
            } while ((arg0 + 0x91C) != var_r4_5);
        }
    }
    func_08000608(M2C_FIELD(arg0, i32 *, 0x8F8));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x8F4));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x8D0));
    func_08000608(M2C_FIELD(arg0, i32 *, 0x8CC));
    temp_r0_6 = arg0 + 0x884;
    if (temp_r0_6 != NULL) {
        var_r4_6 = arg0 + 0x88C;
        if (temp_r0_6 != var_r4_6) {
            do {
                var_r4_6 -= 1;
                func_08000608(*var_r4_6);
            } while ((arg0 + 0x884) != var_r4_6);
        }
    }
    temp_r0_7 = arg0 + 0x87C;
    if (temp_r0_7 != NULL) {
        var_r4_7 = arg0 + 0x884;
        if (temp_r0_7 != var_r4_7) {
            do {
                var_r4_7 -= 1;
                func_08000608(*var_r4_7);
            } while ((arg0 + 0x87C) != var_r4_7);
        }
    }
    temp_r0_8 = arg0 + 0x7C8;
    if (temp_r0_8 != NULL) {
        var_r4_8 = arg0 + 0x7DC;
        if (temp_r0_8 != var_r4_8) {
            do {
                var_r4_8 -= 1;
                func_08000608(*var_r4_8);
            } while ((arg0 + 0x7C8) != var_r4_8);
        }
    }
    temp_r0_9 = arg0 + 0x7B4;
    if (temp_r0_9 != NULL) {
        var_r4_9 = arg0 + 0x7C8;
        if (temp_r0_9 != var_r4_9) {
            do {
                var_r4_9 -= 1;
                func_08000608(*var_r4_9);
            } while ((arg0 + 0x7B4) != var_r4_9);
        }
    }
    temp_r0_10 = arg0 + 0x7AC;
    if (temp_r0_10 != NULL) {
        var_r4_10 = arg0 + 0x7B4;
        if (temp_r0_10 != var_r4_10) {
            do {
                var_r4_10 -= 1;
                func_08000608(*var_r4_10);
            } while ((arg0 + 0x7AC) != var_r4_10);
        }
    }
    temp_r0_11 = arg0 + 0x7A4;
    if (temp_r0_11 != NULL) {
        var_r4_11 = arg0 + 0x7AC;
        if (temp_r0_11 != var_r4_11) {
            do {
                var_r4_11 -= 1;
                func_08000608(*var_r4_11);
            } while ((arg0 + 0x7A4) != var_r4_11);
        }
    }
    temp_r1 = M2C_FIELD(arg0, void ***, 0x7A0);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 8), i32 *, 0xC));
    }
    temp_r1_2 = M2C_FIELD(arg0, void ***, 0x79C);
    if (temp_r1_2 != NULL) {
        func_080D30CC(temp_r1_2, 3, M2C_FIELD(*temp_r1_2, i32 *, 8));
    }
    temp_r1_3 = M2C_FIELD(arg0, void ***, 0x798);
    if (temp_r1_3 != NULL) {
        func_080D30CC(temp_r1_3, 3, M2C_FIELD(*temp_r1_3, i32 *, 8));
    }
    temp_r1_4 = M2C_FIELD(arg0, void ***, 0x794);
    if (temp_r1_4 != NULL) {
        func_080D30CC(temp_r1_4, 3, M2C_FIELD(*temp_r1_4, i32 *, 8));
    }
    temp_r1_5 = M2C_FIELD(arg0, void ***, 0x790);
    if (temp_r1_5 != NULL) {
        func_080D30CC(temp_r1_5, 3, M2C_FIELD(*temp_r1_5, i32 *, 8));
    }
    temp_r1_6 = M2C_FIELD(arg0, void ***, 0x78C);
    if (temp_r1_6 != NULL) {
        func_080D30CC(temp_r1_6, 3, M2C_FIELD(*temp_r1_6, i32 *, 8));
    }
    temp_r1_7 = M2C_FIELD(arg0, void ***, 0x788);
    if (temp_r1_7 != NULL) {
        func_080D30CC(temp_r1_7, 3, M2C_FIELD(*temp_r1_7, i32 *, 8));
    }
    temp_r1_8 = M2C_FIELD(arg0, void ***, 0x784);
    if (temp_r1_8 != NULL) {
        func_080D30CC(temp_r1_8, 3, M2C_FIELD(*temp_r1_8, i32 *, 8));
    }
    temp_r1_9 = M2C_FIELD(arg0, void ***, 0x780);
    if (temp_r1_9 != NULL) {
        func_080D30CC(temp_r1_9, 3, M2C_FIELD(*temp_r1_9, i32 *, 8));
    }
    var_r4_12 = arg0 + 0x77C;
    temp_r1_10 = M2C_FIELD(arg0, void ***, 0x77C);
    if (temp_r1_10 != NULL) {
        func_080D30CC(temp_r1_10, 3, M2C_FIELD(*temp_r1_10, i32 *, 8));
    }
    temp_r0_12 = arg0 + 0x73C;
    if (temp_r0_12 != NULL) {
        if (temp_r0_12 != var_r4_12) {
            do {
                var_r4_12 -= 8;
                TilePaletteManager_PalettePool_ReleaseHandle(var_r4_12, M2C_FIELD(var_r4_12, i32 *, 4));
                TilePaletteManager_PalettePool_Release(var_r4_12, 2);
            } while ((arg0 + 0x73C) != var_r4_12);
        }
    }
    temp_r0_13 = arg0 + 0x72C;
    if (temp_r0_13 != NULL) {
        var_r4_13 = arg0 + 0x73C;
        if (temp_r0_13 != var_r4_13) {
            do {
                var_r4_13 -= 8;
                TilePaletteManager_PalettePool_ReleaseHandle(var_r4_13, M2C_FIELD(var_r4_13, i32 *, 4));
                TilePaletteManager_PalettePool_Release(var_r4_13, 2);
            } while ((arg0 + 0x72C) != var_r4_13);
        }
    }
    var_r4_14 = arg0 + 0x724;
    TilePaletteManager_PalettePool_ReleaseHandle(var_r4_14, M2C_FIELD(var_r4_14, i32 *, 4));
    TilePaletteManager_PalettePool_Release(var_r4_14, 2);
    var_r4_15 = arg0 + 0x71C;
    TilePaletteManager_PalettePool_ReleaseHandle(var_r4_15, M2C_FIELD(var_r4_15, i32 *, 4));
    TilePaletteManager_PalettePool_Release(var_r4_15, 2);
    temp_r0_14 = (void *)(M2C_FIELD(arg0, i32 *, 0x718));
    if (temp_r0_14 != 0) {
        func_08050A98((i32)temp_r0_14, 3);
    }
    SceneContext_Destroy(arg0, arg1);
}
