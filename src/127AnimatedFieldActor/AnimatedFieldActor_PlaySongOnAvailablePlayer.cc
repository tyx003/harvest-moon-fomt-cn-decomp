/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
// 0x0803A0E4 -- 逐字节 MATCH（见 ../NOTES.md）
// 68 B: 虚表槽 0x14C 取列表 + 线性搜索 + func_08008B74

#include "prelude.h"

#define AnimatedFieldActor_PlaySongOnAvailablePlayer func_0803A0E4

struct UnkList_0803A0E4
{
    /* +00 */ void ** begin;
    /* +04 */ void ** end;
};

struct UnkSelf_0803A0E4
{
    /* +00 */ void * game_object;
};

EC bool SoundManager_Unresolved_08008CD8(void * entity);
EC void SoundManager_PlaySongById(void * entity, u16 value);

EC void AnimatedFieldActor_PlaySongOnAvailablePlayer(UnkSelf_0803A0E4 * self, u32 value)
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
            if (SoundManager_Unresolved_08008CD8(*it))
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
    SoundManager_PlaySongById(entity, (u16)value);
}
