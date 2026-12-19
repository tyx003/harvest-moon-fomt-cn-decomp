#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct Block { u32 size; u32 used; struct Block *prev; struct Block *next; } Block;

void *func_080CFA7C(u32 n) {
    Block *b;
    Block *nb;
    u32 need;
    u32 used;
    u32 size;
    u32 rest;

    need = ((n + 3) >> 2) << 2;
    for (b = *(Block **)(MEM_IWRAM + 0x418); b != 0; b = b->next) {
        used = b->used;
        if (used == 0) {
            size = b->size;
            if (size >= need) {
                if (size >= need + 0x20) {
                    nb = (Block *)((u8 *)b + need + 0x10);
                    rest = size - 0x10;
                    nb->size = rest - need;
                    nb->used = used;
                    nb->prev = b;
                    nb->next = b->next;
                    if (b->next != 0) {
                        b->next->prev = nb;
                    }
                    b->size = need;
                    b->next = nb;
                }
                b->used = 1;
                break;
            }
        }
    }
    if (b != 0) {
        return (u8 *)b + 0x10;
    }
    return 0;
}
