#include "prelude.h"
#define PlayerActor_SelectNearestAnimal func_0802A9C0
#define PlayerActor_GetFacingInteractionBounds func_0802A92C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define W1(x) do{x}while(0);
#define W5(x) W1(W1(W1(W1(W1(x)))))
#define W10(x) W5(W5(x))
typedef struct { i16 f0, f1, f2, f3; } RectAC40;

void PlayerActor_GetFacingInteractionBounds(RectAC40 *out, void *self, u8 mode);
void *sub_080D3960(void *a, i32 b, void *fn);
i32 sub_080D395C(void *p, i32 v);

typedef struct{u8 bytes[3];u8 last;}__attribute__((aligned(4))) TargetFn;
static inline void callF(RectAC40*out,void*m,TargetFn*fn){((i32(*)(void*,void*,TargetFn))sub_080D3960)(out,m,*fn);}
typedef struct{i16 v[4]; struct{u8 q[3];} e[0];} V2B; static inline V2B *const AsV2(void*p){return (V2B*)p;}
void PlayerActor_SelectNearestAnimal(void *self, i32 a0, i32 b0) { i32 a, b;
    RectAC40 r0, r1, r2;
    RectAC40 *p1;
    RectAC40 *p2;
    void *root;
    i32 id, x, y, best, distance, candidate;
    u8 accepted[1];
    void *other;
    u32 index;

    b = b0; a = a0; root = *(void **)self;
    id = *(u16 *)((u8 *)self + 4);
    x = *(i16 *)((u8 *)self + 0x0A);
    y = *(i16 *)((u8 *)self + 0x0E);
    PlayerActor_GetFacingInteractionBounds(&r0, self, *(u8 *)((u8 *)self + 0x20));
    r1 = r0;
    p1 = &r1;
    // Search the animal slots in order. Slot 100 is the no-target sentinel.
    best = 100;
    distance = 0;
    index = 43;
    p2 = &r2;
    do {
        W1(candidate = index;)
        other = (*(void *(**)(void *, i32))((u8 *)*(u32 *)root + 0x40))(root, index);
        accepted[0] = 0;
        if (other != 0 && *(u16 *)((u8 *)other + 4) == id) {
            { void **vt = *(void ***)((u8 *)other + 0x14); *AsV2(p2) = ((V2B (*)(void *))vt[3])(other); }
            if (((p1->f0 - p2->f2) & (p2->f0 - p1->f2) & (p1->f1 - p2->f3) & (p2->f1 - p1->f3)) < 0) {
                i32 n;
                W10(W1(n = a >> 16;))
                if (n == 0) goto acc;
                {
                    i32 v;
                    if (n > 0) {
                        v = *(i32 *)((u8 *)*(u32 *)((u8 *)other + (i16)b) + n * 4 - 4);
                    } else {
                        W10(v = b;)
                    }
                    if ((u8)((i32 (*)(void *))v)((u8 *)other + (i16)a)) {
                    acc:
                        accepted[0] = 1;
                    }
                }
            }
        }
        if (accepted[0]) {
            // Keep the nearest eligible animal; equal distances keep the earlier slot.
            i32 dx, dy, d;
            dx = *(i16 *)((u8 *)other + 0x0A) - x;
            dy = *(i16 *)((u8 *)other + 0x0E) - y;
            { i32 d0 = dx * dx + dy * dy; lblD: d = d0; }
            if (best == 100 || distance > d) {
                best = candidate;
                distance = d;
            }
        }
        index++;
    } while (index <= 69);
    *(u8 *)((u8 *)self + 0xB2) = (u8)best;
}
