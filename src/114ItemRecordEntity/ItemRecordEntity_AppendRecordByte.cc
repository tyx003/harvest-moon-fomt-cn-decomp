#define ItemRecordEntity_AppendRecordByte func_08037C48
#include "prelude.h"

// 0x08037C48  28 bytes
EC void func_0800FFD4(void * list, u8 value);
EC void func_08037D08(void * self);

struct Unk_08037C48
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
    STRUCT_PAD(0x14, 0x18);
    /* +18 */ void * unk_18;
};

EC void ItemRecordEntity_AppendRecordByte(Unk_08037C48 * self, u8 const * arg)
{
    func_0800FFD4(self->unk_18, *arg);

    if (self->unk_10 != nullptr)
        func_08037D08(self->unk_10);
}
