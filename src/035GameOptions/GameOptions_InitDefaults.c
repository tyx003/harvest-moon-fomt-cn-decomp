/* HMcn semantic names: generated ABI aliases */
#define GameOptions_InitDefaults func_080114D8
#include "prelude.h"

typedef struct {
    u8 b0 : 1;
    u8 b1 : 1;
    u8 b2 : 1;
    u8 b3 : 1;
    u8 rest : 4;
} Bits114D8;

void GameOptions_InitDefaults(Bits114D8 *arg0) {
    arg0->b0 = 0;
    arg0->b1 = 1;
    arg0->b2 = 1;
    arg0->b3 = 1;
}
