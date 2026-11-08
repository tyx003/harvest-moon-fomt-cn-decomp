#include "prelude.h"

// Six trivial getters at 0x080943C0..0x080943D8, carved out of the
// .cn_fill_043b blob. Original machine code:
//
//   0x080943C0  adds r0, #12   ; bx lr    -> &self->unk_0C
//   0x080943C4  ldr  r0, [r0, #4]  ; bx lr -> self->unk_04
//   0x080943C8  movs r0, #28       ; bx lr -> 28
//   0x080943CC  ldr  r0, [r0, #8]  ; bx lr -> self->unk_08
//   0x080943D0  movs r0, #32       ; bx lr -> 32
//   0x080943D4  ldr  r0, [r0, #20] ; bx lr -> self->unk_14
//
// Field meanings are still unknown; the two constant getters ignore `self`.

struct Unk080943C0
{
    u32 unk_00;
    u32 unk_04;
    u32 unk_08;
    u32 unk_0C;
    u32 unk_10;
    u32 unk_14;
};

EC void * func_080943C0(Unk080943C0 * self)
{
    return &self->unk_0C;
}

EC u32 func_080943C4(Unk080943C0 const * self)
{
    return self->unk_04;
}

EC u32 func_080943C8(Unk080943C0 const * self)
{
    return 28;
}

EC u32 func_080943CC(Unk080943C0 const * self)
{
    return self->unk_08;
}

EC u32 func_080943D0(Unk080943C0 const * self)
{
    return 32;
}

EC u32 func_080943D4(Unk080943C0 const * self)
{
    return self->unk_14;
}
