// 0x0803A0E4 -- 逐字节 MATCH（见 ../NOTES.md）
// 68 B: 虚表槽 0x14C 取列表 + 线性搜索 + func_08008B74

#include "prelude.h"

struct UnkList_0803A0E4
{
    /* +00 */ void ** begin;
    /* +04 */ void ** end;
};

struct UnkSelf_0803A0E4
{
    /* +00 */ void * game_object;
};

EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);

EC void func_0803A0E4(UnkSelf_0803A0E4 * self, u32 value)
{
    void ** vtable = *(void ***)self->game_object;
    UnkList_0803A0E4 * list =
        ((UnkList_0803A0E4 * (*)(void *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

    void ** it = list->begin;
    void ** end = list->end;
    void * entity;

    if (it != end)
    {
        do
        {
            if (func_08008CD8(*it))
            {
                it++;
            }
            else
            {
                entity = *it;
                goto call;
            }
        } while (it != end);
    }

    entity = end[-1];

call:
    func_08008B74(entity, (u16)value);
}
