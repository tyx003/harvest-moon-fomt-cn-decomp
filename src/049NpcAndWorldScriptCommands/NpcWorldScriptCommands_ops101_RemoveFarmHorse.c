/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops101_RemoveFarmHorse func_08014C04
#include "prelude.h"

extern void func_08009C5C(void *);

void NpcWorldScriptCommands_ops101_RemoveFarmHorse(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    if (arg1 == 0) {
        void *q = *(void **)((u8 *)p + 0xA8);
        void *v = *(void **)q;
        void *t;
        ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x3C))(q, 0x2C);
        t = *(void **)((u8 *)p + 0x8C);
        func_08009C5C((void *)((u8 *)t + 0x14));
    }
}
