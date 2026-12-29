/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

typedef struct {
    u8 pad0[0x580];
    u8 w580[0x24];
    i32 w5A4;
    u8 pad5A8[0x04];
    i32 w5AC;
    u8 pad5B0[0x48];
    u8 f5F8;
    u8 f5F9;
    u8 f5FA;
    u8 pad5FB[0x03];
    u8 f5FE;
    u8 f5FF;
    u8 pad600[0x09];
    u8 f609;
    u8 f60A;
    u8 pad60B[0x03];
    u8 f60E;
} Obj;

void SoundManager_PlaySongById(void *object, i32 arg);

void func_080C033C(Obj *o) {
    u8 v = o->f5FA;

    if (v == 0x13) {
        if (o->w5AC == 3) {
            o->f60A = 0;
            return;
        }
        o->f60A = 1;
        return;
    }
    if (v == 0x14) {
        o->f5F9 = 0;
        o->f5F8 = 0;
        o->f5FA = 0;
        o->f609 = 0;
        if (o->f60A == 0) {
            o->f5FF = o->f5FF + 1;
            SoundManager_PlaySongById(o->w580, 0xC7);
        } else {
            o->f5FE = o->f5FE + 1;
            SoundManager_PlaySongById(o->w580, 0xBC);
        }
        o->w5AC = 0;
        o->f60E = 1;
        o->w5A4 = 1;
        return;
    }
}
