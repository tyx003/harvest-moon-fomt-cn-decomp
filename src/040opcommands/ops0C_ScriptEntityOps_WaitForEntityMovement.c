/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode0C_WaitForEntityMovement func_08012094

/* ScriptEntityOps_Opcode0C_WaitForEntityMovement —— 脚本操作码 0x0C：等待实体移动完成
 *
 * 脚本里 `0x0C [实体 id]`：让脚本暂停，直到该实体把当前这段移动走完。
 * 分发表（f_0803F550.cc 的 case 0xc）里以 ENT（实体/脚本上下文）和实体 id 为参数调用。
 *
 * 对象链:
 *   arg0 (ENT)         脚本/实体上下文
 *     +4               → base：脚本场景对象
 *       +0xA8          → world：世界对象（GameObject 实现类，*world 是它的 vtable）
 *         vtable+0x40  → GameObject::GetEntity(entity_id)，参数 a = 实体 id
 *       +0x9C          → 脚本等待状态（STATE；22 = “等实体移动完成”）
 *       +0xE4          → 正在等待的实体指针
 *
 * 流程:
 *   entity = world->GetEntity(a)    （找不到则 entity = 0）
 *   base->entity_to_wait = entity
 *   if (entity) state = 22          （找不到实体时什么都不做，脚本不会卡住）
 *
 * 之后脚本引擎在等待状态 22 的帧里检查实体是否已经停下
 * （f_080D7930.c 的 case 22：func_08032104(base->entity) == 1 → 清 +0xE4、STATE = 2 继续）。
 *
 * 备注:
 *   - 取虚函数用的是 _call_via_r2（`bx r2` 跳板），原 ROM 就是这么生成的；如果改成
 *     普通函数指针调用会变成 blx r2，字节就对不上了。
 *   - 最后那句 F((u8 *)base+0xE4, i32, -0x48) = 22 其实就是 base+0x9C：这么写是为了让
 *     agbcc 复用 base+0xE4 的地址再 subs #0x48 得到 0x9C（见函数反汇编），直接写 0x9C
 *     会少编译出一条 subs 指令。
 *   - 原文件里没用到的 extern 声明（sub_08033B98、sub_08008CE4、MusicPlaySongById、
 *     sub_08008B9C、sub_08008BC4、sub_080123A0、Script_PlaySong、sub_08012250）已删。
 */

#include "prelude.h"

#define F(p, t, o) (*(t *)((u8 *)(p) + (o)))

/* asm/call_via.s 的 `bx r2` 跳板：r0/r1 原样传参，调用 r2 指向的函数 */
void *_call_via_r2(void **, i32, i32);

void ScriptEntityOps_Opcode0C_WaitForEntityMovement(void *p, i32 a)
{
    void *base;      /* 脚本场景对象 */
    void **world;    /* 世界对象（GameObject） */
    void *entity;    /* 找到的实体 */

    base = F(p, void *, 4);
    world = F(base, void **, 0xA8);
    entity = _call_via_r2(world, a, F(*world, i32, 0x40));  /* world->GetEntity(a) */
    F(base, void *, 0xE4) = entity;                          /* 记下要等的实体 */
    if (entity)
        F((u8 *)base + 0xE4, i32, -0x48) = 22;               /* base+0x9C：STATE = 22（等移动完成） */
}
