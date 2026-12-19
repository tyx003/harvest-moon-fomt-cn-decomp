#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u16 tile;
    u16 duration;
} Entry;

typedef struct {
    Entry *frames;
    u16 count;
    u16 pad;
} AnimInfo;

typedef struct {
    void *field0;
    AnimInfo anim;
    u16 frame;
    u16 timer;
    i16 speed;
    u8 active;
} SpriteAnim;

typedef struct {
    u32 pad[3];
    void (*load)(AnimInfo *out, void *self, i32 seq);
} MgrVt;

typedef struct {
    MgrVt *vt;
} Mgr;

void func_0805E5A4(SpriteAnim *a, i32 seq);

void func_0804E5C8(u32 size, void *dest, u32 color);
void func_0804E718(u32 size, void *dest, i32 a, i32 b, i32 c);

i32 func_08063B3C(i32 arg0, u32 idx, i32 arg2) {
    u16 size1[2];
    u16 size2[2];
    u8 *dest;
    i32 result;
    u16 *q;
    u16 *p;
    u16 w;
    u16 h;

    if (idx > 0xF) {
        result = 0;
    } else {
        dest = (u8 *)(idx * 0x304 + arg0);
        q = size1;
        w = 12;
        h = 2;
        p = q;
        p[0] = w;
        q[1] = h;
        func_0804E5C8(*(u32 *)size1, dest + 0xD60, 0);
        size2[0] = 12;
        size2[1] = 2;
        func_0804E718(*(u32 *)size2, dest + 0xD60, 0, 0, arg2);
        result = (i32)(dest + 0xD60);
    }
    return result;
}
