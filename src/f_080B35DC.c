/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

M2C_UNK SoundManager_PlaySongById(i32, i32);                     /* extern */
M2C_UNK func_080B0378(void *);                       /* extern */
M2C_UNK func_080B03B4(void *);                       /* extern */

void func_080B35DC(void *arg0) {
    SoundManager_PlaySongById((i32)arg0 + 0x818, 0xB8);
    if (M2C_FIELD(arg0, i32 *, 0x83C) == 0) {
        M2C_FIELD(arg0, i32 *, 0x83C) = 1;
        func_080B0378(arg0);
        return;
    }
    M2C_FIELD(arg0, i32 *, 0x83C) = 0;
    func_080B03B4(arg0);
}
