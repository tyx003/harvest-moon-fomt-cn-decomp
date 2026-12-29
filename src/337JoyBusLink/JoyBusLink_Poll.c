#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct SoundState {
    u32 unk00;
    u8  pad04[8];
    u32 unk0C;
    u32 unk10;
    u32 unk14;
    u32 unk18;
    u32 unk1C;
    u8  pad20[0x160];
    u32 unk180;
    u32 unk184;
} SoundState;

void func_080D0318(i32);
void func_080D0398(i32, i32);
void func_080D0464(void);
i32 func_080D0494(void);
void func_080D04B0(void);

void func_080CFBE0(void) {
    SoundState *p,*p1,*p2,*p3,*p4,*p5,*p6,*p7;
    u32 t;
    u32 v;

    p = *(SoundState **)(MEM_IWRAM + 0x420);
    if (p->unk00 == 0)
        return;
    p->unk1C = p->unk184;
    if (**(u32 **)(MEM_IWRAM + 0x41C) != 0)
        goto L406;
    if (func_080D0494() == 0) {
        p1 = *(SoundState **)(MEM_IWRAM + 0x420);
        t = p1->unk180;
        if (t == 0) {
            func_080D0464();
            p2 = *(SoundState **)(MEM_IWRAM + 0x420);
            p2->unk10 = t;
            goto L406;
        }
    }
    p3 = *(SoundState **)(MEM_IWRAM + 0x420);
    if (p3->unk14 != 0) {
        p3->unk14 = 0;
        p3->unk18 = p3->unk180;
        p3->unk180 = 0;
        func_080D04B0();
    }
L406:
    p4 = *(SoundState **)(MEM_IWRAM + 0x420);
    p4->unk0C = p4->unk0C + 1;
    if (*(volatile u32 *)&p4->unk0C > 10) {
        p4->unk0C = 0;
        v = **(u32 **)(MEM_IWRAM + 0x41C);
        if (v != 0) {
            if (v == 1)
                func_080D0398(1, 0);
            else
                func_080D0398(1, 1);
        }
    }
    p5 = *(SoundState **)(MEM_IWRAM + 0x420);
    p5->unk10 = p5->unk10 + 1;
    if (**(u32 **)(MEM_IWRAM + 0x41C) > 1 && *(volatile u32 *)&p5->unk10 > 0xB4) {
        func_080D0318(0x0B);
        p6 = *(SoundState **)(MEM_IWRAM + 0x420);
        p6->unk14 = 0;
        p6->unk18 = 0x0A;
        p6->unk180 = 0;
        func_080D04B0();
    }
}
