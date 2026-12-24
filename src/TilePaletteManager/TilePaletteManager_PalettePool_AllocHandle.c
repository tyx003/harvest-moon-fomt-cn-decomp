/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#include "prelude.h"
#include "gbaio.h"

/* 美版 AllocHandle（0x08007380, 114 B）；CN = US - 0xC。
 * 美版源码 src/AllocHandle.c 已是清洗过的版本，只改函数名。 */

typedef struct {
    u16 state;
    u16 id;
} PoolNode;

typedef struct {
    PoolNode *freeList;
    PoolNode nodes[16];
    u32 bitmap;
    u16 count;
    u16 counter;
} Pool;

extern Pool *D_03000404;

u32 TilePaletteManager_PalettePool_AllocHandle(void) {
    Pool *p;
    PoolNode *t;
    PoolNode *n;
    u32 idx;
    u32 c;
    u32 limit;
    u32 mask;
    u32 hi;
    u32 ret;

    p = *((Pool **)(MEM_IWRAM + 0x404));
    t = p->freeList;
    n = t;
    if (t) {
        p->freeList = *((PoolNode **)t);
    }
    if (n) {
        idx = t - p->nodes;
        if (idx <= 0xF) {
            p->bitmap |= 1 << (idx & 0x1F);
        }
        p->count++;
        t->state = 1;
        c = p->counter + 1;
        limit = 0xFFFF;
        if (c > limit) {
            c = 1;
        }
        n->id = c;
        p->counter = c;
        mask = 0xF;
        hi = (n->id & limit) << 4;
        do {
        } while (0);
        ret = idx;
        ret &= mask;
        ret |= hi;
    } else {
        ret = 0;
    }
    return ret;
}
