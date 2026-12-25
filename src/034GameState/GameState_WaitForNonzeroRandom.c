/* HMcn semantic names: generated ABI aliases */
#define GameState_WaitForNonzeroRandom func_08010328
#include "prelude.h"

extern i32 func_080D099C(void);

i32 GameState_WaitForNonzeroRandom(void) {
    i32 r;
    while (!(r = func_080D099C())) {
    }
    return r;
}
