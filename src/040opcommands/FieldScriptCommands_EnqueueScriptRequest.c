/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_EnqueueScriptRequest func_080129F4
#include "prelude.h"

typedef struct {u32 a,b;} Pair;
typedef struct {u32 count; Pair items[2];} Q0;
typedef struct {u32 count; Pair items[40];} Q1;
typedef struct {u32 count; Pair items[1];} Q2;
typedef struct { u8 pad[0x378]; Q0 q0; Q1 q1; Q2 q2; } Game;
extern Game *D_0300040C;
static inline void push0(Q0 *q, Pair *p) { if (q->count < 2) { Pair *d = &q->items[q->count]; if (d) *d = *p; q->count++; } }
static inline void push1(Q1 *q, Pair *p) { if (q->count < 40) { Pair *d = &q->items[q->count]; if (d) *d = *p; q->count++; } }
static inline void push2(Q2 *q, Pair *p) { if (q->count < 1) { Pair *d = &q->items[q->count]; if (d) *d = *p; q->count++; } }
void FieldScriptCommands_EnqueueScriptRequest(i32 unused, Pair *src, i32 mode)
{
    Game *g = D_0300040C;
    Q0 *q0 = &g->q0;
    switch (mode) {
    case 0: push0(q0, src); break;
    case 1: push1(&g->q1, src); break;
    case 2: push2(&g->q2, src); break;
    }
}
