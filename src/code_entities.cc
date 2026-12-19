#include "prelude.h"

#include "entity_actor.hh"

#include "dog.hh"

#include "chicken.hh"

#include "horse.hh"

#include "barn_animal.hh"

#include "cow.hh"

#include "sheep.hh"

#include "held_item.hh"

/* Farmer 在 0x08028E10 里被解引用（func_0800ED0C(*self->unk_38)），需要完整定义。 */
#include "farmer.hh"

// 反编译自 recon/fomt_cn/cn_src/code_entities_cn.s（0x0801FDF4..0x08032070）

EC SECTION(".ce_0801FDF4") bool func_0801FDF4(AActorEntity * a)
{
    return a->game_object->vfunc_14() == a->location_map;
}

EC SECTION(".ce_0801FDF4") void func_0801FE14(AActorEntity * a, u32 v)
{
    u32 x = 0;
    u32 y = 0;

    if (v != 0)
    {
        u8 facing = a->facing;

        switch (facing)
        {
        case 0:
            y = v;
            break;
        case 1:
            y = -v;
            break;
        case 2:
            x = -v;
            break;
        case 3:
            x = v;
            break;
        }
    }

    a->x_speed_q16 = x;
    a->y_speed_q16 = y;
}

struct Entity_080E6554 : public AActorEntity
{
    Entity_080E6554();

    /* +30 */ bool unk_30;
};

struct EntityList
{
    /* +00 */ void ** begin;
    /* +04 */ void ** end;
};

EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);
EC bool func_0805E5D8(void * animator);

EC SECTION(".ce_0801FDF4") void func_0801FE58(Entity_080E6554 * self, u32 arg)
{
    if (!self->unk_30 && func_0801FDF4(self))
    {
        void ** vtable = *(void ***)self->game_object;
        EntityList * list =
            ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
        func_08008B74(entity, arg);
        self->unk_30 = true;
    }
}

EC SECTION(".ce_0801FDF4") bool func_0801FEC4(Entity_080E6554 * self)
{
    UnknownEntityThing * ptr = self->unk_10.Get();

    if (ptr != nullptr)
    {
        bool result = false;

        SpriteAnimator * anim = &ptr->sprite_animator;

        bool flag = false;

        if (*(u16 *)((char *)anim + 0xE) != 0)
            flag = *(i16 *)((char *)anim + 0x10) != 0;

        if (!flag)
        {
            result = true;
        }
        else if (func_0805E5D8(anim))
        {
            result = true;
        }

        return result;
    }

    return true;
}

struct MoveBounds
{
    /* +00 */ i32 unk_00;
    /* +04 */ i32 unk_04;
    /* +08 */ i32 unk_08;
    /* +0C */ i32 unk_0C;
    STRUCT_PAD(0x10, 0x28);
    /* +28 */ i32 unk_28;
};

EC void func_080AB294(MoveBounds * bounds);
EC void func_080AB308(MoveBounds * bounds);
EC void func_080AB380(MoveBounds * bounds);
EC void func_080AB3FC(MoveBounds * bounds);

static inline i32 GetLimit0(MoveBounds * bounds)
{
    i32 value = bounds->unk_00;

    if (value > bounds->unk_28)
    {
        func_080AB294(bounds);
        return bounds->unk_00;
    }

    return value;
}

static inline i32 GetLimit4(MoveBounds * bounds)
{
    i32 value = bounds->unk_04;

    if (value < -bounds->unk_28)
    {
        func_080AB308(bounds);
        return bounds->unk_04;
    }

    return value;
}

static inline i32 GetLimit8(MoveBounds * bounds)
{
    i32 value = bounds->unk_08;

    if (value < -bounds->unk_28)
    {
        func_080AB380(bounds);
        return bounds->unk_08;
    }

    return value;
}

static inline i32 GetLimitC(MoveBounds * bounds)
{
    i32 value = bounds->unk_0C;

    if (value > bounds->unk_28)
    {
        func_080AB3FC(bounds);
        return bounds->unk_0C;
    }

    return value;
}

EC SECTION(".ce_0801FDF4") void func_0801FF04(AActorEntity * self, MoveBounds * bounds)
{
    i32 x_q16 = self->x_q16;
    i32 y_q16 = self->y_q16;
    i32 x = x_q16 + self->x_speed_q16;
    i32 y = y_q16 + self->y_speed_q16;

    if (bounds)
    {
        MoveBounds & b = *bounds;
        i32 old_x = x_q16 >> 16;
        i32 old_y = y_q16 >> 16;
        i32 dy = (y >> 16) - old_y;
        i32 dx = (x >> 16) - old_x;

        if (dy > 0 && dy > GetLimit0(&b))
            y = (old_y + GetLimit0(&b)) << 16;

        if (dy < 0 && dy < GetLimit4(&b))
            y = (old_y + GetLimit4(&b)) << 16;

        if (dx < 0 && dx < GetLimit8(&b))
            x = (old_x + GetLimit8(&b)) << 16;

        if (dx > 0 && dx > GetLimitC(&b))
            x = (old_x + GetLimitC(&b)) << 16;
    }

    self->x_q16 = x;
    self->y_q16 = y;
}

// 0x08020034 —— Entity_080E6554 系共享的 GetBox()（虚表 slot +0x0C）
// 读 x_q16 / y_q16 的高半字（定点坐标的整数部分），算出 14×14 的包围盒。
// 注意：ROM 用的是 ldrsh（半字加载，= i32 >> 16），不是 ldrsb。
// Box(x, y-2, 14, 14) 的四参构造展开为：
//   x1 = x-7, y1 = y-9, x2 = x+7, y2 = y+5
EC SECTION(".ce_0801FDF4") Box Entity_080E6554_GetBox(Entity_080E6554 const & self)
    asm("func_08020034");

EC SECTION(".ce_0801FDF4") Box Entity_080E6554_GetBox(Entity_080E6554 const & self)
{
    return Box(self.x_q16 >> 16, (self.y_q16 >> 16) - 2, 14, 14);
}


EC SECTION(".ce_08020058") void func_08020058()
{
}

// 0x08020060..0x0802009C：17 个内联槽位（.s 里没有符号，原样按 C++ 复现）
EC SECTION(".ce_08020058") void sub_0802005C() {}
EC SECTION(".ce_08020058") u32 sub_08020060() { return 0; }
EC SECTION(".ce_08020058") u32 sub_08020064() { return 0; }
EC SECTION(".ce_08020058") u32 sub_08020068() { return 0; }
EC SECTION(".ce_08020058") u32 sub_0802006C() { return 0; }
EC SECTION(".ce_08020058") u32 sub_08020070() { return 0; }
EC SECTION(".ce_08020058") u32 sub_08020074() { return 0; }
EC SECTION(".ce_08020058") u32 sub_08020078() { return 0; }
EC SECTION(".ce_08020058") u32 sub_0802007C() { return 0; }
EC SECTION(".ce_08020058") void sub_08020080() {}
EC SECTION(".ce_08020058") void sub_08020084() {}
EC SECTION(".ce_08020058") void sub_08020088() {}
EC SECTION(".ce_08020058") void sub_0802008C() {}
EC SECTION(".ce_08020058") u32 sub_08020090() { return 5; }
EC SECTION(".ce_08020058") u32 sub_08020094() { return 5; }
EC SECTION(".ce_08020058") void sub_08020098() {}
EC SECTION(".ce_08020058") void sub_0802009C() {}
EC SECTION(".ce_08020058") void sub_080200A0() {}

struct Entity_080E64C8 : public Entity_080E6554
{
    Entity_080E64C8();

    /* +34 */ Dog * dog;
    /* +38 */ u32 unk_38;
    /* +3C */ i16 unk_3C;
    /* +3E */ i16 unk_3E;
    /* +40 */ bool unk_40;
    /* +41 */ u8 unk_41;
};

EC void func_0801FDCC(void * self, GameObject * game_object, ActorLocation const & location, u32 anim_id);
EC SECTION(".ce_08020058") void func_080201A4(Entity_080E64C8 * self, u32 arg);
EC SECTION(".ce_08020EA0") u32 func_08020FF8(Entity_080E64C8 * self);
EC SECTION(".ce_08020EA0") void func_08021054(Entity_080E64C8 * self);
EC SECTION(".ce_08020EA0") void func_08020F78(Entity_080E64C8 * self, u32 arg_1, u32 facing);
EC void func_08038108(void * other, i32 x, i32 y, u32 unk_22, u32 facing);
extern void * vtable_unk_080E64C8[];

EC SECTION(".ce_08020058") Entity_080E64C8 * func_080200A4(Entity_080E64C8 * self, GameObject * game_object, void * actor, u32 arg)
{
    Actor location(*(Actor *)actor);

    func_0801FDCC(self, game_object, *(ActorLocation *)&location, 0x340);

    *(void **)((char *)self + 0x14) = vtable_unk_080E64C8;
    self->dog = (Dog *)actor;
    self->unk_38 = arg;
    self->unk_40 = false;

    if (*(u32 *)((char *)actor + 0x20) == 5)
    {
        void * other =
            ((void * (*)(GameObject *, u32))(*(void ***)game_object)[0x40 / 4])(game_object, 0x4B);

        if (other != nullptr)
        {
            if (*(u16 *)((char *)other + 4) == self->location_map)
            {
                func_08038108(other, self->x_q16, self->y_q16, *(u16 *)((char *)self + 0x22), self->facing);
            }
            else
            {
                func_080201A4(self, 0);
            }
        }
    }

    func_08020F78(self, func_08020FF8(self), self->facing);

    return self;
}

// 0x08020344：.s 里冻结的 108 字节（无符号），原样保留
asm(".align 2, 0\n"
    ".L080203A4:\n"
    ".syntax divided\n");
// object 0x344（CN 0x08020138，US 0x080203A4，108 字节）：实体析构（删除版）
EC SECTION(".ce_08020058") void sub_08020138(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E5908;

    if (*(u8 *)((char *)self + 0x40) != 0)
    {
        *(u32 *)((char *)self + 8) = (i32)(*(i16 *)((char *)self + 0x3C)) << 16;
        *(u32 *)((char *)self + 0xC) = (i32)(*(i16 *)((char *)self + 0x3E)) << 16;
    }

    AActorEntity * e = (AActorEntity *)self;
    ((Actor *)*(void **)((char *)self + 0x34))->SetLocation(e->GetLocation());

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}

EC void func_080201A4(Entity_080E64C8 * self, u32 arg)
{
    if (self->dog->unk_20 == 5)
        func_08021054(self);

    UnkBarnAnimal2C param;
    param.unk_00 = arg;
    param.unk_02 = 0;

    self->dog->method_0809BB48(&param);

    func_08020F78(self, 0, self->facing);
}

EC SECTION(".ce_08020058") bool func_080201F4(Entity_080E64C8 * self)
{
    return self->dog->unk_20 == 5;
}

// 0x08020474：.s 里冻结的 88 字节（无符号）
asm(".align 2, 0\n"
    ".byte 0x10, 0xb5, 0x04, 0x1c, 0x00, 0xf0, 0x28, 0xf8, 0x21, 0x1c, 0x30, 0x31\n"
    ".byte 0x00, 0x20, 0x08, 0x70, 0xa0, 0x8c, 0x00, 0x28, 0x01, 0xd0, 0x01, 0x38\n"
    ".byte 0x00, 0xe0, 0xe0, 0x8c, 0xa0, 0x84, 0x22, 0x69, 0x00, 0x2a, 0x04, 0xd0\n"
    ".byte 0x50, 0x68, 0xc1, 0x68, 0x10, 0x1c, 0xb2, 0xf0, 0x49, 0xff, 0x10, 0xbc\n"
    ".byte 0x01, 0xbc, 0x00, 0x47, 0x30, 0xb5, 0x04, 0x1c, 0x0d, 0x1c, 0x11, 0xf0\n"
    ".byte 0x5f, 0xff, 0x00, 0x06, 0x00, 0x28, 0x02, 0xd0, 0x20, 0x1c, 0x00, 0xf0\n"
    ".byte 0x07, 0xf8, 0x20, 0x1c, 0x29, 0x1c, 0x11, 0xf0, 0xb3, 0xff, 0x30, 0xbc\n"
    ".byte 0x01, 0xbc, 0x00, 0x47\n");

// ---------------------------------------------------------------------------
// func_08020260（Dog 每帧更新；object 偏移 0x46C，CN 0x08020260，0xC40 字节）
//
// 这是 code_entities 里最大、最复杂的一个函数：7 个状态 + 两个分支 + 公共尾。
// C++ 翻译草稿已经完成（analysis/tmp_mig2/dog_update.cc，语义完整），
// 与参考的差距只剩寄存器分配：
//   - 逐字节相同 1593 / 3136；七个 case 的入口地址与参考完全一致
//   - case 0..5 的指令数逐段相同；case 6 少 10 条
//   - 栈帧 0xF8 vs 0xFC（参考多一个溢出槽，装 case 5 的 ex）
//
// 已证明这三处都不是源码写法能解决的（见 analysis/080204CC_ANALYSIS.md
// 第 33~37 节）。agbcc 的分配器（ref/agbcc/gcc/global.c）按
//   pri = floor_log2(n_refs) * n_refs / live_length
// 降序处理，再按寄存器编号从小到大取第一个空闲的 —— 寄存器选择是 RTL 的纯函数。
// 而我们这一段的 RTL 与参考对不齐：八种序言写法产出的代码完全相同，
// 参考那种"先 movs r1,#0 再 movs r0,#0"的形状复现不出来。
//
// 所以按本文件既有惯例（见上面 func_08020034 等）先冻结为字节；
// C++ 草稿保留在 analysis/ 下作为语义说明。
//
// 结构对照（object 偏移）：
//   0x46C..0x5B8   序言：game_object / dog / 成长阶段 / map / vfunc_34 / GetBox
//   0x5B8..0x6EE   被抱起分支（unk_40 && unk_24 == 0）
//   0x6EE..0x846   非抱起分支：区域注册 + 预移动夹取 + 写 +0x3C/+0x3E
//   0x846..0x870   switch (dog->unk_20)，跳转表在 0x854
//   0x870..0x9F4   case 0：计时 + 四方向夹取 + gUnk_080F0838 查表
//   0x9F4..0xAD8   case 1：两个计时器 + 附近实体 func_080AB678 / 0xB4 参数
//   0xAD8..0xBB4   case 2：7 位计数 + unk_24.b 坐标 + func_080AB890
//   0xBB4..0xCD8   case 3：vfunc_40(0x4B) + 7 格距离
//   0xCD8..0xD84   case 4：亲密度公式 (aff*960)/0xFB+0x1E0
//   0xD84..0xEAC   case 5：0xF 距离 + func_0803812C
//   0xEAC..0x1040  case 6：vfunc_40(0x2D) + GetAdequacy 随机判定
//   0x1040..0x10AC 公共尾：func_0801FF04 应用速度 + 写回 found
/* asm 已抽到 src/code_entities/ce_08020260.s */;

// ---------------------------------------------------------------------------
// 0x0802110C（object 0x10AC，36 字节）：按成长阶段从 gUnk_080F0908 取一项
//   idx 先乘 2 变成字节偏移；成长阶段为 1 时再加 0x1A（= 0xD 项）
EC u8 gUnk_080F0908[];

EC SECTION(".ce_08020EA0") u32 func_08020EA0(Entity_080E64C8 * a, u32 idx)
{
    u32 off = idx;
    u8 const * tbl = gUnk_080F0908;

    off <<= 1;

    if (a->dog->GetGrowthStage() == Dog::STAGE_1)
        off += 0x1A;

    return *(u16 *)(tbl + off);
}

// ---------------------------------------------------------------------------
// 0x08021130（object 0x10D0，180 字节）：按 idx 返回一个值，idx==12 时用包围盒算宽度
//
// C++ 版本已经非常接近（跳转表、Box 的 sp->sp+8 拷贝、w 的位置都对上了），
// 只差跳转表之后各块的排放顺序：参考是
//     表 -> default(return 0) -> case1 -> case2 -> case12
// gcc 给我们的是
//     表 -> case1 -> case2 -> case12 -> default
// 于是 bhi 的偏移是 0x20 与 0x4a 的差别。先冻结为字节（详见分析文档第 40 节）。
// 0x08020EC4（object 0x0E24，180 字节）：按 idx 返回一个值，idx==12 时用包围盒算宽度
EC SECTION(".ce_08020EA0") i32 func_08020EC4(Entity_080E64C8 * a, u32 idx)
{
    switch (idx)
    {
    default:
    case 0:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
    case 11:
        return 0;
    case 1:
        return 0x8000;
    case 2:
        return 0x10000;
    case 12:
    {
        Box box;
        box = a->GetBox();
        Box * pb = &box;

        i32 v = 16;

        switch (a->facing)
        {
        default:
            break;
        case 0:
        case 1:
            v = (pb->y2 - pb->y1) + 16;
            break;
        case 2:
        case 3:
            v = (pb->x2 - pb->x1) + 16;
            break;
        }

        return (v << 16) / 30;
    }
    }

    return 0;
}

// ---------------------------------------------------------------------------
// 0x080211E4（object 0x1184）：设置动画与朝向，并通知随从/物品系统
EC i32 func_08020EC4(Entity_080E64C8 * a, u32 idx);
EC void func_08032118(Entity_080E64C8 * a, u32 v, u32 flag);
EC void func_0803215C(Entity_080E64C8 * a);
EC void func_08020F78(Entity_080E64C8 * a, u32 anim, u32 facing)
{
    if (anim != 0xC && a->unk_40 != 0)
        anim = 0xC;

    u32 id = func_08020EA0(a, anim);

    if (a->anim_id != id)
        a->SetAnim(id);

    if (a->facing != facing)
        a->SetAnimFacing(facing);

    func_0801FE14(a, func_08020EC4(a, anim));

    if (anim != a->unk_41)
    {
        i32 v = -1;

        if (anim == 8)
            v = 8;

        if (v >= 0)
            func_08032118(a, v, 1);
        else
            func_0803215C(a);
    }

    a->unk_41 = anim;
}
// ---------------------------------------------------------------------------
// 0x08021264（object 0x1204，92 字节）：按 Dog 的状态给出当前动画号
//
// 注意 default 必须写在 switch 的**最前面**：gcc 会把 default 块排在跳转表之后，
// 参考正是这个布局；写成常规顺序（case 在前、default 在后）会让 default 落到
// 函数末尾，bhi 的偏移从 0x15 变成 0x24。
EC u32 func_08020FF8(Entity_080E64C8 * a)
{
    switch (a->dog->unk_20)
    {
    default:
        return 3;
    case 4:
        return 3;
    case 0:
        return *(u8 *)((char *)a->dog + 0x26);
    case 1:
    case 2:
    case 3:
    case 5:
        return 2;
    case 6:
        return (*(u8 *)((char *)a->dog + 0x26) != 0) ? 0xB : 2;
    }
}

// ---------------------------------------------------------------------------
// 0x080212C0..0x08021344（object 0x1260，228 字节）
//
// 沿朝向把 vfunc_40(0x4B) 拿到的实体从自己的坐标推开 n 格（n 从 8 递减），
// 越界或目标不在同一地图时停止：
//     e = game_object->vfunc_40(0x4B)
//     e 为空或 e->[0x26] == 0 时直接返回
//     n = 8；若 map 既不等于 game_object->vfunc_14() 也不等于 2，则 n = 0
//     m = game_object->vfunc_34(map)
//     do { switch (facing) 用 x/y 与 (n << 16) 写 e->x_q16 / e->y_q16 }
//     while (--n >= 0 && func_080ABAA8(&m, e->GetBox()))
//     func_08038290(e)
//
// 逐字节匹配的要点（踩坑记录）：
//   - game_object 必须缓存成局部量，否则 vfunc_14 调用后会被重新加载（差 4 字节）；
//   - (n << 16) 必须是循环体里的局部量 d，否则四条分支里各算一次（差 6 字节）；
//   - switch 的值必须先复制到局部 u8 facing，参考里那条 adds r2,r0 才会出现；
//   - &m 要先存进局部指针 pm，参考才把地址提到循环外（mov r7,sp）。
// 0x1344 起是 12 + 148 字节的无名函数，仍然冻结。
EC bool func_080ABAA8(UnkMap * map, Box const & box);
EC void func_08038290(void * entity);

// 0x080212C0（object 0x1260，228 字节）：沿朝向把目标实体推离 8 格，越界即停
EC void func_08021054(Entity_080E64C8 * self)
{
    AActorEntity * e = (AActorEntity *)((void * (*)(GameObject *, u32))(*(void ***)self->game_object)[0x40 / 4])(self->game_object, 0x4B);

    if (e == nullptr)
        return;

    if (*(u8 *)((char *)e + 0x26) == 0)
        return;

    i32 x = self->x_q16;
    i32 y = self->y_q16;
    i32 n = 8;
    u16 map = self->location_map;
    GameObject * game_object = self->game_object;

    if (map != game_object->vfunc_14() && map != 2)
        n = 0;

    UnkMap m = game_object->vfunc_34(map);
    UnkMap * pm = &m;

    do
    {
        i32 d = n << 16;
        u8 facing = self->facing;

        switch (facing)
        {
        case 0:
            e->x_q16 = x;
            e->y_q16 = y + d;
            break;
        case 1:
            e->x_q16 = x;
            e->y_q16 = y - d;
            break;
        case 2:
            e->x_q16 = x - d;
            e->y_q16 = y;
            break;
        case 3:
            e->x_q16 = x + d;
            e->y_q16 = y;
            break;
        }
    } while (--n >= 0 && func_080ABAA8(pm, e->GetBox()));

    func_08038290(e);
}

// 0x08021344..0x080213E4（object 0x1344，160 字节）：两个无名函数，冻结
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L080213A4:\n"
    ".byte 0x40, 0x30, 0x00, 0x78, 0x01, 0x21, 0x48, 0x40, 0x70, 0x47, 0x00, 0x00\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x40, 0x30, 0x00, 0x78, 0x00, 0x28, 0x35, 0xD1, 0x60, 0x6B\n"
    ".byte 0x00, 0x6A, 0x05, 0x28, 0x02, 0xD1, 0x20, 0x1C, 0xFF, 0xF7, 0x7A, 0xFF, 0x78, 0x20, 0x8A, 0xF0\n"
    ".byte 0x2D, 0xF8, 0xF0, 0x30, 0x00, 0x04, 0x00, 0x0C, 0x16, 0x4A, 0x00, 0x99, 0x11, 0x40, 0x01, 0x43\n"
    ".byte 0x15, 0x48, 0x01, 0x40, 0xF0, 0x20, 0x80, 0x03, 0x01, 0x43, 0x14, 0x48, 0x01, 0x40, 0x14, 0x48\n"
    ".byte 0x01, 0x40, 0x00, 0x91, 0x60, 0x6B, 0x69, 0x46, 0x7A, 0xF0, 0x06, 0xFA, 0x20, 0x1C, 0xFF, 0xF7\n"
    ".byte 0x31, 0xFF, 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C, 0xFF, 0xF7, 0xEA, 0xFE\n"
    ".byte 0x60, 0x6B, 0x0A, 0x21, 0x79, 0xF0, 0xB4, 0xFD, 0x20, 0x1C, 0x02, 0x21, 0x00, 0x22, 0x10, 0xF0\n"
    ".byte 0xB1, 0xFF, 0x20, 0x1C, 0xAA, 0x21, 0xFE, 0xF7, 0x4D, 0xFE, 0x01, 0xB0, 0x10, 0xBC, 0x01, 0xBC\n"
    ".byte 0x00, 0x47, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x80, 0xFF, 0xFF, 0xFF, 0x7F, 0xFF\n"
    ".byte 0xFF, 0xFF, 0xFF, 0x00\n"
    ".syntax divided\n");

EC u32 func_0801FDAC(u32 value);

// 0x08021444（object 0x13E4，216 字节）：NPC 对话触发
EC SECTION(".ce_08020EA0") void func_080211D8(Entity_080E64C8 * self, Location const * loc)
{
    if (loc->map != self->location_map)
        return;

    if (self->dog->unk_20 == 5)
        return;

    u32 aff = self->dog->GetAffection();
    u32 reach = func_0801FDAC(aff);

    i32 sx = (i16)(self->x_q16 >> 16);
    i32 dx = loc->x - sx;
    i32 sy = (i16)(self->y_q16 >> 16);
    i32 dy = loc->y - sy;

    if (dx * dx + dy * dy > (i32)(reach * reach))
        return;

    if (self->dog->unk_20 == 5)
        func_08021054(self);

    UnkBarnAnimal2C_x2 param;
    *(u32 *)&param.a = (u16)(aff * 15 * 64 / 0xFB + 0x1E0);
    self->dog->method_0809BB54(&param);

    if (!self->unk_40)
        func_08020F78(self, func_08020FF8(self), self->facing);

    self->dog->SetHasTalkedToday();
}

// 0x080212B0（**真实代码 0xE0 字节**，0x08021390 起是另一个函数）
//
// ★ `hmcn.elf` 的尺寸 0x100 虚高：0x08021390 那个函数在 asm 块里是冻结的
//   `.byte`，ELF 里没有符号，所以「下一个符号 − 本符号」算成了 0x100。
//   真正的下一个函数在 0x08021390（`push {r4,lr}`），故本函数 0x080212B0..
//   0x0802138F = 0xE0（含末尾 4 字节字面量池 0x000003FF）。
//
// "玩耍"版，骨架与已 MATCH 的 func_080211D8 同形：
//   GetGrowthStage() == 1 才继续 → map 相同 → GetAdequacy() →
//   reach = func_0801FDAC(adq) → dx/dy 位域解码 + 距离平方比较 →
//   func_0801FE58(self, 0xA9) → dog->unk_20 == 5 时 func_08021054(self) →
//   (adq*15*64)/0xFB + 0x1E0 写进 UnkBarnAnimal2C_x2 再 method_0809BB70 →
//   unk_40 == 0 时 func_08020F78(self, func_08020FF8(self), facing) →
//   SetHasPlayedToday()。
//
// 要点：
//  * adq 必须**存下来**（ROM 里 `mov r8, r0`）。
//  * 参数写 `*(u32 *)&param.a = (u16)(...)` 才得到 ROM 的整字 `str r0,[sp]`。
//  * Location 的 map/x/y 是 PACKED 位域（map:10 / x:16 / y:16）。
//  * 写 `!= 1` 而**不是** `!= Dog::STAGE_1`：后者在独立 TU 里是 cmp，并入大 TU
//    后变成 movs/eors/negs/orrs/cmp/blt（+8 字节）。这是 integ --verify 抓出来的。
//  * bl 目标核对（8 个，全部 const 且无重载歧义）：
//        GetGrowthStage__C3Dog / GetAdequacy__C3Pet / SetHasPlayedToday__3Pet
//        method_0809BB70__3DogPC18UnkBarnAnimal2C_x2
//        func_0801FDAC / func_0801FE58 / func_08021054 / func_08020FF8 / func_08020F78



EC SECTION(".ce_08020EA0") void func_080212B0(Entity_080E64C8 * self, Location const * loc)
{
    if (self->dog->GetGrowthStage() != 1)
        return;

    if (loc->map != self->location_map)
        return;

    u32 adq = self->dog->GetAdequacy();
    u32 reach = func_0801FDAC(adq);

    i32 sx = (i16)(self->x_q16 >> 16);
    i32 dx = loc->x - sx;
    i32 sy = (i16)(self->y_q16 >> 16);
    i32 dy = loc->y - sy;

    if (dx * dx + dy * dy > (i32)(reach * reach))
        return;

    func_0801FE58(self, 0xA9);

    if (self->dog->unk_20 == 5)
        func_08021054(self);

    UnkBarnAnimal2C_x2 param;
    *(u32 *)&param.a = (u16)(adq * 15 * 64 / 0xFB + 0x1E0);
    self->dog->method_0809BB70(&param);

    if (!self->unk_40)
        func_08020F78(self, func_08020FF8(self), self->facing);

    self->dog->SetHasPlayedToday();
}

// ==== 冻结尾巴（0x08021390 那个函数，0x20 字节）====
// 同上：整块替换时不带上它，这 0x20 字节会被删掉，后续函数整体错位。
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x10, 0xB5, 0x0A, 0x23\n"
    ".byte 0xCA, 0x5E, 0x0E, 0x24, 0x0B, 0x5F, 0xD1, 0x1F, 0x01, 0x80, 0x19, 0x1F, 0x41, 0x80, 0x07, 0x32\n"
    ".byte 0x82, 0x80, 0x05, 0x33, 0xC3, 0x80, 0x10, 0xBC, 0x04, 0xBC, 0x10, 0x47\n"
    ".syntax divided\n");


// ---------------------------------------------------------------------------
// 0x08021444（object 0x13E4，216 字节）：NPC 对话触发
//
// C++ 版已经写完并且只差**一处指令形状**（见 analysis 文档）：
//   参数里的 map 字段 (arg->unk_00 & 0x3FF)，参考用 lsls #0x16 / lsrs #0x16 取，
//   我们生成的是先 ldr 一个字面量 0x3FF 再 ands。x/y 的 (unk_02 & 0x3FF) 参考
//   反而就是用 ands —— 说明源码里 map 那一处不是简单的 & 0x3FF（可能是位域）。
//   其余部分（距离平方比较、亲密度公式 (aff*15*64)/0xFB+0x1E0、两次 unk_20==5
//   判断、unk_40==0 时刷动画）都已对齐分析。

// ---------------------------------------------------------------------------
// 0x0802151C..0x0802161C（object 0x14BC..0x15BC，256 + 12 字节）
//
// func_080212B0 是 func_080211D8 的"玩耍"版本，结构几乎相同：
//   GetGrowthStage() == 1 才继续；map 相同；GetAdequacy() 代替 GetAffection()；
//   距离平方比较；func_0801FE58(self, 0xA9)；
//   dog->unk_20 == 5 时 func_08021054(self)；
//   (adq*15*64)/0xFB + 0x1E0 写进 UnkBarnAnimal2C_x2 再 dog->method_0809BB70(&p)；
//   unk_40 == 0 时 func_08020F78(self, func_08020FF8(self), facing)；
//   dog->SetHasPlayedToday()。
// 与 func_080211D8 卡在同一处：map 的 (unk_00 & 0x3FF) 参考用 lsls/lsrs 取，
// 我们生成 ands。两处一起解决就能一次性解锁 472 字节 C++。

// ---------------------------------------------------------------------------
// 0x0802161C（object 0x15BC，4 字节）
EC SECTION(".ce_08020EA0") u32 func_080213B0()
{
    return 0;
}
// ---------------------------------------------------------------------------
// 0x08021620（object 0x15C0，20 字节）：0 -> 6，1 -> 8，其余 -> 6
EC SECTION(".ce_08020EA0") u32 func_080213B4(u32 v)
{
    switch (v)
    {
    case 0:
        return 6;
    case 1:
        return 8;
    default:
        return 6;
    }
}
// ---------------------------------------------------------------------------
// 0x08021634..0x08021EE0（object 0x15D4..0x1E80，2220 字节）
//
// 这一段在 .s 里**全部没有符号**（原样是 .byte），包含若干小函数和一个带
// 虚表赋值的构造函数：
//   func_08021450（object 0x165C，128 字节）—— Entity_080E6428 的构造函数：
//       Actor tmp(*(Actor *)arg2);
//       func_0801FDCC(self, actor, &tmp, 0x782);
//       *(void **)((char *)self + 0x14) = vtable_unk_080E6428;
//       self->dog = arg2;
//       self->[0x3D] = 0;
//       e = actor->vfunc_40(0);
//       self->[0x3E] = e ? (e->vfunc_40() != 0) : 0;
//       func_08021DDC(self, func_08021E68(self), self->facing);
//   其余是无符号的辅助函数（含 0x70 0xB5 / 0x30 0xB5 开头的小例程）。
// 构造函数牵涉基类调用 + 虚表写入，按本文件惯例先冻结。
// 0x08021450（0x80）—— Entity_080E6428 的构造函数（干净版）
//
// 语义：
//   Actor tmp(*(Actor *)arg2);                  // __5ActorRC5Actor，栈上临时
//   func_0801FDCC(self, game_object, &tmp, 0x782);
//   self->[0x14] = vtable_unk_080E6428;         // = 0x080E5868
//   self->[0x34] = arg2;                        // Dog*
//   self->[0x3D] = 0;
//   e = game_object->vfunc_40(0);
//   self->[0x3E] = e ? (e->vfunc_40() != 0) : 0;  // 布尔化结果必须直接存 u8 字段
//   func_08021DDC(self, func_08021E68(self), self->[0x20]);
//
// 关键写法：虚调用结果的布尔化**直接存进 u8 字段**。写成
//     u32 v = other && ...; self->unk_3E = v;
// 会让 gcc 生成 `negs r1,r0; orrs r1,r0; lsrs r1,#31`（3 条）而不是 ROM 的
// `negs r0,r0; lsrs r0,#31`（2 条），且 false 分支初值落到 r1 而非 r0。
//
// ★ 为什么必须带上下面这段「冻结前缀」：
//   源码里 func_08021450 所在的 asm 块（原 .globl 那个块）在函数**前面**还粘着
//   0x88 字节的无符号冻结函数（ROM 0x080213C8..0x08021450）。merge 是「整块替换」，
//   只写函数本体会把这段一起删掉 → 后面所有函数整体前移 0x88。
//   首个可见差异是 0x080213CA：前缀前 2 字节 `70 B5` 与本函数 `push {r4,r5,r6,lr}`
//   恰好相同，第 3 字节起才暴露（want 46 46 / got 82 B0）。
//   `integ.py --verify` 只比 func_08021450 自己那段 [0x08021450, next symbol)，
//   看不到前缀被删（这是它的盲区），所以必须用整 ROM 重链接才能验证。


struct GameObject;

extern void * vtable_unk_080E6428[];
EC void func_0801FDCC(void * self, GameObject * game_object,
                      ActorLocation const & location, u32 anim_id);
EC SECTION(".ce_08020EA0") u32 func_08021E68(AActorEntity * self);
EC SECTION(".ce_08020EA0") void func_08021DDC(AActorEntity * self, u32 anim, u32 facing);

struct UnkEntity_080E6428
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
    STRUCT_PAD(0x18, 0x20);
    /* +20 */ u8 facing;
    STRUCT_PAD(0x21, 0x34);
    /* +34 */ void * dog;
    STRUCT_PAD(0x38, 0x3D);
    /* +3D */ u8 unk_3D;
    /* +3E */ u8 unk_3E;
};

// ==== 冻结前缀（ROM 0x080213C8..0x08021450，0x88 字节，无 ELF 符号）====
// 原样照抄源码块里的 .byte 序列；删掉会让后续函数整体错位。
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x70, 0xB5, 0x46, 0x46, 0x40, 0xB4, 0x84, 0xB0, 0x05, 0x1C, 0x68, 0x6B\n"
    ".byte 0x7A, 0xF0, 0xCA, 0xF8, 0x06, 0x1C, 0x8C, 0x20, 0xDF, 0xF7, 0xFA, 0xF8, 0x80, 0x46, 0x30, 0x1C\n"
    ".byte 0xFF, 0xF7, 0xE4, 0xFF, 0x04, 0x1C, 0x30, 0x1C, 0xFF, 0xF7, 0xE2, 0xFF, 0x00, 0x94, 0x01, 0x90\n"
    ".byte 0x00, 0x26, 0x02, 0x96, 0x03, 0xA8, 0x06, 0x70, 0x40, 0x46, 0x29, 0x1C, 0x02, 0x22, 0x06, 0x23\n"
    ".byte 0x10, 0xF0, 0x24, 0xFF, 0x04, 0x1C, 0xA0, 0x46, 0x41, 0x35, 0x28, 0x78, 0x08, 0x28, 0x15, 0xD1\n"
    ".byte 0x20, 0x1C, 0x70, 0x30, 0x08, 0x21, 0x3D, 0xF0, 0xC3, 0xF8, 0x20, 0x1C, 0x84, 0x30, 0x01, 0x21\n"
    ".byte 0x01, 0x70, 0x02, 0x30, 0x06, 0x70, 0x01, 0x30, 0x01, 0x70, 0x22, 0x1C, 0x8A, 0x32, 0x02, 0x23\n"
    ".byte 0x11, 0x78, 0x04, 0x20, 0x40, 0x42, 0x08, 0x40, 0x18, 0x43, 0x10, 0x70, 0x40, 0x46, 0x04, 0xB0\n"
    ".byte 0x08, 0xBC, 0x98, 0x46, 0x70, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00\n"
    ".syntax divided\n");

EC SECTION(".ce_08020EA0") UnkEntity_080E6428 * func_08021450(UnkEntity_080E6428 * self,
                                      GameObject * game_object, Actor * actor)
{
    Actor location(*(Actor const *)actor);

    func_0801FDCC(self, game_object, *(ActorLocation const *)&location, 0x782);

    self->vtable = vtable_unk_080E6428;
    self->dog = actor;
    self->unk_3D = 0;

    void * other =
        ((void * (*)(GameObject *, u32))(*(void ***)game_object)[0x40 / 4])(game_object, 0);

    self->unk_3E = other && ((u8 (*)(void *))(*(void ***)((char *)other + 0x14))[0x40 / 4])(other);

    func_08021DDC((AActorEntity *)self, func_08021E68((AActorEntity *)self), self->facing);

    return self;
}
// object 0x16DC（CN 0x08021570，US 0x0802173C，108 字节）：实体析构（删除版，带坐标回写）
EC SECTION(".ce_08020EA0") void sub_080214D0(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E5868;

    if (*(u8 *)((char *)self + 0x3D) != 0)
    {
        *(u32 *)((char *)self + 8) = (i32)(*(i16 *)((char *)self + 0x38)) << 16;
        *(u32 *)((char *)self + 0xC) = (i32)(*(i16 *)((char *)self + 0x3A)) << 16;
    }

    AActorEntity * e = (AActorEntity *)self;
    ((Actor *)*(void **)((char *)self + 0x34))->SetLocation(e->GetLocation());

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x09, 0x04, 0x09, 0x0C, 0x0C, 0x4A\n"
    ".byte 0x00, 0x98, 0x10, 0x40, 0x08, 0x43, 0x0B, 0x49, 0x08, 0x40, 0x00, 0x90\n"
    ".byte 0x60, 0x6B, 0x69, 0x46, 0x7A, 0xF0, 0x80, 0xF8, 0x20, 0x1C, 0x00, 0xF0\n"
    ".byte 0x83, 0xFC, 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C\n"
    ".byte 0x00, 0xF0, 0x36, 0xFC, 0x01, 0xB0, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47\n"
    ".byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF, 0xF0, 0xB5, 0x57, 0x46\n"
    ".byte 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0xB6, 0xB0, 0x06, 0x1C, 0x30, 0x68\n"
    ".byte 0x82, 0x46, 0x30, 0x1C, 0x3E, 0x30, 0x00, 0x78, 0x00, 0x28, 0x00, 0xD0\n"
    ".byte 0x2F, 0xE3, 0x71, 0x6B, 0x2F, 0x91, 0x08, 0x1C, 0x7A, 0xF0, 0x50, 0xF8\n"
    ".byte 0x05, 0x1C, 0xB2, 0x88, 0x30, 0x92, 0x53, 0x46, 0x19, 0x68, 0x02, 0xA8\n"
    ".byte 0x4B, 0x6B, 0x51, 0x46, 0xB1, 0xF0, 0x8A, 0xFD, 0x71, 0x69, 0x1F, 0xAC\n"
    ".byte 0x20, 0x1C, 0xCA, 0x68, 0x31, 0x1C, 0xB1, 0xF0, 0x81, 0xFD, 0x00, 0x21\n"
    ".byte 0x00, 0x20, 0xA0, 0x46, 0x30, 0x9C, 0x08, 0x2C, 0x00, 0xDC, 0x01, 0x20\n"
    ".byte 0x00, 0x28, 0x02, 0xD0, 0x01, 0x2D, 0x00, 0xD1, 0x01, 0x21, 0x0A, 0x1C\n"
    ".byte 0x00, 0x2A, 0x09, 0xD0, 0x47, 0x46, 0x04, 0x21, 0x78, 0x5E, 0x1F, 0xA9\n"
    ".byte 0x00, 0x23, 0xC9, 0x5E, 0x40, 0x1A, 0x10, 0x30, 0x31, 0x90, 0x01, 0xE0\n"
    ".byte 0x00, 0x24, 0x31, 0x94, 0x00, 0x2A, 0x08, 0xD0, 0x47, 0x46, 0x06, 0x21\n"
    ".byte 0x78, 0x5E, 0x02, 0x22, 0xB9, 0x5E, 0x40, 0x1A, 0x10, 0x30, 0x32, 0x90\n"
    ".byte 0x01, 0xE0, 0x00, 0x23, 0x32, 0x93, 0x05, 0xAC, 0x21, 0x27, 0x05, 0x97\n"
    ".byte 0x21, 0x20, 0x40, 0x42, 0x60, 0x60, 0xA0, 0x60, 0xE7, 0x60, 0x0A, 0xA9\n"
    ".byte 0x02, 0xA8, 0x8C, 0xC8, 0x8C, 0xC1, 0x1F, 0x98, 0x20, 0x99, 0x0D, 0x90\n"
    ".byte 0x0E, 0x91, 0x20, 0x20, 0xA0, 0x62, 0x31, 0x99, 0x10, 0x91, 0x32, 0x9A\n"
    ".byte 0x11, 0x92, 0x53, 0x46, 0x18, 0x68, 0x02, 0x6C, 0x50, 0x46, 0x00, 0x21\n"
    ".byte 0xB1, 0xF0, 0x3C, 0xFD, 0x81, 0x46, 0x57, 0x46, 0x38, 0x68, 0x02, 0x6C\n"
    ".byte 0x50, 0x46, 0x4A, 0x21, 0xB1, 0xF0, 0x34, 0xFD, 0x07, 0x1C, 0x30, 0x1C\n"
    ".byte 0x3D, 0x30, 0x01, 0x78, 0x35, 0x90, 0x00, 0x29, 0x6E, 0xD0, 0x00, 0x21\n"
    ".byte 0xB0, 0x8C, 0x00, 0x28, 0x00, 0xD1, 0x01, 0x21, 0x00, 0x29, 0x67, 0xD0\n"
    ".byte 0x00, 0x20, 0x35, 0x99, 0x08, 0x70, 0x38, 0x22, 0xB0, 0x5E, 0x00, 0x04\n"
    ".byte 0xB0, 0x60, 0x3A, 0x23, 0xF0, 0x5E, 0x00, 0x04, 0xF0, 0x60, 0x71, 0x69\n"
    ".byte 0x21, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x31, 0x1C, 0xB1, 0xF0, 0x14, 0xFD\n"
    ".byte 0x20, 0x68, 0x61, 0x68, 0x1F, 0x90, 0x20, 0x91, 0x44, 0x46, 0x04, 0x20\n"
    ".byte 0x25, 0x5E, 0x00, 0x21, 0x60, 0x5E, 0x2D, 0x1A, 0x10, 0x35, 0xAA, 0x46\n"
    ".byte 0x06, 0x22, 0xA4, 0x5E, 0x43, 0x46, 0x02, 0x25, 0x58, 0x5F, 0x24, 0x1A\n"
    ".byte 0x10, 0x34, 0xA0, 0x46, 0x12, 0xA9, 0x21, 0x20, 0x12, 0x90, 0x21, 0x22\n"
    ".byte 0x52, 0x42, 0x4A, 0x60, 0x8A, 0x60, 0xC8, 0x60, 0x17, 0xAA, 0x02, 0xA8\n"
    ".byte 0x38, 0xC8, 0x38, 0xC2, 0x1F, 0x9A, 0x20, 0x9B, 0x1A, 0x92, 0x1B, 0x93\n"
    ".byte 0x20, 0x20, 0x88, 0x62, 0x52, 0x46, 0x1D, 0x92, 0x43, 0x46, 0x1E, 0x93\n"
    ".byte 0x05, 0xA8, 0x34, 0x22, 0xB1, 0xF0, 0x26, 0xFD, 0x4C, 0x46, 0x00, 0x2C\n"
    ".byte 0x0F, 0xD0, 0xA0, 0x88, 0x30, 0x9D, 0xA8, 0x42, 0x0B, 0xD1, 0x61, 0x69\n"
    ".byte 0x23, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x49, 0x46, 0xB1, 0xF0, 0xD8, 0xFC\n"
    ".byte 0x05, 0xA8, 0x21, 0x1C, 0x01, 0x22, 0x89, 0xF0, 0xD1, 0xFE, 0x00, 0x2F\n"
    ".byte 0x00, 0xD1, 0xE2, 0xE1, 0xB8, 0x88, 0x30, 0x99, 0x88, 0x42, 0x00, 0xD0\n"
    ".byte 0xDD, 0xE1, 0x79, 0x69, 0x25, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x39, 0x1C\n"
    ".byte 0xB1, 0xF0, 0xC4, 0xFC, 0x05, 0xA8, 0x21, 0x1C, 0x00, 0x22, 0x89, 0xF0\n"
    ".byte 0xBD, 0xFE, 0xD0, 0xE1, 0x4A, 0x46, 0x00, 0x2A, 0x0F, 0xD0, 0x90, 0x88\n"
    ".byte 0x30, 0x9B, 0x98, 0x42, 0x0B, 0xD1, 0x51, 0x69, 0x27, 0xAC, 0x20, 0x1C\n"
    ".byte 0xCA, 0x68, 0x49, 0x46, 0xB1, 0xF0, 0xB0, 0xFC, 0x05, 0xA8, 0x21, 0x1C\n"
    ".byte 0x01, 0x22, 0x89, 0xF0, 0xA9, 0xFE, 0x00, 0x2F, 0x0F, 0xD0, 0xB8, 0x88\n"
    ".byte 0x30, 0x9C, 0xA0, 0x42, 0x0B, 0xD1, 0x79, 0x69, 0x29, 0xAC, 0x20, 0x1C\n"
    ".byte 0xCA, 0x68, 0x39, 0x1C, 0xB1, 0xF0, 0x9E, 0xFC, 0x05, 0xA8, 0x21, 0x1C\n"
    ".byte 0x00, 0x22, 0x89, 0xF0, 0x97, 0xFE, 0x35, 0x9F, 0x38, 0x78, 0x00, 0x28\n"
    ".byte 0x00, 0xD0, 0x90, 0xE0, 0x01, 0x2D, 0x00, 0xD0, 0x8D, 0xE0, 0x0A, 0x21\n"
    ".byte 0x70, 0x5E, 0x33, 0x90, 0x0E, 0x23, 0xF2, 0x5E, 0x34, 0x92, 0xB4, 0x69\n"
    ".byte 0xA0, 0x46, 0xF7, 0x69, 0x04, 0x1C, 0x15, 0x1C, 0x00, 0x2F, 0x18, 0xDD\n"
    ".byte 0x05, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x04, 0xDD, 0x05, 0xA8, 0x89, 0xF0\n"
    ".byte 0x61, 0xFD, 0x05, 0x98, 0x00, 0xE0, 0x08, 0x1C, 0x00, 0x28, 0x0C, 0xD1\n"
    ".byte 0x05, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x02, 0xDD, 0x05, 0xA8, 0x89, 0xF0\n"
    ".byte 0x55, 0xFD, 0x09, 0xA9, 0x08, 0x78, 0x00, 0x28, 0x01, 0xD0, 0x32, 0x9A\n"
    ".byte 0xAD, 0x18, 0x00, 0x2F, 0x19, 0xDA, 0x06, 0x99, 0x0F, 0x98, 0xC1, 0x42\n"
    ".byte 0x04, 0xDA, 0x05, 0xA8, 0x89, 0xF0, 0x80, 0xFD, 0x06, 0x98, 0x00, 0xE0\n"
    ".byte 0x08, 0x1C, 0x00, 0x28, 0x0D, 0xD1, 0x0F, 0x99, 0x06, 0x98, 0xC8, 0x42\n"
    ".byte 0x02, 0xDA, 0x05, 0xA8, 0x89, 0xF0, 0x74, 0xFD, 0x25, 0x23, 0x6B, 0x44\n"
    ".byte 0x18, 0x78, 0x00, 0x28, 0x01, 0xD0, 0x32, 0x9F, 0xED, 0x1B, 0x40, 0x46\n"
    ".byte 0x00, 0x28, 0x19, 0xDA, 0x07, 0x99, 0x0F, 0x98, 0xC1, 0x42, 0x04, 0xDA\n"
    ".byte 0x05, 0xA8, 0x89, 0xF0, 0x9F, 0xFD, 0x07, 0x98, 0x00, 0xE0, 0x08, 0x1C\n"
    ".byte 0x00, 0x28, 0x0D, 0xD1, 0x0F, 0x99, 0x07, 0x98, 0xC8, 0x42, 0x02, 0xDA\n"
    ".byte 0x05, 0xA8, 0x89, 0xF0, 0x93, 0xFD, 0x26, 0x21, 0x69, 0x44, 0x08, 0x78\n"
    ".byte 0x00, 0x28, 0x01, 0xD0, 0x31, 0x9A, 0xA4, 0x1A, 0x43, 0x46, 0x00, 0x2B\n"
    ".byte 0x19, 0xDD, 0x08, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x04, 0xDD, 0x05, 0xA8\n"
    ".byte 0x89, 0xF0, 0xC0, 0xFD, 0x08, 0x98, 0x00, 0xE0, 0x08, 0x1C, 0x00, 0x28\n"
    ".byte 0x0D, 0xD1, 0x08, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x02, 0xDD, 0x05, 0xA8\n"
    ".byte 0x89, 0xF0, 0xB4, 0xFD, 0x27, 0x27, 0x6F, 0x44, 0x38, 0x78, 0x00, 0x28\n"
    ".byte 0x01, 0xD0, 0x31, 0x98, 0x24, 0x18, 0x33, 0x99, 0x8C, 0x42, 0x02, 0xD1\n"
    ".byte 0x34, 0x9A, 0x95, 0x42, 0x0B, 0xD0, 0x34, 0x87, 0x75, 0x87, 0x01, 0x20\n"
    ".byte 0x35, 0x9B, 0x18, 0x70, 0x30, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x30, 0x1C\n"
    ".byte 0x06, 0x21, 0x00, 0xF0, 0x8B, 0xFA, 0x2F, 0x9C, 0x20, 0x6A, 0x01, 0x28\n"
    ".byte 0x00, 0xD1, 0xA5, 0xE0, 0x01, 0x28, 0x02, 0xDC, 0x00, 0x28, 0x04, 0xD0\n"
    ".byte 0x88, 0xE1, 0x02, 0x28, 0x00, 0xD1, 0x17, 0xE1, 0x84, 0xE1, 0x2F, 0x9D\n"
    ".byte 0x24, 0x35, 0xA9, 0x46, 0x2F, 0x9F, 0xBC, 0x8C, 0x00, 0x2C, 0x44, 0xD0\n"
    ".byte 0xB5, 0x69, 0xF7, 0x69, 0x00, 0x20, 0x80, 0x46, 0x00, 0x2D, 0x0B, 0xDA\n"
    ".byte 0x07, 0x99, 0x0F, 0x98, 0xC1, 0x42, 0x03, 0xDA, 0x05, 0xA8, 0x89, 0xF0\n"
    ".byte 0x3B, 0xFD, 0x07, 0x99, 0x10, 0x20, 0x40, 0x42, 0x81, 0x42, 0x29, 0xDC\n"
    ".byte 0x00, 0x2D, 0x0B, 0xDD, 0x08, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x04, 0xDD\n"
    ".byte 0x05, 0xA8, 0x89, 0xF0, 0x6B, 0xFD, 0x08, 0x98, 0x00, 0xE0, 0x08, 0x1C\n"
    ".byte 0x0F, 0x28, 0x1B, 0xDD, 0x00, 0x2F, 0x0B, 0xDA, 0x06, 0x99, 0x0F, 0x98\n"
    ".byte 0xC1, 0x42, 0x03, 0xDA, 0x05, 0xA8, 0x89, 0xF0, 0xE3, 0xFC, 0x06, 0x99\n"
    ".byte 0x10, 0x20, 0x40, 0x42, 0x81, 0x42, 0x0D, 0xDC, 0x00, 0x2F, 0x0D, 0xDD\n"
    ".byte 0x05, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x04, 0xDD, 0x05, 0xA8, 0x89, 0xF0\n"
    ".byte 0x9B, 0xFC, 0x05, 0x98, 0x00, 0xE0, 0x08, 0x1C, 0x0F, 0x28, 0x01, 0xDC\n"
    ".byte 0x01, 0x21, 0x88, 0x46, 0x42, 0x46, 0x00, 0x2A, 0x01, 0xD0, 0x00, 0x24\n"
    ".byte 0x4D, 0xE0, 0x01, 0x3C, 0x4B, 0xE0, 0x35, 0x9B, 0x18, 0x78, 0x00, 0x28\n"
    ".byte 0x47, 0xD1, 0x30, 0x1C, 0xFE, 0xF7, 0x9E, 0xFA, 0x00, 0x06, 0x00, 0x28\n"
    ".byte 0x41, 0xD0, 0x54, 0x46, 0x20, 0x68, 0xA2, 0x25, 0x6D, 0x00, 0x40, 0x19\n"
    ".byte 0x01, 0x68, 0x50, 0x46, 0xB1, 0xF0, 0x94, 0xFB, 0x80, 0x7A, 0xC0, 0x06\n"
    ".byte 0xC0, 0x0E, 0x00, 0x25, 0x06, 0x38, 0x0E, 0x28, 0x00, 0xD9, 0x01, 0x25\n"
    ".byte 0x2F, 0x98, 0x79, 0xF0, 0x49, 0xFE, 0xEC, 0x00, 0x64, 0x1B, 0xE4, 0x00\n"
    ".byte 0xC1, 0x00, 0x09, 0x1A, 0x89, 0x00, 0x15, 0x48, 0x09, 0x18, 0x64, 0x18\n"
    ".byte 0x20, 0x1C, 0x07, 0x21, 0x89, 0xF0, 0x4A, 0xFC, 0x07, 0x1C, 0xB8, 0x00\n"
    ".byte 0x24, 0x18, 0x3C, 0x25, 0xA0, 0x78, 0x68, 0x43, 0x89, 0xF0, 0xF0, 0xFB\n"
    ".byte 0x61, 0x78, 0x69, 0x43, 0x0C, 0x18, 0x30, 0x1C, 0x20, 0x30, 0x05, 0x78\n"
    ".byte 0x04, 0x20, 0x89, 0xF0, 0xE7, 0xFB, 0x01, 0x1C, 0x00, 0x29, 0x05, 0xD0\n"
    ".byte 0x03, 0x29, 0x03, 0xD0, 0x28, 0x1C, 0x89, 0xF0, 0xED, 0xFB, 0x05, 0x1C\n"
    ".byte 0x48, 0x46, 0x87, 0x70, 0x30, 0x1C, 0x39, 0x1C, 0x2A, 0x1C, 0x00, 0xF0\n"
    ".byte 0xE5, 0xF9, 0x49, 0x46, 0x0C, 0x80, 0xE9, 0xE0, 0x9C, 0x01, 0x0F, 0x08\n"
    ".byte 0x2F, 0x9C, 0x24, 0x34, 0x2F, 0x9A, 0x95, 0x8C, 0x00, 0x2D, 0x00, 0xD0\n"
    ".byte 0x01, 0x3D, 0x62, 0x88, 0x00, 0x2A, 0x00, 0xD0, 0x01, 0x3A, 0x00, 0x2D\n"
    ".byte 0x51, 0xD0, 0x4B, 0x46, 0x00, 0x2B, 0x4E, 0xD0, 0x98, 0x88, 0x30, 0x9F\n"
    ".byte 0xB8, 0x42, 0x4A, 0xD1, 0x0A, 0x20, 0x33, 0x5E, 0x0E, 0x27, 0xF1, 0x5F\n"
    ".byte 0x48, 0x46, 0x0A, 0x27, 0xC0, 0x5F, 0x80, 0x46, 0x48, 0x46, 0x0E, 0x27\n"
    ".byte 0xC0, 0x5F, 0x81, 0x46, 0x47, 0x46, 0xF8, 0x1A, 0x00, 0x28, 0x00, 0xDA\n"
    ".byte 0x40, 0x42, 0x0F, 0x28, 0x06, 0xDC, 0x4F, 0x46, 0x78, 0x1A, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x30, 0xDD, 0x35, 0x9F, 0x38, 0x78\n"
    ".byte 0x00, 0x28, 0x29, 0xD1, 0x00, 0x2A, 0x0F, 0xD0, 0x04, 0x27, 0xE0, 0x5F\n"
    ".byte 0xC0, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x1F, 0xDC\n"
    ".byte 0x06, 0x27, 0xE0, 0x5F, 0x40, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42\n"
    ".byte 0x0F, 0x28, 0x17, 0xDC, 0x30, 0x1C, 0x20, 0x30, 0x00, 0x78, 0x05, 0xAA\n"
    ".byte 0x00, 0x92, 0x01, 0x90, 0x18, 0x1C, 0x42, 0x46, 0x4B, 0x46, 0x89, 0xF0\n"
    ".byte 0xDF, 0xFD, 0x02, 0x1C, 0x30, 0x1C, 0x02, 0x21, 0x00, 0xF0, 0x8C, 0xF9\n"
    ".byte 0x1E, 0x20, 0x89, 0xF0, 0x7B, 0xFB, 0x42, 0x1C, 0x43, 0x46, 0xA3, 0x80\n"
    ".byte 0x4F, 0x46, 0xE7, 0x80, 0x25, 0x80, 0x62, 0x80, 0x88, 0xE0, 0x0B, 0x4A\n"
    ".byte 0x2B, 0xA9, 0x08, 0x68, 0x10, 0x40, 0xB4, 0x22, 0x10, 0x43, 0x09, 0x4A\n"
    ".byte 0x10, 0x40, 0x08, 0x60, 0x2F, 0x98, 0x79, 0xF0, 0xB5, 0xFD, 0x30, 0x1C\n"
    ".byte 0x00, 0xF0, 0xB8, 0xF9, 0x01, 0x1C, 0x30, 0x1C, 0x20, 0x30, 0x02, 0x78\n"
    ".byte 0x30, 0x1C, 0x00, 0xF0, 0x6B, 0xF9, 0x71, 0xE0, 0x00, 0x00, 0xFF, 0xFF\n"
    ".byte 0xFF, 0xFF, 0x00, 0xFF, 0x2F, 0x98, 0x24, 0x30, 0x81, 0x46, 0x33, 0x1C\n"
    ".byte 0x20, 0x33, 0x1C, 0x78, 0x0A, 0x22, 0xB1, 0x5E, 0x8C, 0x46, 0x0E, 0x27\n"
    ".byte 0xF5, 0x5F, 0x2C, 0xAA, 0x78, 0x20, 0xD0, 0x21, 0x10, 0x80, 0x51, 0x80\n"
    ".byte 0x2D, 0xA8, 0xBC, 0x21, 0x89, 0x00, 0x88, 0x46, 0x84, 0x21, 0x47, 0x46\n"
    ".byte 0x07, 0x80, 0x41, 0x80, 0x9A, 0x46, 0x01, 0x1C, 0x30, 0x98, 0x09, 0x28\n"
    ".byte 0x12, 0xD1, 0x00, 0x2C, 0x10, 0xD1, 0x02, 0x23, 0xD1, 0x5E, 0x28, 0x1C\n"
    ".byte 0x08, 0x38, 0x08, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x07, 0x28\n"
    ".byte 0x28, 0xDC, 0x30, 0x1C, 0x02, 0x21, 0x42, 0x46, 0x94, 0x23, 0xFE, 0xF7\n"
    ".byte 0x4F, 0xF8, 0x21, 0xE0, 0x30, 0x9F, 0x02, 0x2F, 0x1E, 0xD1, 0x01, 0x2C\n"
    ".byte 0x1C, 0xD1, 0x00, 0x23, 0xC8, 0x5E, 0x64, 0x46, 0x00, 0x1B, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x13, 0xDC, 0x02, 0x27, 0xC9, 0x5F\n"
    ".byte 0x28, 0x1C, 0x08, 0x30, 0x08, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42\n"
    ".byte 0x07, 0x28, 0x09, 0xDC, 0x00, 0x20, 0x12, 0x5E, 0x2C, 0xA8, 0x02, 0x21\n"
    ".byte 0x43, 0x5E, 0x20, 0x3B, 0x30, 0x1C, 0x09, 0x21, 0xFE, 0xF7, 0x2C, 0xF8\n"
    ".byte 0x4A, 0x46, 0x10, 0x88, 0x00, 0x28, 0x02, 0xD0, 0x01, 0x38, 0x10, 0x80\n"
    ".byte 0x14, 0xE0, 0x13, 0x4A, 0x2E, 0xA9, 0x08, 0x68, 0x10, 0x40, 0xB4, 0x22\n"
    ".byte 0x10, 0x43, 0x11, 0x4A, 0x10, 0x40, 0x08, 0x60, 0x2F, 0x98, 0x79, 0xF0\n"
    ".byte 0x41, 0xFD, 0x30, 0x1C, 0x00, 0xF0, 0x44, 0xF9, 0x01, 0x1C, 0x53, 0x46\n"
    ".byte 0x1A, 0x78, 0x30, 0x1C, 0x00, 0xF0, 0xF8, 0xF8, 0x35, 0x9C, 0x20, 0x78\n"
    ".byte 0x05, 0xA9, 0x00, 0x28, 0x00, 0xD0, 0x00, 0x21, 0x30, 0x1C, 0xFE, 0xF7\n"
    ".byte 0x83, 0xF9, 0x31, 0x1C, 0x30, 0x31, 0x00, 0x20, 0x08, 0x70, 0xB0, 0x8C\n"
    ".byte 0x00, 0x28, 0x05, 0xD0, 0x01, 0x38, 0x04, 0xE0, 0x00, 0x00, 0xFF, 0xFF\n"
    ".byte 0xFF, 0xFF, 0x00, 0xFF, 0xF0, 0x8C, 0xB0, 0x84, 0x33, 0x69, 0x00, 0x2B\n"
    ".byte 0x04, 0xD0, 0x58, 0x68, 0xC1, 0x68, 0x18, 0x1C, 0xB1, 0xF0, 0x4E, 0xFA\n"
    ".byte 0x36, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC\n"
    ".byte 0x01, 0xBC, 0x00, 0x47\n"
    ".syntax divided\n");
// object 0x1E48（CN 0x08021C3C，US 0x08021F08，56 字节）：被抚摸后的反应
EC void func_080321C0(AActorEntity * self, u32 arg);

EC SECTION(".ce_08020EA0") void sub_08021C3C(Entity_080E64C8 * self, u32 arg)
{
    if (*(u8 *)((char *)self + 0x3E) != 0)
    {
        void * e = ((void * (*)(GameObject *, u32))(*(void ***)self->game_object)[0x40 / 4])(self->game_object, 0);

        if (((bool (*)(void *)) * (void **)((char *)*(void ***)((char *)e + 0x14) + 0xA0))(e))
            return;
    }

    func_080321C0(self, arg);
}
struct UnkBits_08021C74
{
    /* bit  0 */ u32 a : 16;
    /* bit 16 */ u32 b : 8;
    /* bit 24 */ u32 c : 8;
};

EC void func_08021DDC(AActorEntity * self, u32 anim, u32 facing);
EC u32 func_08021E68(AActorEntity * self);

EC SECTION(".ce_08020EA0") void func_08021C74(Entity_080E64C8 * self)
{
    u32 stage = ((Horse *)self->dog)->GetGrowthStage();

    if (stage == 1)
    {
        UnkBits_08021C74 p;
        p.a = 0x78;
        p.b = 0;

        ((Horse *)self->dog)->method_0809BC24((UnkBarnAnimal2C const *)&p);

        func_08021DDC(self, func_08021E68(self), self->facing);

        *(u8 *)((char *)self + 0x3E) = stage;

        ((Horse *)self->dog)->SetHasPlayedToday();
    }
}
// Layout-identical to UnkBits4 (u32 a : 16; u32 b : 8; u32 c : 8;), which is
// defined further down in src/code_entities.cc; a distinct name is used so this
// function can be placed anywhere in that file.
struct UnkBits_08021CD0
{
    /* bit  0 */ u32 a : 16;
    /* bit 16 */ u32 b : 8;
    /* bit 24 */ u32 c : 8;
};

// Match the existing declarations in src/code_entities.cc.
EC void func_08021DDC(AActorEntity * self, u32 anim, u32 facing);
EC u32 func_08021E68(AActorEntity * self);

EC SECTION(".ce_08020EA0") void func_08021CD0(Entity_080E64C8 * self)
{
    *(u8 *)((char *)self + 0x3E) = 0;

    UnkBits_08021CD0 p;
    p.a = 0x78;
    p.b = 0;

    ((Horse *)self->dog)->method_0809BC24((UnkBarnAnimal2C const *)&p);

    func_08021DDC(self, func_08021E68(self), self->facing);
}
// 0x08021F88（object 0x1F28，36 字节）：gUnk_080F09AC[成长阶段 * 7 + idx]
extern u16 const gUnk_080F09AC[];

EC SECTION(".ce_08020EA0") u32 func_08021D1C(Entity_080E64C8 * self, u32 idx)
{
    return gUnk_080F09AC[((Horse *)self->dog)->GetGrowthStage() * 7 + idx];
}

// 0x08021D40 — 干净版（逐字节 MATCH；钉桩版见 ../f_08021D40.cc）
//
// 外层 switch：ROM 用 7 项跳转表（case 0..6），所以源码必须显式列出
// 0/3/4/5（都返回 0）——只写 1/2/6 时 agbcc 会退化成比较树。
// `default:` 写在 switch 体最前面才会生成「默认块在表后、case 体外置」的布局。
//
// 内层 facing switch：`default: break;` 也必须写在最前面，否则 agbcc 会把
// case 0/1 的块内联成 fall-through，树尾少一条 `b`，块序与 ROM 不符。
// `Box *pb = &box;` 这个显式指针是必需的：它让 &box 在 switch 前就进 r1，
// 于是 v 落到 r2、y 分支再拷一份进 r3 —— 与 ROM 的寄存器分配逐条一致。
// `Box box; box = self->GetBox();`（先声明再赋值）才会产生 ROM 里
// sp→sp+8 的 8 字节整体拷贝。

struct Entity_080E64C8;

EC SECTION(".ce_08020EA0") u32 func_08021D40(Entity_080E64C8 * self, u32 idx)
{
    switch (idx)
    {
    default:
    case 0:
    case 3:
    case 4:
    case 5:
        return 0;
    case 1:
        return 0x8000;
    case 2:
        return 0x10000;
    case 6:
    {
        Box box;
        box = self->GetBox();
        Box * pb = &box;

        i32 v = 16;

        switch (self->facing)
        {
        default:
            break;
        case 0:
        case 1:
            v = (pb->y2 - pb->y1) + 16;
            break;
        case 2:
        case 3:
            v = (pb->x2 - pb->x1) + 16;
            break;
        }

        return (v << 16) / 12;
    }
    }

    return 0;
}
struct Entity_080E64C8;

EC void func_08032118(Entity_080E64C8 * a, u32 v, u32 flag);
EC void func_0803215C(Entity_080E64C8 * a);
EC u32 func_08021D1C(Entity_080E64C8 * self, u32 idx);
EC u32 func_08021D40(Entity_080E64C8 * self, u32 anim);
EC void func_0801FE14(AActorEntity * a, u32 v);

EC void func_08021DDC(AActorEntity * self, u32 anim, u32 facing)
{
    if (anim != 6 && *(u8 *)((char *)self + 0x3D) != 0)
        anim = 6;

    u32 id = func_08021D1C((Entity_080E64C8 *)self, anim);

    if (self->anim_id != id)
        self->SetAnim(id);

    if (self->facing != facing)
        self->SetAnimFacing(facing);

    func_0801FE14(self, func_08021D40((Entity_080E64C8 *)self, anim));

    if (anim != *(u8 *)((char *)self + 0x3C) && *(u8 *)((char *)self + 0x3E) == 0)
    {
        i32 v = -1;

        if (anim == 4)
            v = 8;

        if (v >= 0)
            func_08032118((Entity_080E64C8 *)self, v, 1);
        else
            func_0803215C((Entity_080E64C8 *)self);
    }

    *(u8 *)((char *)self + 0x3C) = anim;
}
struct Unk_08021E68_Sub
{
    u8 pad_00[0x20];
    i32 unk_20;
    u8 pad_22[0x26 - 0x20 - sizeof(i32)];
    u8 unk_26;
};

struct Unk_08021E68_Top
{
    u8 pad_00[0x34];
    Unk_08021E68_Sub * unk_34;
};

EC u32 func_08021E68(AActorEntity * self)
{
    /* 既有前置声明是 AActorEntity *；按 +34 的原始偏移取指针，字节不变。 */
    Unk_08021E68_Sub * p = ((Unk_08021E68_Top *)self)->unk_34;

    switch (p->unk_20)
    {
    default:
        return 0;

    case 0:
        return p->unk_26;

    case 1:
        return 2;

    case 2:
        return 1;
    }
}
// object 0x20A0（CN 0x08022094，US 0x08022100，84 字节）
EC void func_08021DDC(AActorEntity * self, u32 anim, u32 facing);
EC u32 func_08021E68(AActorEntity * self);

struct UnkBits4
{
    u32 a : 16;
    u32 b : 8;
    u32 c : 8;
};

EC SECTION(".ce_08020EA0") void sub_08021E94(Entity_080E64C8 * self)
{
    Horse * horse = (Horse *)self->dog;

    if (horse->unk_20 != 2)
        return;

    UnkBits4 p;
    p.a = 0xB4;
    p.b = 0;

    horse->method_0809BC24((UnkBarnAnimal2C const *)&p);

    if (*(u8 *)((char *)self + 0x3D) == 0)
        func_08021DDC(self, func_08021E68(self), self->facing);
}

// object 0x20F4（US 0x08022154，16 字节）
EC SECTION(".ce_08020EA0") bool sub_08021EE8(Entity_080E64C8 * self)
{
    return !self->dog->HasBeenBrushedToday();
}
// object 0x2104（CN 0x08021EF8，US 0x08022164，56 字节）：刷毛奖励
EC SECTION(".ce_08020EA0") void sub_08021EF8(Entity_080E64C8 * self)
{
    if (!self->dog->HasBeenBrushedToday())
    {
        self->dog->AddAffection(1);
        self->dog->SetBrushed();
    }

    func_08032118(self, 1, 0);
    func_0801FE58(self, 0xA7);
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L0802213C:\n"
    ".syntax divided\n");
// object 0x213C（CN 0x08022130，US 0x0802219C，84 字节）
EC void func_08021DDC(AActorEntity * self, u32 anim, u32 facing);
EC u32 func_08021E68(AActorEntity * self);

EC SECTION(".ce_08020EA0") void sub_08021F30(Entity_080E64C8 * self, u32 facing, u32 limit)
{
    if (limit <= 59)
        return;

    if (self->facing != facing)
        self->SetAnimFacing(facing);

    UnkBits4 p;
    p.a = 0x3C;

    ((Horse *)self->dog)->method_0809BC40((UnkBarnAnimal2C const *)&p);

    if (*(u8 *)((char *)self + 0x3D) == 0)
        func_08021DDC(self, func_08021E68(self), self->facing);
}
// 0x08021F84 (0xB8) —— 逐字节 MATCH（干净版）
//
// 骨架与已 MATCH 的 func_080211D8 完全同形：
//   map 比较 → reach = func_0801FDAC(dog->GetAffection()) → dx/dy 的
//   Location 位域解码 → 距离平方比较 → 构造 UnkBarnAnimal2C_x2 参数并调用
//   Horse::method_0809BC30 → unk_3D == 0 时刷动画 → SetHasTalkedToday()。
//
// 要点：亲密度公式第二次是**重新调用** GetAffection（ROM 里没有 r8 保存，
// 与 func_080212B0 不同）；参数必须写成 *(u32 *)&param.a = (u16)(...)，才会
// 得到 ROM 的整字 str r1,[sp]。


EC u32 func_0801FDAC(u32 value);
EC void func_08021DDC(AActorEntity * self, u32 anim, u32 facing);
EC u32 func_08021E68(AActorEntity * self);

EC SECTION(".ce_08020EA0") void func_08021F84(Entity_080E64C8 * self, Location const * loc)
{
    if (loc->map != self->location_map)
        return;

    u32 reach = func_0801FDAC(self->dog->GetAffection());

    i32 sx = (i16)(self->x_q16 >> 16);
    i32 dx = loc->x - sx;
    i32 sy = (i16)(self->y_q16 >> 16);
    i32 dy = loc->y - sy;

    if (dx * dx + dy * dy > (i32)(reach * reach))
        return;

    UnkBarnAnimal2C_x2 param;
    *(u32 *)&param.a = (u16)(self->dog->GetAffection() * 15 * 64 / 0x100 + 0x1E0);
    ((Horse *)self->dog)->method_0809BC30(&param);

    if (*(u8 *)((char *)self + 0x3D) == 0)
        func_08021DDC(self, func_08021E68(self), self->facing);

    self->dog->SetHasTalkedToday();
}
// CN 0x0802203C（US 0x080222A8，76 字节）
//
// Entity_080E64B4 家族的构造：
//   1. 调基类构造 func_08032250（object 0x324BC，8 个实参，后 4 个走栈）；
//   2. 把本类虚表写进 *(self + 4)。
//
// 注意：第 8 个形参必须是 bool。ROM 中该栈参数是按字节写的
// （`strb r1,[r0]`），声明成 u8 时 agbcc 会生成整字 `str`。

EC SECTION(".ce_08020EA0") u32 func_080220B4(u32 v);
EC SECTION(".ce_08020EA0") u32 func_080220C8(u32 v);
EC void func_08032250(void * self, u32 game_object, u32 a2, u32 a3,
                      u32 a4, u32 a5, u32 a6, bool a7);
extern void * vtable_unk_080E64B4[];

EC SECTION(".ce_08020EA0") void * func_0802203C(void * self, u32 game_object, u32 kind)
{
    func_08032250(self, game_object, 5, 0xD, func_080220B4(kind), func_080220C8(kind), 0, false);

    *(void **)((char *)self + 4) = vtable_unk_080E64B4;

    return self;
}
// object 0x2294（CN 0x0802228C，US 0x080222F4，44 字节）
EC u32 func_08032694(u32 map, i32 x, i32 y);
EC void func_08032424(Entity_080E64C8 * self, u32 arg);

EC SECTION(".ce_08020EA0") void sub_08022088(Entity_080E64C8 * self, u32 arg)
{
    GameObject * go = self->game_object;

    u32 v = func_08032694(*(u16 *)((char *)go + 4), *(i16 *)((char *)go + 0xA), *(i16 *)((char *)go + 0xE));

    *(u8 *)((char *)self + 0x8B) = (u8)v;

    func_08032424(self, arg);
}
// 0x08022320（object 0x22C0，20 字节）
EC u32 func_080220B4(u32 v)
{
    switch (v)
    {
    case 0:
        return 1;
    case 1:
        return 2;
    default:
        return 1;
    }
}

// 0x08022334（object 0x22D4，20 字节）
EC u32 func_080220C8(u32 v)
{
    switch (v)
    {
    case 0:
        return 0xE;
    case 1:
        return 0xF;
    default:
        return 0xE;
    }
}

// 块尾冻结字节（.L08022348 起）
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L08022348:\n"
    ".byte 0x70, 0xB5, 0x04, 0x1C, 0x8C, 0x20, 0xDE, 0xF7\n"
    ".byte 0x77, 0xFA, 0x05, 0x1C, 0x60, 0x6B, 0x79, 0xF0, 0xAD, 0xFA, 0x02, 0x1C, 0x28, 0x1C, 0x21, 0x1C\n"
    ".byte 0xFF, 0xF7, 0xA2, 0xFF, 0x05, 0x1C, 0x2E, 0x1C, 0x3C, 0x34, 0x20, 0x78, 0x04, 0x28, 0x16, 0xD1\n"
    ".byte 0x28, 0x1C, 0x70, 0x30, 0x08, 0x21, 0x3C, 0xF0, 0x4B, 0xFA, 0x28, 0x1C, 0x84, 0x30, 0x00, 0x22\n"
    ".byte 0x01, 0x21, 0x01, 0x70, 0x02, 0x30, 0x02, 0x70, 0x01, 0x30, 0x01, 0x70, 0x2A, 0x1C, 0x8A, 0x32\n"
    ".byte 0x02, 0x23, 0x11, 0x78, 0x04, 0x20, 0x40, 0x42, 0x08, 0x40, 0x18, 0x43, 0x10, 0x70, 0x30, 0x1C\n"
    ".byte 0x70, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00\n"
    ".syntax divided\n");

// Entity_080E64C8 / AActorEntity / GameObject are already defined in
// src/code_entities.cc; only the declarations used by this function are repeated
// here (they match the existing ones in that file verbatim).
EC void func_0801FDCC(void * self, GameObject * game_object, ActorLocation const & location, u32 anim_id);
EC SECTION(".ce_08022648") void func_08022648(AActorEntity * self, u32 a, u32 facing);
EC SECTION(".ce_08022648") u32 func_080226E4(Entity_080E64C8 * self);

EC SECTION(".ce_08020EA0") Entity_080E64C8 * func_0802213C(Entity_080E64C8 * self, GameObject * game_object, void * actor)
{
    Actor location(*(Actor *)actor);

    func_0801FDCC(self, game_object, *(ActorLocation *)&location, 0x720);

    *(void **)((char *)self + 0x14) = (void *)0x080E57DC;
    *(void **)((char *)self + 0x34) = actor;

    func_08022648(self, func_080226E4(self), self->facing);

    return self;
}
// object 0x2390（CN 0x08022224，US 0x080223F0?，84 字节）：实体析构（删除版）
EC SECTION(".ce_08020EA0") void sub_08022184(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E57DC;

    AActorEntity * e = (AActorEntity *)self;
    ((Actor *)*(void **)((char *)self + 0x34))->SetLocation(e->GetLocation());

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}
// object 0x23E4（CN 0x0802237C，US 0x08022454，68 字节）
EC void func_08022648(AActorEntity * self, u32 a, u32 facing);
EC u32 func_080226E4(Entity_080E64C8 * self);
EC void func_08022278(void * self, u32 arg);

EC SECTION(".ce_08020EA0") void sub_080221D8(Entity_080E64C8 * self, u32 arg)
{
    UnkBits4 p;
    p.a = (u16)arg;
    p.b = 0;

    ((Chicken *)self->dog)->method_0809BD20((UnkBarnAnimal2C const *)&p);

    func_08022648(self, func_080226E4(self), self->facing);
}

// object 0x2428（CN 0x080223C0，US 0x08022490，52 字节）
EC SECTION(".ce_08020EA0") void sub_0802221C(Entity_080E64C8 * self, u32 arg)
{
    func_08022278(self, arg);

    *(u8 *)((char *)self + 0x30) = 0;

    i32 t = *(u16 *)((char *)self + 0x24);

    if (t != 0)
        t--;
    else
        t = *(u16 *)((char *)self + 0x26);

    *(u16 *)((char *)self + 0x24) = t;

    UnknownEntityThing * thing = self->unk_10.Get();

    if (thing != nullptr)
        thing->vfunc_0C();
}
// object 0x245C（CN 0x08022454，US 0x080224BC，40 字节）
EC bool func_08032104(AActorEntity * self);
EC void func_08022278(void * self, u32 arg);
EC void func_080321C0(AActorEntity * self, u32 arg);

EC SECTION(".ce_08020EA0") void sub_08022250(Entity_080E64C8 * self, u32 arg)
{
    if (func_08032104(self))
        func_08022278(self, arg);

    func_080321C0(self, arg);
}
/* asm 已抽到 src/code_entities/ce_08022278.s */;
// 0x08022648 — 干净版（逐字节 MATCH；钉桩版见 ../f_08022648.cc）
//
// Entity_080E64C8 已在 src/code_entities.cc 里定义（+34 dog / +38 unk_38），
// 这里不重复定义。+38 在 ROM 里按字节读写，而该字段被建模成 u32，所以用同地址的
// u8 视图强转；并且**每次访问都写强转表达式**——提成局部指针会少掉 ROM 里的
// `adds r0,r4,#0 / adds r0,#0x38 / adds r7,r0,#0` 这组拷贝，多出 2 字节差异。
//
// obj+0x0A 的 5 位字段必须用位域视图：位域才会生成 `lsls #27 / lsrs #27`，
// 手写 `& 0x1F` 会变成 `movs r0,#31 / ands`。
//
// 成长阶段判断必须写成 `u32 c; if (grown) c = 3; else c = 0;`：
//  · 三目式 `? 3 : 0` 会被直接折进后面的 `if (anim == ...)`，比较形态全变；
//  · `u32 c = 0; if (grown) c = 3;` 虽然比较形态对了，但 c 会抢到 r6、
//    把 &unk_38 挤到 r8，多压一次栈（164 字节）。
//  写成 if/else 两条赋值才得到 ROM 的 r7=&unk_38 / r6=n / r1=c 分配。

struct Entity_080E64C8;

struct Unk_08022648_Self
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ void * dog;
};

struct Unk_08022648_38
{
    STRUCT_PAD(0x00, 0x38);
    /* +38 */ u8 unk_38;
};

struct Unk_08022648_Obj
{
    STRUCT_PAD(0x00, 0x0A);
    /* +0A */ u8 unk_0A_0 : 5;
    /* +0A */ u8 unk_0A_5 : 3;
};

EC SECTION(".ce_08022648") u32 func_08022714(Entity_080E64C8 * self, u32 idx);
EC SECTION(".ce_08022648") u32 func_08022738(u32 unused, u32 flag);
EC void func_0801FE14(AActorEntity * a, u32 v);
EC void func_08032118(Entity_080E64C8 * a, u32 v, u32 flag);
EC void func_0803215C(Entity_080E64C8 * a);

EC void func_08022648(AActorEntity * self, u32 anim, u32 facing)
{
    u32 anim_id = func_08022714((Entity_080E64C8 *)self, anim);

    if (self->anim_id != anim_id)
        self->SetAnim(anim_id);

    if (self->facing != facing)
        self->SetAnimFacing(facing);

    func_0801FE14(self, func_08022738((u32)self, anim));

    if (anim != ((Unk_08022648_38 *)self)->unk_38)
    {
        i32 n = -1;
        u32 c;

        if (((Chicken *)((Unk_08022648_Self *)self)->dog)->GetGrowthStage() != 0)
            c = 3;
        else
            c = 0;

        if (anim == c)
        {
            // game_object 虚表槽 0x144（无参），返回对象 +0x0A 低 5 位
            void * obj = ((void * (*)(GameObject *))(*(void ***)self->game_object)[0x144 / 4])(self->game_object);
            u32 v = ((Unk_08022648_Obj *)obj)->unk_0A_0;

            if ((u32)(v - 6) > 14)
                n = 8;
        }

        if (n >= 0)
            func_08032118((Entity_080E64C8 *)self, n, 1);
        else
            func_0803215C((Entity_080E64C8 *)self);
    }

    ((Unk_08022648_38 *)self)->unk_38 = anim;
}
// 0x08022950（object 0x28F0，48 字节）
EC u32 func_080226E4(Entity_080E64C8 * self)
{
    Dog * dog = self->dog;

    switch (*(u32 *)((char *)dog + 0x24))
    {
    case 0:
        return *(u8 *)((char *)dog + 0x2A);
    case 1:
        return (*(u8 *)((char *)dog + 0x2A) & 0x7F) != 0 ? 4 : 1;
    }

    return 0;
}

// 0x08022980（object 0x2920，36 字节）：gUnk_080F0A68[成长阶段 * 5 + idx]
extern u16 const gUnk_080F0A68[];

EC u32 func_08022714(Entity_080E64C8 * self, u32 idx)
{
    return gUnk_080F0A68[((Chicken *)self->dog)->GetGrowthStage() * 5 + idx];
}

EC u32 func_08022738(u32 unused, u32 flag)
{
    if (flag == 1)
        return 0x8000;

    return 0;
}
// object 0x2958（CN 0x080228F0，US 0x080229B8，4 字节）
EC SECTION(".ce_08022648") u32 sub_0802274C()
{
    return 1;
}

// object 0x295C（CN 0x080228F4，US 0x080229BC，12 字节）
EC SECTION(".ce_08022648") bool sub_08022750(Entity_080E64C8 * self)
{
    return ((Livestock *)self->dog)->IsSick();
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L080229C8:\n"
    ".syntax divided\n");
// object 0x2968（CN 0x080228?，US 0x080229C8，48 字节）
EC SECTION(".ce_08022648") u32 sub_0802275C(Entity_080E64C8 * self)
{
    u32 ok = 0;

    if (self->location_map == 2 && !((Livestock *)self->dog)->IsSick() && !((Livestock *)self->dog)->IsUnhappy())
        ok = 1;

    return ok;
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x78, 0x20, 0x88, 0xF0, 0x14, 0xFD\n"
    ".byte 0xF0, 0x30, 0x00, 0x04, 0x00, 0x0C, 0x1B, 0x4A, 0x00, 0x99, 0x11, 0x40\n"
    ".byte 0x01, 0x43, 0x1A, 0x48, 0x01, 0x40, 0xF0, 0x20, 0x80, 0x03, 0x01, 0x43\n"
    ".byte 0x18, 0x48, 0x01, 0x40, 0x18, 0x48, 0x01, 0x40, 0x00, 0x91, 0x60, 0x6B\n"
    ".byte 0x69, 0x46, 0x78, 0xF0, 0xD1, 0xFF, 0x20, 0x1C, 0xFF, 0xF7, 0x8E, 0xFF\n"
    ".byte 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C, 0xFF, 0xF7\n"
    ".byte 0x39, 0xFF, 0x60, 0x6B, 0x0A, 0x21, 0x78, 0xF0, 0x9B, 0xFA, 0x60, 0x6B\n"
    ".byte 0x78, 0xF0, 0x46, 0xFC, 0x20, 0x1C, 0x02, 0x21, 0x00, 0x22, 0x0F, 0xF0\n"
    ".byte 0x95, 0xFC, 0x60, 0x6B, 0x78, 0xF0, 0x78, 0xFF, 0xA5, 0x21, 0x01, 0x28\n"
    ".byte 0x00, 0xD1, 0xA6, 0x21, 0x20, 0x1C, 0xFD, 0xF7, 0x2B, 0xFB, 0x01, 0xB0\n"
    ".byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF\n"
    ".byte 0xFF, 0xFF, 0x80, 0xFF, 0xFF, 0xFF, 0x7F, 0xFF, 0xFF, 0xFF, 0xFF, 0x00\n"
    ".syntax divided\n");
// object 0x2A28（CN 0x080229C0，US 0x08022A88，36 字节）
EC SECTION(".ce_08022648") void sub_0802281C(Entity_080E64C8 * self)
{
    ((Livestock *)self->dog)->ResetSick();

    if (((Livestock *)self->dog)->IsUnhappy())
        ((Livestock *)self->dog)->ResetUnhappy();
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x78, 0x20, 0x88, 0xF0, 0xBA, 0xFC\n"
    ".byte 0xF0, 0x30, 0x00, 0x04, 0x00, 0x0C, 0x1B, 0x4A, 0x00, 0x99, 0x11, 0x40\n"
    ".byte 0x01, 0x43, 0x1A, 0x48, 0x01, 0x40, 0xF0, 0x20, 0x80, 0x03, 0x01, 0x43\n"
    ".byte 0x80, 0x20, 0x00, 0x04, 0x01, 0x43, 0x17, 0x48, 0x01, 0x40, 0x00, 0x91\n"
    ".byte 0x60, 0x6B, 0x69, 0x46, 0x78, 0xF0, 0x76, 0xFF, 0x20, 0x1C, 0xFF, 0xF7\n"
    ".byte 0x33, 0xFF, 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C\n"
    ".byte 0xFF, 0xF7, 0xDE, 0xFE, 0x60, 0x6B, 0x0A, 0x21, 0x78, 0xF0, 0x40, 0xFA\n"
    ".byte 0x60, 0x6B, 0x78, 0xF0, 0xEB, 0xFB, 0x20, 0x1C, 0x02, 0x21, 0x00, 0x22\n"
    ".byte 0x0F, 0xF0, 0x3A, 0xFC, 0x60, 0x6B, 0x78, 0xF0, 0x1D, 0xFF, 0xA5, 0x21\n"
    ".byte 0x01, 0x28, 0x00, 0xD1, 0xA6, 0x21, 0x20, 0x1C, 0xFD, 0xF7, 0xD0, 0xFA\n"
    ".byte 0x01, 0xB0, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xFF, 0xFF\n"
    ".byte 0xFF, 0xFF, 0x80, 0xFF, 0xFF, 0xFF, 0xFF, 0x00\n"
    ".L08022B38:\n"
    ".byte 0x10, 0xB5, 0x0A, 0x23\n"
    ".byte 0xCA, 0x5E, 0x0E, 0x24, 0x0B, 0x5F, 0xD1, 0x1F, 0x01, 0x80, 0x19, 0x1F\n"
    ".byte 0x41, 0x80, 0x07, 0x32, 0x82, 0x80, 0x05, 0x33, 0xC3, 0x80, 0x10, 0xBC\n"
    ".byte 0x04, 0xBC, 0x10, 0x47\n"
    ".syntax divided\n");
// 0x08022B58（object 0x2AF8，4 字节）
EC SECTION(".ce_08022648") u32 func_080228EC()
{
    return 0;
}

// 0x08022B5C（object 0x2AFC，20 字节）
EC SECTION(".ce_08022648") u32 func_080228F0(u32 v)
{
    switch (v)
    {
    case 0:
        return 6;
    case 1:
        return 7;
    default:
        return 6;
    }
}

// 块尾冻结字节（.L08022B70 起）
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L08022B70:\n"
    ".byte 0xF0, 0xB5, 0x84, 0xB0, 0x07, 0x1C, 0x78, 0x6B, 0x78, 0xF0, 0xEA, 0xFE, 0x05, 0x1C, 0x8C, 0x20\n"
    ".byte 0xDD, 0xF7, 0x5E, 0xFE, 0x06, 0x1C, 0x28, 0x1C, 0xFF, 0xF7, 0xE6, 0xFF, 0x04, 0x1C, 0x28, 0x1C\n"
    ".byte 0xFF, 0xF7, 0xE4, 0xFF, 0x00, 0x94, 0x01, 0x90, 0x00, 0x25, 0x02, 0x95, 0x03, 0xA8, 0x05, 0x70\n"
    ".byte 0x30, 0x1C, 0x39, 0x1C, 0x02, 0x22, 0x09, 0x23, 0x0F, 0xF0, 0x88, 0xFC, 0x04, 0x1C, 0x78, 0x6B\n"
    ".byte 0x78, 0xF0, 0xCE, 0xFE, 0x00, 0x21, 0x00, 0x28, 0x00, 0xD0, 0x03, 0x21, 0x38, 0x1C, 0x38, 0x30\n"
    ".byte 0x00, 0x78, 0x88, 0x42, 0x23, 0xD1, 0x38, 0x68, 0x01, 0x68, 0xA2, 0x22, 0x52, 0x00, 0x89, 0x18\n"
    ".byte 0x09, 0x68, 0xB0, 0xF0, 0xAF, 0xFB, 0x80, 0x7A, 0xC0, 0x06, 0xC0, 0x0E, 0x06, 0x38, 0x0E, 0x28\n"
    ".byte 0x15, 0xD9, 0x20, 0x1C, 0x70, 0x30, 0x08, 0x21, 0x3B, 0xF0, 0x12, 0xFE, 0x20, 0x1C, 0x84, 0x30\n"
    ".byte 0x01, 0x21, 0x01, 0x70, 0x02, 0x30, 0x05, 0x70, 0x01, 0x30, 0x01, 0x70, 0x23, 0x1C, 0x8A, 0x33\n"
    ".byte 0x02, 0x22, 0x19, 0x78, 0x04, 0x20, 0x40, 0x42, 0x08, 0x40, 0x10, 0x43, 0x18, 0x70, 0x20, 0x1C\n"
    ".byte 0x04, 0xB0, 0xF0, 0xBC, 0x02, 0xBC, 0x08, 0x47\n"
    ".syntax divided\n");

// Entity_080E64C8 / AActorEntity / GameObject are already defined in
// src/code_entities.cc; only the declarations used by this function are repeated
// here (they match the existing ones in that file verbatim).
EC void func_0801FDCC(void * self, GameObject * game_object, ActorLocation const & location, u32 anim_id);
EC SECTION(".ce_08022648") void func_0802309C(Entity_080E64C8 * self, u32 anim, u32 facing);
EC SECTION(".ce_08022648") u32 func_0802310C(Entity_080E64C8 * self);

EC SECTION(".ce_08022648") Entity_080E64C8 * func_080229AC(Entity_080E64C8 * self, GameObject * game_object, void * actor)
{
    Actor location(*(Actor *)actor);

    func_0801FDCC(self, game_object, *(ActorLocation *)&location, 0x2B0);

    *(void **)((char *)self + 0x14) = (void *)0x080E5750;
    *(void **)((char *)self + 0x34) = actor;

    func_0802309C(self, func_0802310C(self), self->facing);

    return self;
}
// object 0x2C00（CN 0x08022A74，US 0x08022C60，84 字节）：实体析构（删除版）
EC SECTION(".ce_08022648") void sub_080229F4(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E5750;

    AActorEntity * e = (AActorEntity *)self;
    ((Actor *)*(void **)((char *)self + 0x34))->SetLocation(e->GetLocation());

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x09, 0x04, 0x09, 0x0C, 0x0C, 0x4A\n"
    ".byte 0x00, 0x98, 0x10, 0x40, 0x08, 0x43, 0x0B, 0x49, 0x08, 0x40, 0x00, 0x90\n"
    ".byte 0x60, 0x6B, 0x69, 0x46, 0x78, 0xF0, 0x88, 0xFC, 0x20, 0x1C, 0x00, 0xF0\n"
    ".byte 0x4F, 0xFB, 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C\n"
    ".byte 0x00, 0xF0, 0x10, 0xFB, 0x01, 0xB0, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47\n"
    ".byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF, 0xF0, 0xB5, 0x57, 0x46\n"
    ".byte 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0xA8, 0xB0, 0x80, 0x46, 0x07, 0x68\n"
    ".byte 0x40, 0x6B, 0x81, 0x46, 0x42, 0x46, 0x92, 0x88, 0x24, 0x92, 0x02, 0x2A\n"
    ".byte 0x62, 0xD1, 0x08, 0x79, 0x00, 0x28, 0x5F, 0xD0, 0x48, 0x46, 0x78, 0xF0\n"
    ".byte 0x4F, 0xFA, 0x05, 0x1C, 0x48, 0x46, 0x01, 0x21, 0x78, 0xF0, 0x7A, 0xFA\n"
    ".byte 0x48, 0x46, 0x78, 0xF0, 0x47, 0xFA, 0x04, 0x1C, 0xB3, 0x2D, 0x15, 0xD8\n"
    ".byte 0xB3, 0x2C, 0x13, 0xD9, 0x38, 0x68, 0xA2, 0x23, 0x5B, 0x00, 0xC0, 0x18\n"
    ".byte 0x01, 0x68, 0x38, 0x1C, 0xB0, 0xF0, 0xF4, 0xFA, 0x00, 0x68, 0x00, 0x28\n"
    ".byte 0x08, 0xD0, 0x48, 0x46, 0x78, 0xF0, 0x28, 0xFA, 0x00, 0x06, 0x00, 0x28\n"
    ".byte 0x02, 0xD1, 0x48, 0x46, 0x78, 0xF0, 0xBC, 0xFA, 0xEF, 0x2D, 0x17, 0xD8\n"
    ".byte 0xEF, 0x2C, 0x15, 0xD9, 0x38, 0x68, 0x84, 0x26, 0x76, 0x00, 0x80, 0x19\n"
    ".byte 0x41, 0x46, 0x0A, 0x23, 0xCA, 0x5E, 0x0E, 0x26, 0x8B, 0x5F, 0x12, 0xA9\n"
    ".byte 0x0A, 0x80, 0x4B, 0x80, 0x02, 0x68, 0x38, 0x1C, 0xB0, 0xF0, 0xD6, 0xFA\n"
    ".byte 0x00, 0x06, 0x00, 0x28, 0x02, 0xD0, 0x48, 0x46, 0x78, 0xF0, 0xFE, 0xFB\n"
    ".byte 0x43, 0x48, 0x85, 0x42, 0x1E, 0xD8, 0x84, 0x42, 0x1C, 0xD9, 0x38, 0x68\n"
    ".byte 0xA2, 0x21, 0x49, 0x00, 0x40, 0x18, 0x01, 0x68, 0x38, 0x1C, 0xB0, 0xF0\n"
    ".byte 0xC1, 0xFA, 0x00, 0x68, 0x00, 0x28, 0x11, 0xD1, 0x48, 0x46, 0x78, 0xF0\n"
    ".byte 0xF5, 0xF9, 0x00, 0x06, 0x00, 0x28, 0x07, 0xD0, 0x64, 0x20, 0x88, 0xF0\n"
    ".byte 0x31, 0xFB, 0x1D, 0x28, 0x02, 0xD8, 0x48, 0x46, 0x78, 0xF0, 0x8A, 0xFA\n"
    ".byte 0x48, 0x46, 0x01, 0x21, 0x78, 0xF0, 0xB8, 0xF8, 0x39, 0x68, 0x02, 0xA8\n"
    ".byte 0x4B, 0x6B, 0x39, 0x1C, 0x24, 0x9A, 0xB0, 0xF0, 0xA9, 0xFA, 0x42, 0x46\n"
    ".byte 0x51, 0x69, 0x13, 0xA8, 0xCA, 0x68, 0x41, 0x46, 0xB0, 0xF0, 0xA0, 0xFA\n"
    ".byte 0x13, 0x98, 0x14, 0x99, 0x26, 0x90, 0x27, 0x91, 0x05, 0xAC, 0x10, 0x21\n"
    ".byte 0x8A, 0x46, 0x00, 0x25, 0x11, 0x21, 0x05, 0x91, 0x11, 0x20, 0x40, 0x42\n"
    ".byte 0x60, 0x60, 0xA0, 0x60, 0xE1, 0x60, 0x0A, 0xA9, 0x02, 0xA8, 0x4C, 0xC8\n"
    ".byte 0x4C, 0xC1, 0x26, 0x98, 0x27, 0x99, 0x0D, 0x90, 0x0E, 0x91, 0x51, 0x46\n"
    ".byte 0xA1, 0x62, 0xE5, 0x62, 0x25, 0x63, 0x38, 0x68, 0x02, 0x6C, 0x38, 0x1C\n"
    ".byte 0x00, 0x21, 0xB0, 0xF0, 0x7F, 0xFA, 0x06, 0x1C, 0x38, 0x68, 0x02, 0x6C\n"
    ".byte 0x38, 0x1C, 0x4A, 0x21, 0xB0, 0xF0, 0x78, 0xFA, 0x05, 0x1C, 0x00, 0x2E\n"
    ".byte 0x0F, 0xD0, 0xB0, 0x88, 0x24, 0x9A, 0x90, 0x42, 0x0B, 0xD1, 0x71, 0x69\n"
    ".byte 0x15, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x31, 0x1C, 0xB0, 0xF0, 0x6A, 0xFA\n"
    ".byte 0x05, 0xA8, 0x21, 0x1C, 0x00, 0x22, 0x88, 0xF0, 0x63, 0xFC, 0x00, 0x2D\n"
    ".byte 0x0F, 0xD0, 0xA8, 0x88, 0x24, 0x9B, 0x98, 0x42, 0x0B, 0xD1, 0x69, 0x69\n"
    ".byte 0x17, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x29, 0x1C, 0xB0, 0xF0, 0x58, 0xFA\n"
    ".byte 0x05, 0xA8, 0x21, 0x1C, 0x00, 0x22, 0x88, 0xF0, 0x51, 0xFC, 0x49, 0x46\n"
    ".byte 0x88, 0x6A, 0x01, 0x28, 0x00, 0xD1, 0xB7, 0xE0, 0x01, 0x28, 0x05, 0xDC\n"
    ".byte 0x00, 0x28, 0x0A, 0xD0, 0x08, 0xE2, 0x00, 0x00, 0x2B, 0x01, 0x00, 0x00\n"
    ".byte 0x02, 0x28, 0x00, 0xD1, 0x16, 0xE1, 0x03, 0x28, 0x00, 0xD1, 0x85, 0xE1\n"
    ".byte 0xFE, 0xE1, 0x2C, 0x22, 0x4A, 0x44, 0x92, 0x46, 0x4B, 0x46, 0x9C, 0x8D\n"
    ".byte 0x00, 0x2C, 0x42, 0xD0, 0x46, 0x46, 0xB5, 0x69, 0xF6, 0x69, 0x00, 0x27\n"
    ".byte 0x00, 0x2D, 0x0B, 0xDA, 0x07, 0x99, 0x0F, 0x98, 0xC1, 0x42, 0x03, 0xDA\n"
    ".byte 0x05, 0xA8, 0x88, 0xF0, 0x85, 0xFB, 0x07, 0x99, 0x10, 0x20, 0x40, 0x42\n"
    ".byte 0x81, 0x42, 0x29, 0xDC, 0x00, 0x2D, 0x0B, 0xDD, 0x08, 0x99, 0x0F, 0x98\n"
    ".byte 0x81, 0x42, 0x04, 0xDD, 0x05, 0xA8, 0x88, 0xF0, 0xB5, 0xFB, 0x08, 0x98\n"
    ".byte 0x00, 0xE0, 0x08, 0x1C, 0x0F, 0x28, 0x1B, 0xDD, 0x00, 0x2E, 0x0B, 0xDA\n"
    ".byte 0x06, 0x99, 0x0F, 0x98, 0xC1, 0x42, 0x03, 0xDA, 0x05, 0xA8, 0x88, 0xF0\n"
    ".byte 0x2D, 0xFB, 0x06, 0x99, 0x10, 0x20, 0x40, 0x42, 0x81, 0x42, 0x0D, 0xDC\n"
    ".byte 0x00, 0x2E, 0x0C, 0xDD, 0x05, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x04, 0xDD\n"
    ".byte 0x05, 0xA8, 0x88, 0xF0, 0xE5, 0xFA, 0x05, 0x98, 0x00, 0xE0, 0x08, 0x1C\n"
    ".byte 0x0F, 0x28, 0x00, 0xDC, 0x01, 0x27, 0x00, 0x2F, 0x01, 0xD0, 0x00, 0x24\n"
    ".byte 0x5D, 0xE0, 0x01, 0x3C, 0x5B, 0xE0, 0x40, 0x46, 0xFD, 0xF7, 0xEE, 0xF8\n"
    ".byte 0x00, 0x06, 0x00, 0x28, 0x55, 0xD0, 0x38, 0x68, 0xA2, 0x21, 0x49, 0x00\n"
    ".byte 0x40, 0x18, 0x01, 0x68, 0x38, 0x1C, 0xB0, 0xF0, 0xE5, 0xF9, 0x80, 0x7A\n"
    ".byte 0xC0, 0x06, 0xC0, 0x0E, 0x00, 0x21, 0x06, 0x38, 0x0E, 0x28, 0x00, 0xD9\n"
    ".byte 0x01, 0x21, 0xC8, 0x00, 0x40, 0x1A, 0x40, 0x01, 0x09, 0x49, 0x45, 0x18\n"
    ".byte 0x48, 0x46, 0x78, 0xF0, 0x13, 0xF9, 0x00, 0x06, 0x00, 0x0E, 0xC1, 0x00\n"
    ".byte 0x09, 0x1A, 0x8C, 0x00, 0x48, 0x46, 0x78, 0xF0, 0xDD, 0xFA, 0x00, 0x06\n"
    ".byte 0x00, 0x28, 0x05, 0xD0, 0x20, 0x1C, 0xA8, 0x30, 0x2D, 0x18, 0x09, 0xE0\n"
    ".byte 0xDC, 0x02, 0x0F, 0x08, 0x48, 0x46, 0x78, 0xF0, 0x41, 0xFD, 0xC1, 0x00\n"
    ".byte 0x09, 0x1A, 0xC9, 0x00, 0x69, 0x18, 0x0D, 0x19, 0x28, 0x1C, 0x07, 0x21\n"
    ".byte 0x88, 0xF0, 0x86, 0xFA, 0x06, 0x1C, 0xB4, 0x00, 0x2C, 0x19, 0x3C, 0x25\n"
    ".byte 0xA0, 0x78, 0x68, 0x43, 0x88, 0xF0, 0x2C, 0xFA, 0x61, 0x78, 0x69, 0x43\n"
    ".byte 0x0C, 0x18, 0x40, 0x46, 0x20, 0x30, 0x05, 0x78, 0x04, 0x20, 0x88, 0xF0\n"
    ".byte 0x23, 0xFA, 0x01, 0x1C, 0x00, 0x29, 0x05, 0xD0, 0x03, 0x29, 0x03, 0xD0\n"
    ".byte 0x28, 0x1C, 0x88, 0xF0, 0x29, 0xFA, 0x05, 0x1C, 0x40, 0x46, 0x31, 0x1C\n"
    ".byte 0x2A, 0x1C, 0x00, 0xF0, 0x83, 0xF9, 0x52, 0x46, 0x96, 0x70, 0x53, 0x46\n"
    ".byte 0x1C, 0x80, 0x55, 0xE1, 0x48, 0x46, 0x2C, 0x30, 0x25, 0x90, 0x49, 0x46\n"
    ".byte 0x89, 0x8D, 0x8A, 0x46, 0x00, 0x29, 0x02, 0xD0, 0x01, 0x22, 0x52, 0x42\n"
    ".byte 0x92, 0x44, 0x4B, 0x46, 0xD9, 0x6A, 0x48, 0x02, 0x45, 0x0E, 0x00, 0x2D\n"
    ".byte 0x00, 0xD0, 0x01, 0x3D, 0x25, 0x98, 0xC4, 0x78, 0x00, 0x2C, 0x00, 0xD0\n"
    ".byte 0x01, 0x3C, 0x52, 0x46, 0x00, 0x2A, 0x40, 0xD0, 0x08, 0x02, 0x00, 0x28\n"
    ".byte 0x07, 0xDA, 0x38, 0x68, 0x02, 0x6C, 0x38, 0x1C, 0x2D, 0x21, 0xB0, 0xF0\n"
    ".byte 0x73, 0xF9, 0x01, 0x1C, 0x00, 0xE0, 0x31, 0x1C, 0x00, 0x29, 0x32, 0xD0\n"
    ".byte 0x88, 0x88, 0x24, 0x9B, 0x98, 0x42, 0x2E, 0xD1, 0x00, 0x2C, 0x1F, 0xD1\n"
    ".byte 0x47, 0x46, 0x0A, 0x20, 0x3E, 0x5E, 0x0E, 0x22, 0xBC, 0x5E, 0x0A, 0x23\n"
    ".byte 0xCA, 0x5E, 0x0E, 0x27, 0xCB, 0x5F, 0x01, 0x27, 0x00, 0x2D, 0x00, 0xD0\n"
    ".byte 0x06, 0x27, 0x40, 0x46, 0x20, 0x30, 0x00, 0x78, 0x05, 0xA9, 0x00, 0x91\n"
    ".byte 0x01, 0x90, 0x30, 0x1C, 0x21, 0x1C, 0x88, 0xF0, 0x33, 0xFD, 0x02, 0x1C\n"
    ".byte 0x40, 0x46, 0x39, 0x1C, 0x00, 0xF0, 0x34, 0xF9, 0x1E, 0x20, 0x88, 0xF0\n"
    ".byte 0xC3, 0xF9, 0x44, 0x1C, 0x53, 0x46, 0x25, 0x9A, 0x13, 0x80, 0x7F, 0x20\n"
    ".byte 0x05, 0x40, 0x91, 0x78, 0x80, 0x20, 0x40, 0x42, 0x08, 0x40, 0x28, 0x43\n"
    ".byte 0x90, 0x70, 0xD4, 0x70, 0xFA, 0xE0, 0x05, 0x49, 0x19, 0x98, 0x08, 0x40\n"
    ".byte 0xB4, 0x21, 0x08, 0x43, 0x03, 0x49, 0x08, 0x40, 0x19, 0x90, 0x19, 0xA9\n"
    ".byte 0x63, 0xE0, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF\n"
    ".byte 0x4C, 0x46, 0x2C, 0x34, 0x4F, 0x46, 0xBD, 0x8D, 0x00, 0x2D, 0x00, 0xD0\n"
    ".byte 0x01, 0x3D, 0x62, 0x88, 0x00, 0x2A, 0x00, 0xD0, 0x01, 0x3A, 0x00, 0x2D\n"
    ".byte 0x48, 0xD0, 0x00, 0x2E, 0x46, 0xD0, 0xB0, 0x88, 0x24, 0x99, 0x88, 0x42\n"
    ".byte 0x42, 0xD1, 0x47, 0x46, 0x0A, 0x20, 0x3B, 0x5E, 0x0E, 0x20, 0x39, 0x5E\n"
    ".byte 0x0A, 0x20, 0x37, 0x5E, 0xBA, 0x46, 0x0E, 0x27, 0xF6, 0x5F, 0x57, 0x46\n"
    ".byte 0xF8, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x05, 0xDC\n"
    ".byte 0x70, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x2B, 0xDD\n"
    ".byte 0x00, 0x2A, 0x0F, 0xD0, 0x04, 0x27, 0xE0, 0x5F, 0xC0, 0x1A, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x1E, 0xDC, 0x06, 0x27, 0xE0, 0x5F\n"
    ".byte 0x40, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x16, 0xDC\n"
    ".byte 0x40, 0x46, 0x20, 0x30, 0x00, 0x78, 0x05, 0xAA, 0x00, 0x92, 0x01, 0x90\n"
    ".byte 0x18, 0x1C, 0x52, 0x46, 0x33, 0x1C, 0x88, 0xF0, 0xBB, 0xFB, 0x02, 0x1C\n"
    ".byte 0x40, 0x46, 0x01, 0x21, 0x00, 0xF0, 0xC8, 0xF8, 0x1E, 0x20, 0x88, 0xF0\n"
    ".byte 0x57, 0xF9, 0x42, 0x1C, 0x53, 0x46, 0xA3, 0x80, 0xE6, 0x80, 0x25, 0x80\n"
    ".byte 0x62, 0x80, 0x95, 0xE0, 0x0B, 0x49, 0x1A, 0x98, 0x08, 0x40, 0xB4, 0x21\n"
    ".byte 0x08, 0x43, 0x0A, 0x49, 0x08, 0x40, 0x1A, 0x90, 0x1A, 0xA9, 0x48, 0x46\n"
    ".byte 0x78, 0xF0, 0x20, 0xFA, 0x40, 0x46, 0x00, 0xF0, 0xE7, 0xF8, 0x01, 0x1C\n"
    ".byte 0x40, 0x46, 0x20, 0x30, 0x02, 0x78, 0x40, 0x46, 0x00, 0xF0, 0xA8, 0xF8\n"
    ".byte 0x7E, 0xE0, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF\n"
    ".byte 0x4E, 0x46, 0x2C, 0x36, 0x40, 0x46, 0x20, 0x30, 0x01, 0x78, 0x47, 0x46\n"
    ".byte 0x0A, 0x22, 0xBC, 0x5E, 0x0E, 0x23, 0xFD, 0x5E, 0x07, 0x1C, 0x24, 0x98\n"
    ".byte 0x25, 0x28, 0x21, 0xD1, 0x00, 0x29, 0x1F, 0xD1, 0x1B, 0xA8, 0xE9, 0xF7\n"
    ".byte 0x5D, 0xFF, 0x1B, 0x98, 0x1C, 0x90, 0x1C, 0xA8, 0x02, 0x22, 0x81, 0x5E\n"
    ".byte 0x28, 0x1C, 0x08, 0x38, 0x08, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42\n"
    ".byte 0x07, 0x28, 0x3F, 0xDC, 0x1D, 0xA8, 0xE6, 0xF7, 0xA3, 0xFD, 0x1D, 0x98\n"
    ".byte 0x1E, 0x90, 0x1E, 0xA8, 0x00, 0x23, 0xC2, 0x5E, 0x02, 0x21, 0x43, 0x5E\n"
    ".byte 0x10, 0x33, 0x40, 0x46, 0x02, 0x21, 0xFC, 0xF7, 0x2B, 0xFE, 0x2F, 0xE0\n"
    ".byte 0x24, 0x9A, 0x02, 0x2A, 0x2C, 0xD1, 0x01, 0x29, 0x2A, 0xD1, 0x1F, 0xA8\n"
    ".byte 0xE6, 0xF7, 0x8E, 0xFD, 0x1F, 0x98, 0x20, 0x90, 0x20, 0xA8, 0x01, 0x1C\n"
    ".byte 0x00, 0x23, 0xC8, 0x5E, 0x00, 0x1B, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42\n"
    ".byte 0x0F, 0x28, 0x1B, 0xDC, 0x02, 0x20, 0x09, 0x5E, 0x28, 0x1C, 0x08, 0x30\n"
    ".byte 0x08, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x07, 0x28, 0x11, 0xDC\n"
    ".byte 0x21, 0xA8, 0xE9, 0xF7, 0x1F, 0xFF, 0x21, 0x99, 0x22, 0xA8, 0x01, 0x60\n"
    ".byte 0x00, 0x21, 0x42, 0x5E, 0x02, 0x21, 0x43, 0x5E, 0x20, 0x3B, 0x40, 0x46\n"
    ".byte 0x25, 0x21, 0xFC, 0xF7, 0xFD, 0xFD, 0x48, 0x46, 0x78, 0xF0, 0x14, 0xF8\n"
    ".byte 0x30, 0x88, 0x00, 0x28, 0x02, 0xD0, 0x01, 0x38, 0x30, 0x80, 0x13, 0xE0\n"
    ".byte 0x11, 0x4A, 0x23, 0xA9, 0x08, 0x68, 0x10, 0x40, 0xB4, 0x22, 0x10, 0x43\n"
    ".byte 0x0F, 0x4A, 0x10, 0x40, 0x08, 0x60, 0x48, 0x46, 0x78, 0xF0, 0x9E, 0xF9\n"
    ".byte 0x40, 0x46, 0x00, 0xF0, 0x65, 0xF8, 0x01, 0x1C, 0x3A, 0x78, 0x40, 0x46\n"
    ".byte 0x00, 0xF0, 0x28, 0xF8, 0x40, 0x46, 0x05, 0xA9, 0xFC, 0xF7, 0x58, 0xFF\n"
    ".byte 0x41, 0x46, 0x30, 0x31, 0x00, 0x20, 0x08, 0x70, 0x42, 0x46, 0x90, 0x8C\n"
    ".byte 0x00, 0x28, 0x07, 0xD0, 0x01, 0x38, 0x90, 0x84, 0x07, 0xE0, 0x00, 0x00\n"
    ".byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF, 0x43, 0x46, 0xD8, 0x8C\n"
    ".byte 0x98, 0x84, 0x46, 0x46, 0x32, 0x69, 0x00, 0x2A, 0x04, 0xD0, 0x50, 0x68\n"
    ".byte 0xC1, 0x68, 0x10, 0x1C, 0xB0, 0xF0, 0x1E, 0xF8, 0x28, 0xB0, 0x38, 0xBC\n"
    ".byte 0x98, 0x46, 0xA1, 0x46, 0xAA, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47\n"
    ".syntax divided\n");
// 干净版 0x0802309C（110 字节，逐字节 MATCH；钉桩版见 ..\/f_0802309C.cc）
//
// Entity_080E6554 / Entity_080E64C8 在本文件前面已有定义，这里不再重复。
// 与 src/code_entities.cc 中已有的声明完全一致
EC void func_0801FE14(AActorEntity * a, u32 v);
EC void func_08032118(Entity_080E64C8 * a, u32 v, u32 flag);
EC void func_0803215C(Entity_080E64C8 * a);

struct Unk_08023148;
EC SECTION(".ce_08022648") u32 func_08023148(Unk_08023148 * self, u32 anim);
EC u32 func_08023194(void * self, u32 anim);

// 原版 +0x38 是按字节读写的（ldrb / strb），而 Entity_080E64C8 把它写成了 u32，
// 所以这里用「同地址、u8 字段」的视图强转访问（强转零开销，字节不变）。
// 注意必须每次访问都写强转表达式，不能提出成局部指针，否则 agbcc 会少掉
// `adds r0,r4,#0 / adds r0,#0x38 / adds r6,r0,#0` 里的拷贝、位置对不上。
struct Unk_0802309C_38
{
    STRUCT_PAD(0x00, 0x38);
    /* +38 */ u8 unk_38;
};

EC void func_0802309C(Entity_080E64C8 * self, u32 anim, u32 facing)
{
    u32 anim_id = func_08023148((Unk_08023148 *)self, anim);

    if (self->anim_id != anim_id)
        self->SetAnim(anim_id);

    if (self->facing != facing)
        self->SetAnimFacing(facing);

    func_0801FE14(self, func_08023194(self, anim));

    if (anim != ((Unk_0802309C_38 *)self)->unk_38)
    {
        i32 n = (anim == 4) ? 8 : -1;

        if (n >= 0)
            func_08032118(self, n, 1);
        else
            func_0803215C(self);
    }

    ((Unk_0802309C_38 *)self)->unk_38 = anim;
}
struct Unk_0802310C_Sub
{
    /* +00 */ u8 pad_00[0x28];
    /* +28 */ i32 unk_28;
    /* +2C */ u8 pad_2C[2];
    /* +2E */ u8 unk_2E;
};

struct Unk_0802310C
{
    /* +00 */ u8 pad_00[0x34];
    /* +34 */ Unk_0802310C_Sub * unk_34;
};

EC u32 func_0802310C(Entity_080E64C8 * self)
{
    /* 既有前置声明要求 Entity_080E64C8 *；按 +34 的原始偏移取指针，字节不变。 */
    Unk_0802310C_Sub * p = ((Unk_0802310C *)self)->unk_34;
    u32 n;

    switch (p->unk_28)
    {
    default:
        return 0;

    case 0:
        return p->unk_2E;

    case 1:
        n = (p->unk_2E & 0x7F) ? 6 : 1;
        return n;

    case 2:
    case 3:
        return 1;
    }
}
// CN 0x08023148（US 0x080233B4，76 字节）
//
// 动画号查询：返回 gUnk_080F0C3C[row][idx]（u16）。
//   preg = cow->IsPregnant() ? (cow->GetDaysPregnant() != 0) : false
//   row  = preg ? 3 : cow->GetGrowthStage()
//
// gUnk_080F0C3C 是 u16[4][7] 动画号表（0x080F049C；第 3 行 = 孕期）。
// IsPregnant / GetDaysPregnant / GetGrowthStage 的直接调用在 ROM 里编译成
// `bl IsPregnant__C10BarnAnimal` 等真实 C++ 符号。

struct Unk_08023148
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ Cow * cow;
};

extern u16 gUnk_080F0C3C[4][7];

EC u32 func_08023148(Unk_08023148 * self, u32 idx)
{
    bool preg = false;

    if (self->cow->IsPregnant())
        preg = self->cow->GetDaysPregnant();

    return gUnk_080F0C3C[preg ? 3 : self->cow->GetGrowthStage()][idx];
}
/* asm 已抽到 src/code_entities/ce_08023194.s */;
// object 0x3510（CN 0x08023364，US 0x08023570，16 字节）
EC SECTION(".ce_08023304") bool sub_08023304(Entity_080E64C8 * self)
{
    return !((Animal *)self->dog)->HasBeenBrushedToday();
}

// object 0x3520（CN 0x08023374，US 0x08023580，12 字节）
EC SECTION(".ce_08023304") bool sub_08023314(Entity_080E64C8 * self)
{
    return ((Cow *)self->dog)->CanBeMilked();
}

// object 0x352C（CN 0x08023380，US 0x0802358C，12 字节）
EC SECTION(".ce_08023304") bool sub_08023320(Entity_080E64C8 * self)
{
    return ((Livestock *)self->dog)->IsSick();
}

// object 0x3538（CN 0x0802338C，US 0x08023598，48 字节）
EC SECTION(".ce_08023304") u32 sub_0802332C(Entity_080E64C8 * self)
{
    u32 ok = 0;

    if (self->location_map == 2 && !((Livestock *)self->dog)->IsSick() && !((Livestock *)self->dog)->IsUnhappy())
        ok = 1;

    return ok;
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L080235C8:\n"
    ".syntax divided\n");
// object 0x3568（CN 0x080233BC，US 0x080235C8，144 字节）
EC u32 func_080AB1C0(u32 max);
EC u32 func_0802310C(Entity_080E64C8 * self);
EC void func_0802309C(Entity_080E64C8 * self, u32 anim, u32 facing);

struct UnkP
{
    u32 a : 16;
    u32 b : 7;
    u32 c : 1;
    u32 d : 8;
};

EC SECTION(".ce_08023304") void sub_0802335C(Entity_080E64C8 * self)
{
    if (!((BarnAnimal *)self->dog)->IsPregnant())
    {
        UnkP p;
        p.a = (u16)(func_080AB1C0(120) + 0xF0);
        p.b = 0x3C;
        p.c = 0;
        p.d = 0;

        ((BarnAnimal *)self->dog)->method_0809B94C((UnkBarnAnimal2C const *)&p);

        func_0802309C(self, func_0802310C(self), self->facing);
    }

    ((Animal *)self->dog)->SubtractAffection(10);
    ((Livestock *)self->dog)->SetUnhappy();
    func_08032118(self, 0, 0);
    func_0801FE58(self, 0xA2);
}
// object 0x35F8（CN 0x0802344C，US 0x08023658，12 字节）
EC SECTION(".ce_08023304") void sub_080233EC(Entity_080E64C8 * self)
{
    ((BarnAnimal *)self->dog)->StartPregnancy();
}

// object 0x3604（CN 0x08023458，US 0x08023664，96 字节）
EC u32 func_080AB1C0(u32 max);

EC SECTION(".ce_08023304") void sub_080233F8(Entity_080E64C8 * self)
{
    if (!self->dog->HasBeenBrushedToday())
    {
        self->dog->AddAffection(1);
        self->dog->SetBrushed();
    }

    if (((Livestock *)self->dog)->IsUnhappy())
    {
        if (func_080AB1C0(100) <= 29)
            ((Livestock *)self->dog)->ResetUnhappy();
    }

    if (!((Livestock *)self->dog)->IsSick())
    {
        func_08032118(self, 1, 0);
        func_0801FE58(self, 0xA1);
    }
}

// object 0x3664（CN 0x080234B8，US 0x080236C4，32 字节）
EC SECTION(".ce_08023304") u32 sub_08023458(Entity_080E64C8 * self)
{
    func_08032118(self, 1, 0);
    func_0801FE58(self, 0xA1);

    return ((Cow *)self->dog)->ConsumeProduct();
}

// object 0x3684（CN 0x080234D8，US 0x080236E4，36 字节）
EC SECTION(".ce_08023304") void sub_08023478(Entity_080E64C8 * self)
{
    ((Livestock *)self->dog)->ResetSick();

    if (((Livestock *)self->dog)->IsUnhappy())
        ((Livestock *)self->dog)->ResetUnhappy();
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L08023708:\n"
    ".syntax divided\n");
// object 0x36A8（CN 0x080234FC，US 0x08023708，140 字节）
EC u32 func_080AB1C0(u32 max);
EC u32 func_0802310C(Entity_080E64C8 * self);
EC void func_0802309C(Entity_080E64C8 * self, u32 anim, u32 facing);

EC SECTION(".ce_08023304") void sub_0802349C(Entity_080E64C8 * self)
{
    if (!((BarnAnimal *)self->dog)->IsPregnant())
    {
        UnkP p;
        p.a = (u16)(func_080AB1C0(120) + 0xF0);
        p.b = 0x3C;
        p.c = 1;
        p.d = 0;

        ((BarnAnimal *)self->dog)->method_0809B94C((UnkBarnAnimal2C const *)&p);

        func_0802309C(self, func_0802310C(self), self->facing);
    }

    ((Animal *)self->dog)->SubtractAffection(10);
    ((Livestock *)self->dog)->SetUnhappy();
    func_08032118(self, 0, 0);
    func_0801FE58(self, 0xA2);
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x70, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x0E, 0x1C, 0x15, 0x1C, 0x60, 0x6B\n"
    ".byte 0x77, 0xF0, 0xD8, 0xFE, 0x00, 0x06, 0x00, 0x28, 0x1C, 0xD1, 0x3B, 0x2D\n"
    ".byte 0x1A, 0xD9, 0x25, 0x1C, 0x20, 0x35, 0x28, 0x78, 0xB0, 0x42, 0x03, 0xD0\n"
    ".byte 0x20, 0x1C, 0x31, 0x1C, 0x0E, 0xF0, 0xEC, 0xFC, 0x0A, 0x49, 0x00, 0x98\n"
    ".byte 0x08, 0x40, 0x3C, 0x21, 0x08, 0x43, 0x00, 0x90, 0x60, 0x6B, 0x69, 0x46\n"
    ".byte 0x77, 0xF0, 0x1C, 0xFF, 0x20, 0x1C, 0xFF, 0xF7, 0xCF, 0xFD, 0x01, 0x1C\n"
    ".byte 0x2A, 0x78, 0x20, 0x1C, 0xFF, 0xF7, 0x92, 0xFD, 0x01, 0xB0, 0x70, 0xBC\n"
    ".byte 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xFF, 0xFF\n"
    ".syntax divided\n");
// 0x080237F0（object 0x3790，20 字节）
EC SECTION(".ce_08023304") u32 func_08023584(u32 v)
{
    switch (v)
    {
    case 0:
    case 1:
        return 1;
    case 2:
        return 2;
    default:
        return 1;
    }
}

/* asm 已抽到 src/code_entities/ce_08023598.s */;
// CN 0x0802363C（US 0x080238A8，76 字节）
//
// Entity_080E6284 家族的构造（和 func_0802213C / func_080229AC 同一模板）：
//   Actor tmp(*(Actor *)actor);                 // __5ActorRC5Actor
//   func_0801FDCC(self, game_object, tmp, 0x921);
//   *(void **)((char *)self + 0x14) = vtable_unk_080E6284;
//   *(void **)((char *)self + 0x34) = actor;
//   func_08023D44(self, func_08023DB4(self), self->facing);
//
// Entity_080E64C8 / AActorEntity / GameObject 已经在 src/code_entities.cc 里定义，
// 这里只重复本函数用到的声明（与文件里的现有声明一致）。

struct Unk_0802363C
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
    STRUCT_PAD(0x18, 0x20);
    /* +20 */ u8 facing;
    STRUCT_PAD(0x21, 0x34);
    /* +34 */ void * actor;
};

struct GameObject;

EC void func_0801FDCC(void * self, GameObject * game_object, ActorLocation const & location, u32 anim_id);
EC SECTION(".ce_0802363C") u32 func_08023DB4(Entity_080E64C8 * self);
EC SECTION(".ce_0802363C") void func_08023D44(Entity_080E64C8 * self, u32 anim, u32 facing);
extern void * vtable_unk_080E6284[];

EC SECTION(".ce_0802363C") Unk_0802363C * func_0802363C(Unk_0802363C * self, GameObject * game_object, void * actor)
{
    Actor location(*(Actor *)actor);

    func_0801FDCC(self, game_object, *(ActorLocation *)&location, 0x921);

    self->vtable = vtable_unk_080E6284;
    self->actor = actor;

    func_08023D44((Entity_080E64C8 *)self,
                  func_08023DB4((Entity_080E64C8 *)self), self->facing);

    return self;
}
// object 0x3894（CN 0x080?，US 0x080238F4，84 字节）：实体析构（删除版）
EC SECTION(".ce_0802363C") void sub_08023688(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E56C4;

    AActorEntity * e = (AActorEntity *)self;
    ((Actor *)*(void **)((char *)self + 0x34))->SetLocation(e->GetLocation());

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x09, 0x04, 0x09, 0x0C, 0x0C, 0x4A\n"
    ".byte 0x00, 0x98, 0x10, 0x40, 0x08, 0x43, 0x0B, 0x49, 0x08, 0x40, 0x00, 0x90\n"
    ".byte 0x60, 0x6B, 0x69, 0x46, 0x77, 0xF0, 0x3E, 0xFE, 0x20, 0x1C, 0x00, 0xF0\n"
    ".byte 0x59, 0xFB, 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C\n"
    ".byte 0x00, 0xF0, 0x1A, 0xFB, 0x01, 0xB0, 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47\n"
    ".byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF, 0xF0, 0xB5, 0x57, 0x46\n"
    ".byte 0x4E, 0x46, 0x45, 0x46, 0xE0, 0xB4, 0xA8, 0xB0, 0x80, 0x46, 0x07, 0x68\n"
    ".byte 0x40, 0x6B, 0x81, 0x46, 0x42, 0x46, 0x92, 0x88, 0x24, 0x92, 0x02, 0x2A\n"
    ".byte 0x62, 0xD1, 0x08, 0x79, 0x00, 0x28, 0x5F, 0xD0, 0x48, 0x46, 0x77, 0xF0\n"
    ".byte 0x05, 0xFC, 0x05, 0x1C, 0x48, 0x46, 0x01, 0x21, 0x77, 0xF0, 0x30, 0xFC\n"
    ".byte 0x48, 0x46, 0x77, 0xF0, 0xFD, 0xFB, 0x04, 0x1C, 0xB3, 0x2D, 0x15, 0xD8\n"
    ".byte 0xB3, 0x2C, 0x13, 0xD9, 0x38, 0x68, 0xA2, 0x23, 0x5B, 0x00, 0xC0, 0x18\n"
    ".byte 0x01, 0x68, 0x38, 0x1C, 0xAF, 0xF0, 0xAA, 0xFC, 0x00, 0x68, 0x00, 0x28\n"
    ".byte 0x08, 0xD0, 0x48, 0x46, 0x77, 0xF0, 0xDE, 0xFB, 0x00, 0x06, 0x00, 0x28\n"
    ".byte 0x02, 0xD1, 0x48, 0x46, 0x77, 0xF0, 0x72, 0xFC, 0xEF, 0x2D, 0x17, 0xD8\n"
    ".byte 0xEF, 0x2C, 0x15, 0xD9, 0x38, 0x68, 0x84, 0x26, 0x76, 0x00, 0x80, 0x19\n"
    ".byte 0x41, 0x46, 0x0A, 0x23, 0xCA, 0x5E, 0x0E, 0x26, 0x8B, 0x5F, 0x12, 0xA9\n"
    ".byte 0x0A, 0x80, 0x4B, 0x80, 0x02, 0x68, 0x38, 0x1C, 0xAF, 0xF0, 0x8C, 0xFC\n"
    ".byte 0x00, 0x06, 0x00, 0x28, 0x02, 0xD0, 0x48, 0x46, 0x77, 0xF0, 0xB4, 0xFD\n"
    ".byte 0x43, 0x48, 0x85, 0x42, 0x1E, 0xD8, 0x84, 0x42, 0x1C, 0xD9, 0x38, 0x68\n"
    ".byte 0xA2, 0x21, 0x49, 0x00, 0x40, 0x18, 0x01, 0x68, 0x38, 0x1C, 0xAF, 0xF0\n"
    ".byte 0x77, 0xFC, 0x00, 0x68, 0x00, 0x28, 0x11, 0xD1, 0x48, 0x46, 0x77, 0xF0\n"
    ".byte 0xAB, 0xFB, 0x00, 0x06, 0x00, 0x28, 0x07, 0xD0, 0x64, 0x20, 0x87, 0xF0\n"
    ".byte 0xE7, 0xFC, 0x1D, 0x28, 0x02, 0xD8, 0x48, 0x46, 0x77, 0xF0, 0x40, 0xFC\n"
    ".byte 0x48, 0x46, 0x01, 0x21, 0x77, 0xF0, 0x6E, 0xFA, 0x39, 0x68, 0x02, 0xA8\n"
    ".byte 0x4B, 0x6B, 0x39, 0x1C, 0x24, 0x9A, 0xAF, 0xF0, 0x5F, 0xFC, 0x42, 0x46\n"
    ".byte 0x51, 0x69, 0x13, 0xA8, 0xCA, 0x68, 0x41, 0x46, 0xAF, 0xF0, 0x56, 0xFC\n"
    ".byte 0x13, 0x98, 0x14, 0x99, 0x26, 0x90, 0x27, 0x91, 0x05, 0xAC, 0x10, 0x21\n"
    ".byte 0x8A, 0x46, 0x00, 0x25, 0x11, 0x21, 0x05, 0x91, 0x11, 0x20, 0x40, 0x42\n"
    ".byte 0x60, 0x60, 0xA0, 0x60, 0xE1, 0x60, 0x0A, 0xA9, 0x02, 0xA8, 0x4C, 0xC8\n"
    ".byte 0x4C, 0xC1, 0x26, 0x98, 0x27, 0x99, 0x0D, 0x90, 0x0E, 0x91, 0x51, 0x46\n"
    ".byte 0xA1, 0x62, 0xE5, 0x62, 0x25, 0x63, 0x38, 0x68, 0x02, 0x6C, 0x38, 0x1C\n"
    ".byte 0x00, 0x21, 0xAF, 0xF0, 0x35, 0xFC, 0x06, 0x1C, 0x38, 0x68, 0x02, 0x6C\n"
    ".byte 0x38, 0x1C, 0x4A, 0x21, 0xAF, 0xF0, 0x2E, 0xFC, 0x05, 0x1C, 0x00, 0x2E\n"
    ".byte 0x0F, 0xD0, 0xB0, 0x88, 0x24, 0x9A, 0x90, 0x42, 0x0B, 0xD1, 0x71, 0x69\n"
    ".byte 0x15, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x31, 0x1C, 0xAF, 0xF0, 0x20, 0xFC\n"
    ".byte 0x05, 0xA8, 0x21, 0x1C, 0x00, 0x22, 0x87, 0xF0, 0x19, 0xFE, 0x00, 0x2D\n"
    ".byte 0x0F, 0xD0, 0xA8, 0x88, 0x24, 0x9B, 0x98, 0x42, 0x0B, 0xD1, 0x69, 0x69\n"
    ".byte 0x17, 0xAC, 0x20, 0x1C, 0xCA, 0x68, 0x29, 0x1C, 0xAF, 0xF0, 0x0E, 0xFC\n"
    ".byte 0x05, 0xA8, 0x21, 0x1C, 0x00, 0x22, 0x87, 0xF0, 0x07, 0xFE, 0x49, 0x46\n"
    ".byte 0x88, 0x6A, 0x01, 0x28, 0x00, 0xD1, 0xC1, 0xE0, 0x01, 0x28, 0x05, 0xDC\n"
    ".byte 0x00, 0x28, 0x0A, 0xD0, 0x12, 0xE2, 0x00, 0x00, 0x2B, 0x01, 0x00, 0x00\n"
    ".byte 0x02, 0x28, 0x00, 0xD1, 0x20, 0xE1, 0x03, 0x28, 0x00, 0xD1, 0x8F, 0xE1\n"
    ".byte 0x08, 0xE2, 0x2C, 0x22, 0x4A, 0x44, 0x92, 0x46, 0x4B, 0x46, 0x9C, 0x8D\n"
    ".byte 0x00, 0x2C, 0x42, 0xD0, 0x46, 0x46, 0xB5, 0x69, 0xF6, 0x69, 0x00, 0x27\n"
    ".byte 0x00, 0x2D, 0x0B, 0xDA, 0x07, 0x99, 0x0F, 0x98, 0xC1, 0x42, 0x03, 0xDA\n"
    ".byte 0x05, 0xA8, 0x87, 0xF0, 0x3B, 0xFD, 0x07, 0x99, 0x10, 0x20, 0x40, 0x42\n"
    ".byte 0x81, 0x42, 0x29, 0xDC, 0x00, 0x2D, 0x0B, 0xDD, 0x08, 0x99, 0x0F, 0x98\n"
    ".byte 0x81, 0x42, 0x04, 0xDD, 0x05, 0xA8, 0x87, 0xF0, 0x6B, 0xFD, 0x08, 0x98\n"
    ".byte 0x00, 0xE0, 0x08, 0x1C, 0x0F, 0x28, 0x1B, 0xDD, 0x00, 0x2E, 0x0B, 0xDA\n"
    ".byte 0x06, 0x99, 0x0F, 0x98, 0xC1, 0x42, 0x03, 0xDA, 0x05, 0xA8, 0x87, 0xF0\n"
    ".byte 0xE3, 0xFC, 0x06, 0x99, 0x10, 0x20, 0x40, 0x42, 0x81, 0x42, 0x0D, 0xDC\n"
    ".byte 0x00, 0x2E, 0x0C, 0xDD, 0x05, 0x99, 0x0F, 0x98, 0x81, 0x42, 0x04, 0xDD\n"
    ".byte 0x05, 0xA8, 0x87, 0xF0, 0x9B, 0xFC, 0x05, 0x98, 0x00, 0xE0, 0x08, 0x1C\n"
    ".byte 0x0F, 0x28, 0x00, 0xDC, 0x01, 0x27, 0x00, 0x2F, 0x01, 0xD0, 0x00, 0x24\n"
    ".byte 0x67, 0xE0, 0x01, 0x3C, 0x65, 0xE0, 0x40, 0x46, 0xFC, 0xF7, 0xA4, 0xFA\n"
    ".byte 0x00, 0x06, 0x00, 0x28, 0x5F, 0xD0, 0x38, 0x68, 0xA2, 0x21, 0x49, 0x00\n"
    ".byte 0x40, 0x18, 0x01, 0x68, 0x38, 0x1C, 0xAF, 0xF0, 0x9B, 0xFB, 0x80, 0x7A\n"
    ".byte 0xC0, 0x06, 0xC0, 0x0E, 0x00, 0x21, 0x06, 0x38, 0x0E, 0x28, 0x00, 0xD9\n"
    ".byte 0x01, 0x21, 0xC8, 0x00, 0x40, 0x1A, 0x40, 0x01, 0x09, 0x49, 0x45, 0x18\n"
    ".byte 0x48, 0x46, 0x77, 0xF0, 0xC9, 0xFA, 0x00, 0x06, 0x00, 0x0E, 0xC1, 0x00\n"
    ".byte 0x09, 0x1A, 0x8C, 0x00, 0x48, 0x46, 0x77, 0xF0, 0x93, 0xFC, 0x00, 0x06\n"
    ".byte 0x00, 0x28, 0x05, 0xD0, 0x20, 0x1C, 0xA8, 0x30, 0x2D, 0x18, 0x13, 0xE0\n"
    ".byte 0xD4, 0x04, 0x0F, 0x08, 0x48, 0x46, 0x77, 0xF0, 0xAF, 0xFF, 0x00, 0x06\n"
    ".byte 0x00, 0x28, 0x03, 0xD0, 0x20, 0x1C, 0x70, 0x30, 0x2D, 0x18, 0x07, 0xE0\n"
    ".byte 0x48, 0x46, 0x77, 0xF0, 0x93, 0xFF, 0xC1, 0x00, 0x09, 0x1A, 0xC9, 0x00\n"
    ".byte 0x69, 0x18, 0x0D, 0x19, 0x28, 0x1C, 0x07, 0x21, 0x87, 0xF0, 0x32, 0xFC\n"
    ".byte 0x06, 0x1C, 0xB4, 0x00, 0x2C, 0x19, 0x3C, 0x25, 0xA0, 0x78, 0x68, 0x43\n"
    ".byte 0x87, 0xF0, 0xD8, 0xFB, 0x61, 0x78, 0x69, 0x43, 0x0C, 0x18, 0x40, 0x46\n"
    ".byte 0x20, 0x30, 0x05, 0x78, 0x04, 0x20, 0x87, 0xF0, 0xCF, 0xFB, 0x01, 0x1C\n"
    ".byte 0x00, 0x29, 0x05, 0xD0, 0x03, 0x29, 0x03, 0xD0, 0x28, 0x1C, 0x87, 0xF0\n"
    ".byte 0xD5, 0xFB, 0x05, 0x1C, 0x40, 0x46, 0x31, 0x1C, 0x2A, 0x1C, 0x00, 0xF0\n"
    ".byte 0x83, 0xF9, 0x52, 0x46, 0x96, 0x70, 0x53, 0x46, 0x1C, 0x80, 0x55, 0xE1\n"
    ".byte 0x48, 0x46, 0x2C, 0x30, 0x25, 0x90, 0x49, 0x46, 0x89, 0x8D, 0x8A, 0x46\n"
    ".byte 0x00, 0x29, 0x02, 0xD0, 0x01, 0x22, 0x52, 0x42, 0x92, 0x44, 0x4B, 0x46\n"
    ".byte 0xD9, 0x6A, 0x48, 0x02, 0x45, 0x0E, 0x00, 0x2D, 0x00, 0xD0, 0x01, 0x3D\n"
    ".byte 0x25, 0x98, 0xC4, 0x78, 0x00, 0x2C, 0x00, 0xD0, 0x01, 0x3C, 0x52, 0x46\n"
    ".byte 0x00, 0x2A, 0x40, 0xD0, 0x08, 0x02, 0x00, 0x28, 0x07, 0xDA, 0x38, 0x68\n"
    ".byte 0x02, 0x6C, 0x38, 0x1C, 0x2D, 0x21, 0xAF, 0xF0, 0x1F, 0xFB, 0x01, 0x1C\n"
    ".byte 0x00, 0xE0, 0x31, 0x1C, 0x00, 0x29, 0x32, 0xD0, 0x88, 0x88, 0x24, 0x9B\n"
    ".byte 0x98, 0x42, 0x2E, 0xD1, 0x00, 0x2C, 0x1F, 0xD1, 0x47, 0x46, 0x0A, 0x20\n"
    ".byte 0x3E, 0x5E, 0x0E, 0x22, 0xBC, 0x5E, 0x0A, 0x23, 0xCA, 0x5E, 0x0E, 0x27\n"
    ".byte 0xCB, 0x5F, 0x01, 0x27, 0x00, 0x2D, 0x00, 0xD0, 0x06, 0x27, 0x40, 0x46\n"
    ".byte 0x20, 0x30, 0x00, 0x78, 0x05, 0xA9, 0x00, 0x91, 0x01, 0x90, 0x30, 0x1C\n"
    ".byte 0x21, 0x1C, 0x87, 0xF0, 0xDF, 0xFE, 0x02, 0x1C, 0x40, 0x46, 0x39, 0x1C\n"
    ".byte 0x00, 0xF0, 0x34, 0xF9, 0x1E, 0x20, 0x87, 0xF0, 0x6F, 0xFB, 0x44, 0x1C\n"
    ".byte 0x53, 0x46, 0x25, 0x9A, 0x13, 0x80, 0x7F, 0x20, 0x05, 0x40, 0x91, 0x78\n"
    ".byte 0x80, 0x20, 0x40, 0x42, 0x08, 0x40, 0x28, 0x43, 0x90, 0x70, 0xD4, 0x70\n"
    ".byte 0xFA, 0xE0, 0x05, 0x49, 0x19, 0x98, 0x08, 0x40, 0xB4, 0x21, 0x08, 0x43\n"
    ".byte 0x03, 0x49, 0x08, 0x40, 0x19, 0x90, 0x19, 0xA9, 0x63, 0xE0, 0x00, 0x00\n"
    ".byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF, 0x4C, 0x46, 0x2C, 0x34\n"
    ".byte 0x4F, 0x46, 0xBD, 0x8D, 0x00, 0x2D, 0x00, 0xD0, 0x01, 0x3D, 0x62, 0x88\n"
    ".byte 0x00, 0x2A, 0x00, 0xD0, 0x01, 0x3A, 0x00, 0x2D, 0x48, 0xD0, 0x00, 0x2E\n"
    ".byte 0x46, 0xD0, 0xB0, 0x88, 0x24, 0x99, 0x88, 0x42, 0x42, 0xD1, 0x47, 0x46\n"
    ".byte 0x0A, 0x20, 0x3B, 0x5E, 0x0E, 0x20, 0x39, 0x5E, 0x0A, 0x20, 0x37, 0x5E\n"
    ".byte 0xBA, 0x46, 0x0E, 0x27, 0xF6, 0x5F, 0x57, 0x46, 0xF8, 0x1A, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x05, 0xDC, 0x70, 0x1A, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x2B, 0xDD, 0x00, 0x2A, 0x0F, 0xD0\n"
    ".byte 0x04, 0x27, 0xE0, 0x5F, 0xC0, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42\n"
    ".byte 0x0F, 0x28, 0x1E, 0xDC, 0x06, 0x27, 0xE0, 0x5F, 0x40, 0x1A, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x16, 0xDC, 0x40, 0x46, 0x20, 0x30\n"
    ".byte 0x00, 0x78, 0x05, 0xAA, 0x00, 0x92, 0x01, 0x90, 0x18, 0x1C, 0x52, 0x46\n"
    ".byte 0x33, 0x1C, 0x87, 0xF0, 0x67, 0xFD, 0x02, 0x1C, 0x40, 0x46, 0x01, 0x21\n"
    ".byte 0x00, 0xF0, 0xC8, 0xF8, 0x1E, 0x20, 0x87, 0xF0, 0x03, 0xFB, 0x42, 0x1C\n"
    ".byte 0x53, 0x46, 0xA3, 0x80, 0xE6, 0x80, 0x25, 0x80, 0x62, 0x80, 0x95, 0xE0\n"
    ".byte 0x0B, 0x49, 0x1A, 0x98, 0x08, 0x40, 0xB4, 0x21, 0x08, 0x43, 0x0A, 0x49\n"
    ".byte 0x08, 0x40, 0x1A, 0x90, 0x1A, 0xA9, 0x48, 0x46, 0x77, 0xF0, 0xCC, 0xFB\n"
    ".byte 0x40, 0x46, 0x00, 0xF0, 0xE7, 0xF8, 0x01, 0x1C, 0x40, 0x46, 0x20, 0x30\n"
    ".byte 0x02, 0x78, 0x40, 0x46, 0x00, 0xF0, 0xA8, 0xF8, 0x7E, 0xE0, 0x00, 0x00\n"
    ".byte 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF, 0x00, 0xFF, 0x4E, 0x46, 0x2C, 0x36\n"
    ".byte 0x40, 0x46, 0x20, 0x30, 0x01, 0x78, 0x47, 0x46, 0x0A, 0x22, 0xBC, 0x5E\n"
    ".byte 0x0E, 0x23, 0xFD, 0x5E, 0x07, 0x1C, 0x24, 0x98, 0x25, 0x28, 0x21, 0xD1\n"
    ".byte 0x00, 0x29, 0x1F, 0xD1, 0x1B, 0xA8, 0xE9, 0xF7, 0x09, 0xF9, 0x1B, 0x98\n"
    ".byte 0x1C, 0x90, 0x1C, 0xA8, 0x02, 0x22, 0x81, 0x5E, 0x28, 0x1C, 0x08, 0x38\n"
    ".byte 0x08, 0x1A, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x07, 0x28, 0x3F, 0xDC\n"
    ".byte 0x1D, 0xA8, 0xE5, 0xF7, 0x4F, 0xFF, 0x1D, 0x98, 0x1E, 0x90, 0x1E, 0xA8\n"
    ".byte 0x00, 0x23, 0xC2, 0x5E, 0x02, 0x21, 0x43, 0x5E, 0x10, 0x33, 0x40, 0x46\n"
    ".byte 0x02, 0x21, 0xFB, 0xF7, 0xD7, 0xFF, 0x2F, 0xE0, 0x24, 0x9A, 0x02, 0x2A\n"
    ".byte 0x2C, 0xD1, 0x01, 0x29, 0x2A, 0xD1, 0x1F, 0xA8, 0xE5, 0xF7, 0x3A, 0xFF\n"
    ".byte 0x1F, 0x98, 0x20, 0x90, 0x20, 0xA8, 0x01, 0x1C, 0x00, 0x23, 0xC8, 0x5E\n"
    ".byte 0x00, 0x1B, 0x00, 0x28, 0x00, 0xDA, 0x40, 0x42, 0x0F, 0x28, 0x1B, 0xDC\n"
    ".byte 0x02, 0x20, 0x09, 0x5E, 0x28, 0x1C, 0x08, 0x30, 0x08, 0x1A, 0x00, 0x28\n"
    ".byte 0x00, 0xDA, 0x40, 0x42, 0x07, 0x28, 0x11, 0xDC, 0x21, 0xA8, 0xE9, 0xF7\n"
    ".byte 0xCB, 0xF8, 0x21, 0x99, 0x22, 0xA8, 0x01, 0x60, 0x00, 0x21, 0x42, 0x5E\n"
    ".byte 0x02, 0x21, 0x43, 0x5E, 0x20, 0x3B, 0x40, 0x46, 0x25, 0x21, 0xFB, 0xF7\n"
    ".byte 0xA9, 0xFF, 0x48, 0x46, 0x77, 0xF0, 0xC0, 0xF9, 0x30, 0x88, 0x00, 0x28\n"
    ".byte 0x02, 0xD0, 0x01, 0x38, 0x30, 0x80, 0x13, 0xE0, 0x11, 0x4A, 0x23, 0xA9\n"
    ".byte 0x08, 0x68, 0x10, 0x40, 0xB4, 0x22, 0x10, 0x43, 0x0F, 0x4A, 0x10, 0x40\n"
    ".byte 0x08, 0x60, 0x48, 0x46, 0x77, 0xF0, 0x4A, 0xFB, 0x40, 0x46, 0x00, 0xF0\n"
    ".byte 0x65, 0xF8, 0x01, 0x1C, 0x3A, 0x78, 0x40, 0x46, 0x00, 0xF0, 0x28, 0xF8\n"
    ".byte 0x40, 0x46, 0x05, 0xA9, 0xFC, 0xF7, 0x04, 0xF9, 0x41, 0x46, 0x30, 0x31\n"
    ".byte 0x00, 0x20, 0x08, 0x70, 0x42, 0x46, 0x90, 0x8C, 0x00, 0x28, 0x07, 0xD0\n"
    ".byte 0x01, 0x38, 0x90, 0x84, 0x07, 0xE0, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF\n"
    ".byte 0xFF, 0xFF, 0x00, 0xFF, 0x43, 0x46, 0xD8, 0x8C, 0x98, 0x84, 0x46, 0x46\n"
    ".byte 0x32, 0x69, 0x00, 0x2A, 0x04, 0xD0, 0x50, 0x68, 0xC1, 0x68, 0x10, 0x1C\n"
    ".byte 0xAF, 0xF0, 0xCA, 0xF9, 0x28, 0xB0, 0x38, 0xBC, 0x98, 0x46, 0xA1, 0x46\n"
    ".byte 0xAA, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47\n"
    ".syntax divided\n");
// 干净版 0x08023D44（110 字节，逐字节 MATCH；钉桩版见 ..\/f_08023D44.cc）
//
// Entity_080E6554 / Entity_080E64C8 在本文件前面已有定义，这里不再重复。
// 与 src/code_entities.cc 中已有的声明完全一致
EC void func_0801FE14(AActorEntity * a, u32 v);
EC void func_08032118(Entity_080E64C8 * a, u32 v, u32 flag);
EC void func_0803215C(Entity_080E64C8 * a);
EC SECTION(".ce_0802363C") u32 func_08023DF0(void * self, u32 arg);

EC u32 func_08023E50(void * self, u32 anim);

// 原版 +0x38 是按字节读写的（ldrb / strb），而 Entity_080E64C8 把它写成了 u32，
// 所以这里用「同地址、u8 字段」的视图强转访问（强转零开销，字节不变）。
// 注意必须每次访问都写强转表达式，不能提出成局部指针，否则 agbcc 会少掉
// `adds r0,r4,#0 / adds r0,#0x38 / adds r6,r0,#0` 里的拷贝、位置对不上。
struct Unk_08023D44_38
{
    STRUCT_PAD(0x00, 0x38);
    /* +38 */ u8 unk_38;
};

EC void func_08023D44(Entity_080E64C8 * self, u32 anim, u32 facing)
{
    u32 anim_id = func_08023DF0(self, anim);

    if (self->anim_id != anim_id)
        self->SetAnim(anim_id);

    if (self->facing != facing)
        self->SetAnimFacing(facing);

    func_0801FE14(self, func_08023E50(self, anim));

    if (anim != ((Unk_08023D44_38 *)self)->unk_38)
    {
        i32 n = (anim == 4) ? 8 : -1;

        if (n >= 0)
            func_08032118(self, n, 1);
        else
            func_0803215C(self);
    }

    ((Unk_08023D44_38 *)self)->unk_38 = anim;
}
struct Unk_08023DB4_Sub
{
    /* +00 */ u8 pad_00[0x28];
    /* +28 */ i32 unk_28;
    /* +2C */ u8 pad_2C[2];
    /* +2E */ u8 unk_2E;
};

struct Unk_08023DB4
{
    /* +00 */ u8 pad_00[0x34];
    /* +34 */ Unk_08023DB4_Sub * unk_34;
};

EC u32 func_08023DB4(Entity_080E64C8 * self)
{
    /* 既有前置声明要求 Entity_080E64C8 *；按 +34 的原始偏移取指针，字节不变。 */
    Unk_08023DB4_Sub * p = ((Unk_08023DB4 *)self)->unk_34;
    u32 n;

    switch (p->unk_28)
    {
    default:
        return 0;

    case 0:
        return p->unk_2E;

    case 1:
        n = (p->unk_2E & 0x7F) ? 6 : 1;
        return n;

    case 2:
    case 3:
        return 1;
    }
}
struct Unk_08023DF0
{
    /* +00 */ STRUCT_PAD(0x00, 0x34);
    /* +34 */ void * animal; // BarnAnimal * / Sheep *
};

extern u16 const gUnk_080F0E34[];

EC u32 func_08023DF0(void * self, u32 arg)
{
    Unk_08023DF0 * p = (Unk_08023DF0 *)self;
    bool pregnant = false;

    if (((BarnAnimal *)p->animal)->IsPregnant())
        pregnant = ((BarnAnimal *)p->animal)->GetDaysPregnant() != 0;

    u16 const * table = gUnk_080F0E34;
    u32 col = arg * 2;
    u32 n;

    if (pregnant)
        n = col + 0x2A;
    else if (((Sheep *)p->animal)->IsSheared())
        n = col + 0x1C;
    else
        n = col + ((Sheep *)p->animal)->GetGrowthStage() * 14;

    return *(u16 const *)((char const *)table + n);
}
/* asm 已抽到 src/code_entities/ce_08023E50.s */;
// object 0x41C4（US 0x08024224，16 字节）
EC SECTION(".ce_08023FB8") bool sub_08023FB8(Entity_080E64C8 * self)
{
    return !((Animal *)self->dog)->HasBeenBrushedToday();
}

// object 0x41D4（US 0x08024234，12 字节）
EC SECTION(".ce_08023FB8") bool sub_08023FC8(Entity_080E64C8 * self)
{
    return ((Sheep *)self->dog)->CanBeSheared();
}

// object 0x41E0（US 0x08024240，12 字节）
EC SECTION(".ce_08023FB8") bool sub_08023FD4(Entity_080E64C8 * self)
{
    return ((Livestock *)self->dog)->IsSick();
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x30, 0xB5, 0x04, 0x1C, 0x00, 0x25, 0xA0, 0x88, 0x02, 0x28, 0x0C, 0xD1\n"
    ".byte 0x60, 0x6B, 0x76, 0xF0, 0xA9, 0xFF, 0x00, 0x06, 0x00, 0x28, 0x06, 0xD1\n"
    ".byte 0x60, 0x6B, 0x76, 0xF0, 0x9F, 0xFF, 0x00, 0x06, 0x00, 0x28, 0x00, 0xD1\n"
    ".byte 0x01, 0x25, 0x28, 0x1C, 0x30, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00\n"
    ".byte 0x10, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x60, 0x6B, 0x77, 0xF0, 0x66, 0xF9\n"
    ".byte 0x00, 0x06, 0x00, 0x28, 0x21, 0xD1, 0x78, 0x20, 0x87, 0xF0, 0xCC, 0xF8\n"
    ".byte 0xF0, 0x30, 0x00, 0x04, 0x00, 0x0C, 0x18, 0x4A, 0x00, 0x99, 0x11, 0x40\n"
    ".byte 0x01, 0x43, 0x17, 0x48, 0x01, 0x40, 0xF0, 0x20, 0x80, 0x03, 0x01, 0x43\n"
    ".byte 0x15, 0x48, 0x01, 0x40, 0x15, 0x48, 0x01, 0x40, 0x00, 0x91, 0x60, 0x6B\n"
    ".byte 0x69, 0x46, 0x77, 0xF0, 0x99, 0xF9, 0x20, 0x1C, 0xFF, 0xF7, 0xAE, 0xFE\n"
    ".byte 0x01, 0x1C, 0x20, 0x1C, 0x20, 0x30, 0x02, 0x78, 0x20, 0x1C, 0xFF, 0xF7\n"
    ".byte 0x6F, 0xFE, 0x60, 0x6B, 0x0A, 0x21, 0x76, 0xF0, 0x53, 0xFE, 0x60, 0x6B\n"
    ".byte 0x76, 0xF0, 0xFE, 0xFF, 0x20, 0x1C, 0x00, 0x21, 0x00, 0x22, 0x0E, 0xF0\n"
    ".byte 0x4D, 0xF8, 0x20, 0x1C, 0xA4, 0x21, 0xFB, 0xF7, 0xE9, 0xFE, 0x01, 0xB0\n"
    ".byte 0x10, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF\n"
    ".byte 0xFF, 0xFF, 0x80, 0xFF, 0xFF, 0xFF, 0x7F, 0xFF, 0xFF, 0xFF, 0xFF, 0x00\n"
    ".L0802430C:\n"
    ".syntax divided\n");
// object 0x42AC（US 0x0802430C，12 字节）
EC SECTION(".ce_08023FB8") void sub_080240A0(Entity_080E64C8 * self)
{
    ((BarnAnimal *)self->dog)->StartPregnancy();
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L08024318:\n"
    ".syntax divided\n");
// object 0x42B8（US 0x08024318，94 字节）
EC u32 func_080AB1C0(u32 max);

EC SECTION(".ce_08023FB8") void sub_080240AC(Entity_080E64C8 * self)
{
    if (!self->dog->HasBeenBrushedToday())
    {
        self->dog->AddAffection(1);
        self->dog->SetBrushed();
    }

    if (((Livestock *)self->dog)->IsUnhappy())
    {
        if (func_080AB1C0(100) <= 29)
            ((Livestock *)self->dog)->ResetUnhappy();
    }

    if (!((Livestock *)self->dog)->IsSick())
    {
        func_08032118(self, 1, 0);
        func_0801FE58(self, 0xA3);
    }
}

// object 0x4318（US 0x08024378，64 字节）
EC u32 func_08023DF0(void * self, u32 arg);

EC SECTION(".ce_08023FB8") u32 sub_0802410C(Entity_080E64C8 * self)
{
    func_08032118(self, 1, 0);
    func_0801FE58(self, 0xA3);

    u32 product = ((Sheep *)self->dog)->ConsumeProduct();
    u32 anim = func_08023DF0(self, *(u8 *)((char *)self + 0x38));

    if (*(u16 *)((char *)self + 0x22) != anim)
        self->SetAnim(anim);

    return product;
}

// object 0x4358（US 0x080243B8，34 字节）
EC SECTION(".ce_08023FB8") void sub_0802414C(Entity_080E64C8 * self)
{
    ((Livestock *)self->dog)->ResetSick();

    if (((Livestock *)self->dog)->IsUnhappy())
        ((Livestock *)self->dog)->ResetUnhappy();
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L080243DC:\n"
    ".syntax divided\n");
// object 0x437C（CN 0x080235D0，US 0x080243DC，140 字节）
EC u32 func_080AB1C0(u32 max);
EC u32 func_08023DB4(Entity_080E64C8 * self);
EC void func_08023D44(Entity_080E64C8 * self, u32 anim, u32 facing);

EC SECTION(".ce_08023FB8") void sub_08024170(Entity_080E64C8 * self)
{
    if (!((BarnAnimal *)self->dog)->IsPregnant())
    {
        UnkP p;
        p.a = (u16)(func_080AB1C0(120) + 0xF0);
        p.b = 0x3C;
        p.c = 1;
        p.d = 0;

        ((BarnAnimal *)self->dog)->method_0809B94C((UnkBarnAnimal2C const *)&p);

        func_08023D44(self, func_08023DB4(self), self->facing);
    }

    ((Animal *)self->dog)->SubtractAffection(10);
    ((Livestock *)self->dog)->SetUnhappy();
    func_08032118(self, 0, 0);
    func_0801FE58(self, 0xA4);
}
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0x70, 0xB5, 0x81, 0xB0, 0x04, 0x1C, 0x0E, 0x1C, 0x15, 0x1C, 0x60, 0x6B\n"
    ".byte 0x77, 0xF0, 0x6E, 0xF8, 0x00, 0x06, 0x00, 0x28, 0x1C, 0xD1, 0x3B, 0x2D\n"
    ".byte 0x1A, 0xD9, 0x25, 0x1C, 0x20, 0x35, 0x28, 0x78, 0xB0, 0x42, 0x03, 0xD0\n"
    ".byte 0x20, 0x1C, 0x31, 0x1C, 0x0D, 0xF0, 0x82, 0xFE, 0x0A, 0x49, 0x00, 0x98\n"
    ".byte 0x08, 0x40, 0x3C, 0x21, 0x08, 0x43, 0x00, 0x90, 0x60, 0x6B, 0x69, 0x46\n"
    ".byte 0x77, 0xF0, 0xB2, 0xF8, 0x20, 0x1C, 0xFF, 0xF7, 0xB9, 0xFD, 0x01, 0x1C\n"
    ".byte 0x2A, 0x78, 0x20, 0x1C, 0xFF, 0xF7, 0x7C, 0xFD, 0x01, 0xB0, 0x70, 0xBC\n"
    ".byte 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xFF, 0xFF\n"
    ".syntax divided\n");
// 0x080244C4（object 0x4464，20 字节）
EC SECTION(".ce_08023FB8") u32 func_08024258(u32 v)
{
    switch (v)
    {
    case 0:
        return 1;
    case 1:
        return 2;
    default:
        return 1;
    }
}

// 0x080244D8（object 0x4478，20 字节）
EC SECTION(".ce_08023FB8") u32 func_0802426C(u32 v)
{
    switch (v)
    {
    case 0:
        return 10;

    case 1:
        return 13;

    default:
        return 10;
    }
}

// 块尾冻结字节（.L080244EC 起）
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L080244EC:\n"
    ".byte 0x70, 0xB5, 0x46, 0x46\n"
    ".byte 0x40, 0xB4, 0x84, 0xB0, 0x05, 0x1C, 0x68, 0x6B, 0x77, 0xF0, 0x42, 0xFB, 0x06, 0x1C, 0x8C, 0x20\n"
    ".byte 0xDC, 0xF7, 0x9E, 0xF9, 0x80, 0x46, 0x30, 0x1C, 0xFF, 0xF7, 0xDC, 0xFF, 0x04, 0x1C, 0x30, 0x1C\n"
    ".byte 0xFF, 0xF7, 0xE2, 0xFF, 0x00, 0x94, 0x01, 0x90, 0x00, 0x26, 0x02, 0x96, 0x03, 0xA8, 0x06, 0x70\n"
    ".byte 0x40, 0x46, 0x29, 0x1C, 0x04, 0x22, 0x0B, 0x23, 0x0D, 0xF0, 0xC8, 0xFF, 0x04, 0x1C, 0xA0, 0x46\n"
    ".byte 0x38, 0x35, 0x28, 0x78, 0x04, 0x28, 0x15, 0xD1, 0x20, 0x1C, 0x70, 0x30, 0x08, 0x21, 0x3A, 0xF0\n"
    ".byte 0x67, 0xF9, 0x20, 0x1C, 0x84, 0x30, 0x01, 0x21, 0x01, 0x70, 0x02, 0x30, 0x06, 0x70, 0x01, 0x30\n"
    ".byte 0x01, 0x70, 0x22, 0x1C, 0x8A, 0x32, 0x02, 0x23, 0x11, 0x78, 0x04, 0x20, 0x40, 0x42, 0x08, 0x40\n"
    ".byte 0x18, 0x43, 0x10, 0x70, 0x40, 0x46, 0x04, 0xB0, 0x08, 0xBC, 0x98, 0x46, 0x70, 0xBC, 0x02, 0xBC\n"
    ".byte 0x08, 0x47, 0x00, 0x00, 0xCB, 0x1F, 0x03, 0x80, 0x13, 0x1F, 0x43, 0x80, 0x07, 0x31, 0x81, 0x80\n"
    ".byte 0x05, 0x32, 0xC2, 0x80, 0x70, 0x47, 0x00, 0x00, 0xCB, 0x1F, 0x03, 0x80, 0x13, 0x1F, 0x43, 0x80\n"
    ".byte 0x07, 0x31, 0x81, 0x80, 0x05, 0x32, 0xC2, 0x80, 0x70, 0x47, 0x00, 0x00, 0x00, 0xB5, 0x02, 0x1C\n"
    ".byte 0x11, 0x1C, 0x30, 0x31, 0x00, 0x20, 0x08, 0x70, 0x90, 0x8C, 0x00, 0x28, 0x01, 0xD0, 0x01, 0x38\n"
    ".byte 0x00, 0xE0, 0xD0, 0x8C, 0x90, 0x84, 0x12, 0x69, 0x00, 0x2A, 0x04, 0xD0, 0x50, 0x68, 0xC1, 0x68\n"
    ".byte 0x10, 0x1C, 0xAE, 0xF0, 0xB7, 0xFE, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xCB, 0x1F, 0x03, 0x80\n"
    ".byte 0x13, 0x1C, 0x09, 0x3B, 0x43, 0x80, 0x07, 0x31, 0x81, 0x80, 0x05, 0x32, 0xC2, 0x80, 0x70, 0x47\n"
    ".syntax divided\n");

// 0x08024374 (0xDC) —— 干净版（逐字节 MATCH，见钉桩版 ../f_08024374.cc）
//
// 工具 id（0x32..0x45）→ 等级。20 个 case 稠密，agbcc 生成 Thumb `mov pc` 跳转表；
// 表项的绝对地址由链接器填写，所以干净版不需要任何钉桩。
// 0x44 是随机分支：rand()%1000/10 取 u8 后 <=4 → 18，否则 17。
//
// rand 的声明：文件里没有，这里补一个（与 libc 的 int rand(void) 一致）。
// 返回值只看 r0（收尾 `pop {r1}; bx r1` 保住 r0），所以是 u32 标量返回。


EC int rand(void);

EC SECTION(".ce_08023FB8") u32 func_08024374(u32 id)
{
    switch (id)
    {
    case 0x32:
        return 0;
    case 0x33:
        return 1;
    case 0x34:
        return 2;
    case 0x35:
        return 3;
    case 0x36:
        return 4;
    case 0x37:
        return 5;
    case 0x38:
        return 6;
    case 0x39:
        return 7;
    case 0x3A:
        return 8;
    case 0x3B:
        return 9;
    case 0x3C:
        return 10;
    case 0x3D:
        return 11;
    case 0x3E:
        return 12;
    case 0x3F:
        return 13;
    case 0x40:
        return 14;
    case 0x41:
        return 20;
    case 0x42:
        return 15;
    case 0x43:
        return 16;
    case 0x44:
        if ((u8)(rand() % 1000 / 10) <= 4)
            return 18;
        return 17;
    case 0x45:
        return 19;
    }

    return 21;
}
// 0x080246BC（object 0x465C，104 字节）：工具等级 → 需求等级
// Tool 由 item.hh 提供（本文件因 held_item.hh 而间接引入）。
EC SECTION(".ce_08023FB8") u32 func_08024450(u32 level, Tool * tool)
{
    u32 need;

    switch (tool->GetId())
    {
    case 0x20:
        need = 0;
        break;
    case 0x21:
        need = 1;
        break;
    case 0x22:
        need = 2;
        break;
    case 0x23:
        need = 3;
        break;
    case 0x24:
        need = 4;
        break;
    case 0x25:
        need = 5;
        break;
    case 0x26:
        need = 5;
        break;
    case 0x27:
        need = 6;
        break;
    default:
        return level;
    }

    if (need > level)
        level = need;

    return level;
}

/* asm 已抽到 src/code_entities/ce_080244B8.s */;
// 0x08024708（0x10C 字节）：RucksackItem 持有者的初始化（构造函数体）
//
//   func_08024708(self, game_object, farmer)
//   {
//       基类构造(self, game_object, farmer);
//       self->vtable = &0x080E5A98;          // +0x14
//       self->unk_34 = farmer;               // +0x34
//       self->unk_38 = farmer + 0x1BD8;      // +0x38
//       self->unk_3C..0x44 = 0 / 0x0F;       // +0x3C 一小组 u8 + u16
//       self->unk_60 = ...;                  // +0x60 起是 RucksackItem 子对象
//       ...
//       func_0802C070(self);
//       anim = func_0802CEEC((AActorEntity *)self);
//       if (self->anim_id != anim) self->SetAnim(anim);
//       return self;
//   }
//
// 实现要点（都是逐字节匹配的关键，别改）：
//  * +0x88 起的 8 个字段必须经过一个**显式局部结构指针**访问：这样基址停在
//    self+0x88，后续走 [r0,#4]..[r0,#24] 立即数位移。写成 self->unk_8C = 0
//    这种直接字段访问，agbcc 会改成 adds 递增链（多 7 条指令）。
//  * +0x88 块的形状还顺带决定了 r5/r6 的分配：把这段换回字段访问，
//    0x60 子对象的基址指针就会落到 r5 而不是 r6，整段寄存器轮换一格。
//  * RucksackItem 的默认构造在 ROM 里是一条 bl __12RucksackItem，
//    写成 sub->unk_08 = RucksackItem() 会改变寄存器分配，所以用 asm 别名调用。
//  * 返回类型 u32（既有声明），不能写指针。



struct Unk_08024708_Sub
{
    /* +00 */ u32 unk_00;
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x08);
    /* +08 */ RucksackItem unk_08;
    /* +0C */ u8 unk_0C;
    /* +0D */ u8 unk_0D;
    STRUCT_PAD(0x0E, 0x10);
    /* +10 */ u32 unk_10;
    /* +14 */ u8 unk_14;
};

struct Unk_08024708_Tail
{
    /* +00 */ u8 f00;
    /* +01 */ u8 f01;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u32 f04;
    /* +08 */ u32 f08;
    /* +0C */ u32 f0C;
    /* +10 */ u32 f10;
    /* +14 */ u32 f14;
    /* +18 */ u32 f18;
};

struct Unk_08024708_Self
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
    STRUCT_PAD(0x18, 0x22);
    /* +22 */ u16 anim_id;
    STRUCT_PAD(0x24, 0x34);
    /* +34 */ u32 unk_34;
    /* +38 */ u32 unk_38;
    /* +3C */ u8 unk_3C;
    /* +3D */ u8 unk_3D;
    /* +3E */ u8 unk_3E;
    /* +3F */ u8 unk_3F;
    /* +40 */ u8 unk_40;
    /* +41 */ u8 unk_41;
    /* +42 */ u8 unk_42;
    STRUCT_PAD(0x43, 0x44);
    /* +44 */ u16 unk_44;
    STRUCT_PAD(0x46, 0x60);
    /* +60 */ Unk_08024708_Sub unk_60;
    /* +78 */ u8 unk_78;
    /* +79 */ u8 unk_79;
    /* +7A */ u8 unk_7A;
    STRUCT_PAD(0x7B, 0x7C);
    /* +7C */ u16 unk_7C;
    STRUCT_PAD(0x7E, 0x80);
    /* +80 */ u32 unk_80;
    STRUCT_PAD(0x84, 0x88);
    /* +88 */ Unk_08024708_Tail unk_Tail;
    /* +A4 */ u8 unk_A4;
    STRUCT_PAD(0xA5, 0xA6);
    /* +A6 */ u16 unk_A6;
    /* +A8 */ u32 unk_A8;
    /* +AC */ u32 unk_AC;
    /* +B0 */ u8 unk_B0;
    /* +B1 */ u8 unk_B1;
    /* +B2 */ u8 unk_B2;
    /* +B3 */ u8 unk_B3;
    /* +B4 */ u8 unk_B4;
    STRUCT_PAD(0xB5, 0xC0);
    /* +C0 */ u8 unk_C0;
    /* +C1 */ u8 unk_C1;
    /* +C2 */ u8 unk_C2;
    /* +C3 */ u8 unk_C3;
    /* +C4 */ u8 unk_C4;
    /* +C5 */ u8 unk_C5;
};

EC SECTION(".ce_0802B680") void * func_0802B69C(void * self, GameObject * game_object, u32 arg);
EC u32 func_0802CEEC(AActorEntity * self);
EC SECTION(".ce_0802C070") void func_0802C070(void * self);
EC void c_RucksackItem_ctor(void * p) asm("__12RucksackItem");

EC SECTION(".ce_08024708") u32 func_08024708(u32 a, u32 b, u32 c)
{
    Unk_08024708_Self * self = (Unk_08024708_Self *)a;

    func_0802B69C(self, (GameObject *)b, c);

    self->vtable = (void *)0x080E5A98;
    self->unk_34 = c;
    self->unk_38 = c + 0x1BD8;

    Unk_08024708_Sub * sub;

    self->unk_3C = 0;
    self->unk_3D = 0;
    self->unk_3E = 0;
    self->unk_3F = 0x0F;
    self->unk_40 = 0;
    self->unk_41 = 0;
    self->unk_42 = 0;
    self->unk_44 = 0;

    sub = &self->unk_60;

    sub->unk_00 = 0x080F06E0;
    sub->unk_04 = 0;
    c_RucksackItem_ctor(&sub->unk_08);
    sub->unk_0C = 0;
    sub->unk_0D = 0;
    sub->unk_10 = 59;
    sub->unk_14 = 0;

    self->unk_78 = 0;
    self->unk_79 = 0;
    self->unk_7A = 0;
    self->unk_7C = 0xFFFF;
    self->unk_80 = 0;

    Unk_08024708_Tail * tail = &self->unk_Tail;

    tail->f00 = 0;
    tail->f01 = 0;
    tail->f04 = 0;
    tail->f08 = 0;
    tail->f0C = 0;
    tail->f10 = 0;
    tail->f14 = 0;
    tail->f18 = 0;

    self->unk_A4 = 1;
    self->unk_A6 = 0;
    self->unk_A8 = 0xFFFFFFFF;
    self->unk_AC = 0xFFFFFFFF;
    self->unk_B0 = 0;
    self->unk_B1 = 0;
    self->unk_B2 = 100;
    self->unk_B3 = 0;
    self->unk_B4 = 0;

    self->unk_C0 = 0;
    self->unk_C1 = 0;
    self->unk_C2 = 0;
    self->unk_C3 = 0;
    self->unk_C4 = 0;
    self->unk_C5 = 0;

    func_0802C070(self);

    u16 v = (u16)func_0802CEEC((AActorEntity *)self);

    if (self->anim_id != v)
        ((AActorEntity *)self)->SetAnim(v);

    return (u32)self;
}
// 0x08024814（0x11C）—— 干净版（钉桩版见 ../f_08024814.cc）
//
// 某实体类的 deleting destructor：
//   vtable = vtable_unk_080E6658;  func_0800EB14(self->unk_38, AActorEntity::GetLocation(self));
//   switch (held_item.kind) { 6 case }        // case 0/5 直接落尾声
//   vtable = __vt_7AEntity;  if (self->unk_10) self->unk_10->unk_04->unk_08(self->unk_10, 3);
//   if (flags & 1) operator delete(self);
//
// 形状要点：
//   * case KIND_2 必须写成**两次赋值**（先把 self->unk_34 装进 actor，再对 actor 加常量）。
//     合成一条 `actor = (Actor *)(self->unk_34 + 0x1C70);` 会让基址落 r0、常量落 r1，
//     并把 case KIND_4 的常量也一起挤到 r1（+0xAC / +0xE8 各 3 条错位）。
//   * switch 的块布局是 case 1、2、3(公共尾巴)、4 —— 与 ROM 地址顺序一致。
//   * 0x1CCC / 0x1C70 走字面池，0x410 / 0x1CA0 走 movs+lsls（常量可写成的 imm8<<shift）。

struct Unk_08024814_Sub08
{
    STRUCT_PAD(0x00, 0x08);
    /* +08 */ void (*unk_08)(void * self, u32 arg);
};

struct Unk_08024814_Obj10
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ Unk_08024814_Sub08 * unk_04;
};

struct Unk_08024814_Self
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ Unk_08024814_Obj10 * unk_10;
    /* +14 */ void * unk_14;
    STRUCT_PAD(0x18, 0x34);
    /* +34 */ u8 * unk_34;
    /* +38 */ u8 * unk_38;
};

EC u32 vtable_unk_080E6658[];
EC u32 vtbl_AEntity[] asm("__vt_7AEntity");

EC ActorLocation c_08031F04(void const * self) asm("GetLocation__C12AActorEntity");
EC Location c_0801FC28(void const * self) asm("GetLocation__C7AEntity");
EC Chicken * c_0800C874(void * coop, u32 idx) asm("GetChicken__4CoopUi");
EC void c_0809AB5C(Actor * actor, ActorLocation const & loc) asm("SetLocation__5ActorRC13ActorLocation");
EC int c_0800DF34(Article const * self) asm("GetId__C7Article");
EC bool c_0800F170(HeldItem const * self) asm("func_0800F170");
EC HeldItem::Kind c_0800F1E4(HeldItem const * self) asm("func_0800F1E4");
EC Article func_0800F238(HeldItem const * self);
EC int c_0800F324(HeldItem const * self) asm("func_0800F324");
EC void c_0800FFF4(void * self, Location const & loc) asm("func_0800FFF4");
EC void c_0800EB14(void * self, ActorLocation const & loc) asm("func_0800EB14");
EC void c_08000608(void * self) asm("__builtin_delete");
EC void * c_080D314C(void * dst, void const * src, u32 n) asm("memcpy");

EC SECTION(".ce_08024708") void func_08024814(Unk_08024814_Self * self, u32 flags)
{
    self->unk_14 = vtable_unk_080E6658;

    {
        u8 * d = self->unk_38;
        ActorLocation loc = c_08031F04(self);
        c_0800EB14(d, loc);
    }

    HeldItem * item = (HeldItem *)(self->unk_38 + 0x54);

    if (!c_0800F170(item))
    {
        Actor * actor;

        switch (c_0800F1E4(item))
        {
        default:
            break;

        case HeldItem::KIND_FOOD:
        case HeldItem::KIND_5:
            break;

        case HeldItem::KIND_ARTICLE:
            {
                Article a = func_0800F238(item);

                if (c_0800DF34(&a) != 0x35)
                    break;

                u8 * dst = self->unk_34 + 0x1CCC;
                Location l = c_0801FC28(self);
                c_080D314C(dst, &l, 6);
            }
            break;

        case HeldItem::KIND_2:
            {
                actor = (Actor *)self->unk_34;
                actor = (Actor *)((u8 *)actor + 0x1C70);
            }
            goto set_location;

        case HeldItem::KIND_3:
            actor = c_0800C874(self->unk_34 + 0x410, c_0800F324(item));

            if (actor == 0)
                break;

        set_location:
            {
                ActorLocation l = c_08031F04(self);
                c_0809AB5C(actor, l);
            }
            break;

        case HeldItem::KIND_4:
            {
                u8 * dst = self->unk_34 + 0x1CA0;
                Location l = c_0801FC28(self);
                c_0800FFF4(dst, l);
            }
            break;
        }
    }

    self->unk_14 = vtbl_AEntity;

    if (self->unk_10 != 0)
        self->unk_10->unk_04->unk_08(self->unk_10, 3);

    if (flags & 1)
        c_08000608(self);
}
// CN 0x08024930（US 0x08024B9C，76 字节）
//
// 决定状态字节 *(u8 *)(self + 0x21)（2 = 默认，1 = 特殊），
// 然后 new 一个 0x284 字节的从属对象（构造参数 self），返回构造出来的对象。
//
// 两个纯字节级的写法要求：
//   * 两个条件必须用 `||` 合在一条 if 里（写成 else-if 链 agbcc 会为 0x214C
//     单独开一个池字面量，而不是由 0x2171 - 0x25 现算）；
//   * 函数要返回构造结果（void *），否则收尾是 pop {r0}; bx r0，
//     而 ROM 是 pop {r1}; bx r1。

struct Unk_08024930
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u16 unk_04; // location_map
    STRUCT_PAD(0x06, 0x21);
    /* +21 */ u8 unk_21;
    STRUCT_PAD(0x22, 0x34);
    /* +34 */ u8 * unk_34;
};

EC bool func_0809C0CC(void * p, u32 v);
EC void * __builtin_new(u32 size);
EC void * func_0802AFF4(void * self, void * owner);

EC SECTION(".ce_08024708") void * func_08024930(Unk_08024930 * self)
{
    u32 v = 2;

    if (self->unk_04 == 0x13)
    {
        u8 * p = self->unk_34;

        if ((((u32)p[0x2171] << 27) >> 30) == 1 || func_0809C0CC(p + 0x214C, 0x4A))
            v = 1;
    }

    *(u8 *)((char *)self + 0x21) = v;

    return func_0802AFF4(__builtin_new(0x284), self);
}
// 0x08024BE8（object 0x4B88，20 字节）
EC void func_0802A31C(void * self);

EC SECTION(".ce_08024708") void func_0802497C(AEntity * self)
{
    self->AEntity::vfunc_10();

    func_0802A31C(self);
}

// The class implementing this GetBox-like method is not modelled yet; it keeps
// a table of callbacks at +14 and its position at +0A / +0E.

struct UnkCallbacks_08024990
{
    /* +00 */ STRUCT_PAD(0x00, 0x40);
    /* +40 */ bool (*unk_40)(void * self);
};

struct UnkSelf_08024990
{
    /* +00 */ STRUCT_PAD(0x00, 0x0A);
    /* +0A */ i16 unk_0A;
    /* +0C */ STRUCT_PAD(0x0C, 0x0E);
    /* +0E */ i16 unk_0E;
    /* +10 */ STRUCT_PAD(0x10, 0x14);
    /* +14 */ UnkCallbacks_08024990 * unk_14;
};

EC Box func_080321A0(UnkSelf_08024990 * self);

EC SECTION(".ce_08024708") Box func_08024990(UnkSelf_08024990 * self)
{
    if (self->unk_14->unk_40(self))
    {
        i32 x = self->unk_0A;
        i32 y = self->unk_0E;

        Box box;
        Box * pb = &box;

        pb->x1 = x - 7;
        pb->y1 = y - 9;
        pb->x2 = x + 7;
        pb->y2 = y + 5;

        return box;
    }

    Box r = func_080321A0(self);
    return r;
}
// 0x08024C54（object 0x4BF4，16 字节）
EC SECTION(".ce_08024708") void func_080249E8(Entity_080E64C8 * self)
{
    *(u8 *)((char *)self + 6) = 1;
    func_0803215C(self);
}

// 0x08024C64（object 0x4C04，16 字节）
EC SECTION(".ce_08024708") void func_080249F8(Entity_080E64C8 * self)
{
    *(u8 *)((char *)self + 6) = 0;
    func_0803215C(self);
}

struct Unk24A08
{
    /* +000 */ u8 pad_000[0x3C];
    /* +03C */ u8 unk_3C;
    /* +03D */ u8 unk_3D;
    /* +03E */ u8 unk_3E;
    /* +03F */ u8 pad_03F[0xA6 - 0x3F];
    /* +0A6 */ u16 unk_A6;
};

EC SECTION(".ce_08024708") void func_08024A08(Unk24A08 * self)
{
    self->unk_3C = 0;
    self->unk_3E = 0;
    self->unk_A6 = 0;
}
// 0x08024C88（object 0x4C28，16 字节）
EC SECTION(".ce_08024708") void func_08024A1C(void * self)
{
    *(u8 *)((char *)self + 0x3C) = 8;
    *(u8 *)((char *)self + 0x3D) = 0xFF;
}

// 0x08024C98（object 0x4C38，8 字节）
EC SECTION(".ce_08024708") void func_08024A2C(void * self)
{
    *(u8 *)((char *)self + 0x3C) = 0;
}

struct Unk_08024A34;

struct Unk_08024A34_Sub
{
    /* +00 */ u8 pad_00[40];
    /* +28 */ u8 (*unk_28)(Unk_08024A34 *);
};

struct Unk_08024A34
{
    /* +00 */ u8 pad_00[20];
    /* +14 */ Unk_08024A34_Sub * unk_14;
    /* +18 */ u8 pad_18[36];
    /* +3C */ u8 unk_3C;
};

EC SECTION(".ce_08024708") u32 func_08024A34(Unk_08024A34 * self)
{
    if (self->unk_14->unk_28(self))
        return 0;

    switch (self->unk_3C)
    {
    case 36:
    case 37:
    case 38:
    case 39:
    case 40:
    case 41:
    case 42:
        return 1;
    }
    return 0;
}
/* asm 已抽到 src/code_entities/ce_08024A64.s */;
// 0x08025018（object 0x4FB8，80 字节）
EC SECTION(".text") void func_0802EE80(AActorEntity * self, u32 a, u32 b);
EC u32 func_0802CEEC(AActorEntity * self);
EC void func_080321C0(AActorEntity * self, u32 arg);

EC SECTION(".ce_08024DAC") void func_08024DAC(AActorEntity * self, u32 arg)
{
    *(u8 *)((char *)self + 0xC1) = 0;

    if (*(u8 *)((char *)self + 0xC2) != 0)
        return;

    if (*(u8 *)((char *)self + 0xC0) != 0)
    {
        func_0802EE80(self, 0, 0);

        u16 anim = func_0802CEEC(self);

        if (*(u16 *)((char *)self + 0x22) != anim)
            self->SetAnim(anim);
    }

    func_080321C0(self, arg);
}

struct Unk_08024DFC
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
    STRUCT_PAD(0x14, 0x34);
    /* +34 */ u8 * unk_34;
    /* +38 */ Farmer * unk_38;
    STRUCT_PAD(0x3C, 0xC3);
    /* +C3 */ u8 unk_C3;
};

EC u32 func_0800E4D0(Farmer const & self);
EC u32 func_0800E4DC(Farmer const & self);
EC u32 func_0800E4FC(Farmer const & self);
EC void func_0800E9C4(Farmer & self, int increase);
EC void func_0800EA48(Farmer & self, int arg_1);

EC SECTION(".ce_08024DAC") u32 func_08024DFC(Unk_08024DFC * self, i32 a, i32 b)
{
    if (self->unk_34[0x34C4] != 0)
        return 0;

    if (self->unk_10 != 0)
        ((u8 *)self->unk_10)[0x281] = 1;

    u32 stamina_before = func_0800E4D0(*self->unk_38);
    u32 stamina_max = func_0800E4FC(*self->unk_38);

    func_0800E9C4(*self->unk_38, a);

    u32 stamina = func_0800E4D0(*self->unk_38);
    u32 fatigue_before = func_0800E4DC(*self->unk_38);

    func_0800EA48(*self->unk_38, b);

    u32 fatigue = func_0800E4DC(*self->unk_38);

    if (a > 0 || b < 0)
    {
        switch (self->unk_C3)
        {
        case 0x24:
            if (stamina > stamina_max / 2)
                self->unk_C3 = 0;
            break;

        case 0x25:
            if (stamina > stamina_max / 5)
                self->unk_C3 = 0;
            break;

        case 0x26:
            if (stamina > stamina_max / 20)
                self->unk_C3 = 0;
            break;

        case 0x27:
            if (stamina != 0)
                self->unk_C3 = 0;
            break;

        case 0x28:
            if (fatigue <= 0x31)
                self->unk_C3 = 0;
            break;

        case 0x29:
            if (fatigue <= 0x4F)
                self->unk_C3 = 0;
            break;

        case 0x2A:
            if (fatigue != 0x64)
                self->unk_C3 = 0;
            break;
        }
    }

    if (fatigue_before != 0x64 && fatigue == 0x64)
    {
        self->unk_C3 = 0x2A;
        return 1;
    }

    if (fatigue_before <= 0x4F && fatigue > 0x4F)
        self->unk_C3 = 0x29;
    else if (fatigue_before <= 0x31 && fatigue > 0x31)
        self->unk_C3 = 0x28;
    else if (stamina_before != 0 && stamina == 0)
        self->unk_C3 = 0x27;
    else if (stamina_before > stamina_max / 20 && stamina <= stamina_max / 20)
        self->unk_C3 = 0x26;
    else if (stamina_before > stamina_max / 5 && stamina <= stamina_max / 5)
        self->unk_C3 = 0x25;
    else if (stamina_before > stamina_max / 2 && stamina <= stamina_max / 2)
        self->unk_C3 = 0x24;

    return 0;
}
// CN 0x08024F90（US 0x080251FC，76 字节）
//
// 沿 X 方向扫描一个 Box：把 box 拷到栈上，然后第 i 步（i=1..count）把
// x1/x2 各平移 delta，再用 func_080ABAA8(map, box) 测试；碰到 false 就停。
// 返回停下来的步数 i。
//
// 两个影响字节的细节：
//   * `Box *p = &b;` 必须声明在循环体里 —— 循环优化会把它提到 preheader，
//     正好落在入口 `bhi end` 之后；
//   * 必须经指针改字段（p->x1 += delta），直接 b.x1 += delta 会生成
//     整字 RMW（0xffff0000 掩码），而不是 ROM 的 ldrh/adds/strh。

EC bool func_080ABAA8(UnkMap * map, Box const & box);

EC SECTION(".ce_08024DAC") u32 func_08024F90(u32 unused, UnkMap * map, Box const * box, i32 delta, u32 count)
{
    Box b = *box;
    u32 i;

    for (i = 1; i <= count; i++)
    {
        Box * p = &b;

        p->x1 += delta;
        p->x2 += delta;

        if (!func_080ABAA8(map, b))
            break;
    }

    return i;
}
// Match the existing declaration in src/code_entities.cc.
EC bool func_080ABAA8(UnkMap * map, Box const & box);

EC SECTION(".ce_08024DAC") u32 func_08024FDC(void * self, UnkMap * map, Box const & box, i32 d, u32 n)
{
    Box b;
    b = box;

    u32 i = 1;

    while (i <= n)
    {
        b.y1 += d;
        b.y2 += d;

        if (!func_080ABAA8(map, b))
            break;

        i++;
    }

    return i;
}
// 0x08025028 (0xD8) —— 干净版
//
// area 的 6 个实参折叠后为 (0x10F, 0xAF, 0x3C1, 0x241)：
//   x_off = 0x110  -> ROM 里的 movs #0x88 / lsls #1
//   x1    = -1     -> subs  #1
//   x2    = 0x2B1  -> ldr 常量池 / adds
//   y2    = 0x240 + 1 -> subs #0x70（从 0x2B1 寄存器推）
// 用非零偏移是为了让编译器保留这串运行期算术（与 ROM 逐字节一致）。

EC SECTION(".ce_08024DAC") u32 func_08025028(void * self, UnkMap * map, i32 dir, Box const & box)
{
    Box area(-1, 0xAE, 0x2B1, 0x240, 0x110, 1);

    if (((area.x1 - box.x2) & (box.x1 - area.x2) & (area.y1 - box.y2) & (box.y1 - area.y2)) >= 0)
        return 0;

    switch (dir)
    {
    case 0:
    {
        u8 x = func_080ABAA8(map, box.Moved(0, box.y2 - box.y1 + 0x10)) ^ 1;
        if (!x)
            return 0;
        return 1;
    }
    case 1:
    {
        u8 x = func_080ABAA8(map, box.Moved(0, -(box.y2 - box.y1 + 0x10))) ^ 1;
        if (!x)
            return 0;
        return 1;
    }
    case 2:
    {
        u8 x = func_080ABAA8(map, box.Moved(-(box.x2 - box.x1 + 0x10), 0)) ^ 1;
        if (!x)
            return 0;
        return 1;
    }
    case 3:
    {
        u8 x = func_080ABAA8(map, box.Moved(box.x2 - box.x1 + 0x10, 0)) ^ 1;
        if (!x)
            return 0;
        return 1;
    }
    }

    return 0;
}
/* asm 已抽到 src/code_entities/ce_08025100.s */;
struct UnkEntity_08025564
{
    /* +00 */ GameObject * game_object;
    /* +04 */ STRUCT_PAD(0x04, 0x38);
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
};

// declared in src/code_entities.cc
EC SECTION(".ce_0802A56C") void func_0802A56C(void * self);
EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);

EC SECTION(".ce_08025564") void func_08025564(UnkEntity_08025564 * self, bool flag)
{
    u32 n;

    if (!flag)
        n = func_0800EB1C(*self->farmer);
    else
        n = func_0800EBA4(*self->farmer);

    if (n == 0)
        return;

    self->unk_3C = 19;

    func_0802A56C(self);

    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)*(void ***)self->game_object + 0x14C))(self->game_object);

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
    func_08008B74(entity, 107);
}

// declared in src/code_entities.cc
EC void func_0802A31C(void * self);
EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);

EC SECTION(".ce_08025564") void func_080255CC(UnkEntity_08025564 * self, bool flag)
{
    u32 n;

    if (!flag)
        n = func_0800EB1C(*self->farmer);
    else
        n = func_0800EBA4(*self->farmer);

    if (n == 0)
        return;

    func_0802A31C(self);

    self->unk_3C = 20;

    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)*(void ***)self->game_object + 0x14C))(self->game_object);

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
    func_08008B74(entity, 107);
}
// 0x08025634 — 干净版（逐字节 MATCH；钉桩版见 ../f_08025634.cc）
//
// 布局要点：两个简单的 `self->unk_3C = 0/4;` 必须在函数末尾合成共享尾巴
// （ROM 里是 `adds r1,r4,#0 / adds r1,#0x3C / movs r0,#0|4` 然后共用一条
// `strb`）。写成 `if (IsEmpty()) { ... } else if (slot == -1) { ... } else { ... }`
// 时 agbcc 会把第一个 store 内联到分支后面；只有写成
// `if (!item.IsEmpty()) { ...; return; } else { ... }`（长路径提前 return）
// 才会得到 ROM 的块序。
//
// EntityList 与 func_08008CD8/08008B74/0802A56C 都已在 src/code_entities.cc
// 声明/定义，这里不重复定义 EntityList。

struct UnkEntity_08025634
{
    /* +00 */ GameObject * game_object;
    /* +04 */ STRUCT_PAD(0x04, 0x38);
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
};

EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);
EC void func_0802A56C(void * self);

EC SECTION(".ce_08025564") void func_08025634(UnkEntity_08025634 * self)
{
    RucksackItem item = func_0800F274(&self->farmer->unk_54);

    if (!item.IsEmpty())
    {
        u32 slot = self->farmer->rucksack.GetFirstFreeItemSlot();

        if (slot != (u32)-1)
        {
            self->farmer->rucksack.GetItemAt(slot) = item;

            func_0800F370(&self->farmer->unk_54);

            self->unk_3C = 0x12;

            func_0802A56C(self);

            EntityList * list =
                ((EntityList * (*)(GameObject *)) * (void **)((char *)*(void ***)self->game_object + 0x14C))(self->game_object);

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
            func_08008B74(entity, 107);
            return;
        }

        self->unk_3C = 4;
    }
    else
    {
        self->unk_3C = 0;
    }
}
// 0x080256D8（0xFC 字节）：手持工具槽判定
//
//   Farmer * farmer = self->farmer;                        // +0x38
//   if (farmer->unk_5C.IsEmpty()) return false;            // ToolStack at farmer+0x5C
//   Tool tool = func_0800E530(*farmer, farmer->unk_5C.GetTool());
//   switch (tool.GetId()) { case 5,13,21,29,37,45: return true; }
//   return false;
//
// 实现要点：
//  * func_0800E530 的返回类型必须是 farmer.hh 里声明的 **Tool**（1 字节结构体）。
//    写成 u8 会让 agbcc 在赋值处插 `lsls #24 / lsrs #24` 归一化，并且改调
//    Tool(u32) 构造函数 —— ROM 里两者都没有。
//  * `self->farmer` 要在源码里出现两次而不是先存局部变量：ROM 在 IsEmpty 的
//    bl 之后重新 `ldr r4,[r4,#0x38]` 加载，先用寄存器保存会多一个 callee-saved，
//    栈帧变成 push {r4,r5,r6,lr}。
//  * 6 个稀疏 case（5+8k）agbcc 生成 41 项 `mov pc,r0` 跳转表，与 ROM 一致。
//
// 合并注意：文件里 UnkSelf_080257D4（含 +38 Farmer* farmer）定义在 asm 块之后，
// 所以这里前向声明 + 用一个只含 +38 字段的镜像结构强转取偏移（零开销）。
// 若插入点在那段 struct 之后，可以直接写 self->farmer。


struct UnkSelf_080257D4;

struct Unk_080256D8_Self
{
    STRUCT_PAD(0x00, 0x38);
    /* +38 */ Farmer * farmer;
};

EC SECTION(".ce_08025564") bool func_080256D8(UnkSelf_080257D4 * self)
{
    ToolStack * ts = &((Unk_080256D8_Self *)self)->farmer->unk_5C;

    if (ts->IsEmpty())
        return false;

    Tool tool = func_0800E530(*((Unk_080256D8_Self *)self)->farmer, ts->GetTool());

    switch (tool.GetId())
    {
    case 5:
    case 13:
    case 21:
    case 29:
    case 37:
    case 45:
        return true;
    }

    return false;
}
// 0x080257D4 (0xBC) —— 逐字节 MATCH（干净版）
//
// 骨架与已 MATCH 的 func_0801FE58 / func_0802C5F4 的 list 循环一致：
//   bool func_080256D8(self) 为真 → 清状态（func_08008B74(entity, 0xC7);
//   self->[3C] = 0）；否则按 arg 选 func_0800EC2C/0800EC90 判定，
//   命中则 self->[3C]=0x15; self->[3D]=0x14; func_0802A2A4(self); 再走一遍
//   list 循环并 func_08008B74(entity, 0xBC)。
//
// self 的类还没建模：+00 game_object、+38 Farmer*、+3C/+3D u8。


struct Unk_0802A2A4;

struct UnkSelf_080257D4
{
    /* +00 */ GameObject * game_object;
    STRUCT_PAD(0x04, 0x38);
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
    /* +3D */ u8 unk_3D;
};

EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);
EC SECTION(".ce_0802A194") void func_0802A2A4(Unk_0802A2A4 * self);
EC bool func_080256D8(UnkSelf_080257D4 * self);
EC unsigned int func_0800EC2C(Farmer & self);
EC unsigned int func_0800EC90(Farmer & self);

EC SECTION(".ce_08025564") void func_080257D4(UnkSelf_080257D4 * self, u8 arg)
{
    if (func_080256D8(self))
    {
        void ** vtable = *(void ***)self->game_object;
        EntityList * list =
            ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
                    goto call1;
                }
            } while (it != end);
        }

        entity = end[-1];

    call1:
        func_08008B74(entity, 0xC7);

        self->unk_3C = 0;
    }
    else
    {
        u32 found;

        if (arg == 0)
            found = func_0800EC2C(*self->farmer);
        else
            found = func_0800EC90(*self->farmer);

        if (!found)
            return;

        self->unk_3C = 0x15;
        self->unk_3D = 0x14;

        func_0802A2A4((Unk_0802A2A4 *)self);

        void ** vtable = *(void ***)self->game_object;
        EntityList * list =
            ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
                    goto call2;
                }
            } while (it != end);
        }

        entity = end[-1];

    call2:
        func_08008B74(entity, 0xBC);
    }
}
struct Unk25890
{
    /* +00 */ u8 pad_00[4];
    /* +04 */ u16 unk_04;
};

EC SECTION(".ce_08025564") u32 func_08025890(Unk25890 * self)
{
    i32 v = self->unk_04;

    if (v <= 8)
        return 1;
    return 0;
}
/* asm 已抽到 src/code_entities/ce_080258A4.s */;
/* asm 已抽到 src/code_entities/ce_080258F8.s */;
// 0x08025BCC（0xC4）—— 使用手持道具（HeldItem）的实体更新（干净版）
//
// 语义：
//   func_0800F4A0(&self->farmer->unk_54);   // HeldItem 的方法
//   func_0802A31C(self);
//   self->unk_3C = 0x11;
//   switch (self->facing)  → 设置 +0x88 的 16.16 定点速度 (x, y, 计时)
//   取 game_object 的 vt[0x14C]（实体表），找第一个 func_08008CD8 为假的实体
//   （找不到就用最后一个），调 func_08008B74(entity, 0x6A)。
//
// 形状要点：
//   * switch 的每个 case 必须通过**三参内联成员函数** `Set(x, y, z)` 写三个字段：
//     实参在调用前按 x → y → z 顺序物化，然后才是三次 store。这是 ROM 里
//     「常量物化在 store 之前、且 0xC0000 在四个 case 各算一次」的唯一来源；
//     直接按偏移写会把 0xC0000 的物化提到公共尾巴（或先算 z 再算 x/y）。
//   * case 的书写顺序是 2,3,1,0（块序由书写顺序决定）。
//   * 姊妹函数 0x08025C90 用同样的 Set() 写法已 MATCH。



struct Unk_08025BCC_88
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u32 unk_04;
    /* +08 */ u32 unk_08;
    STRUCT_PAD(0x0C, 0x14);
    /* +14 */ u32 unk_14;

    void Set(u32 x, u32 y, u32 z)
    {
        unk_04 = x;
        unk_08 = y;
        unk_14 = z;
    }
};

struct UnkEntity_08025BCC
{
    /* +00 */ GameObject * game_object;
    STRUCT_PAD(0x04, 0x20);
    /* +20 */ u8 unk_20;
    STRUCT_PAD(0x21, 0x38);
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
    STRUCT_PAD(0x3D, 0x88);
    /* +88 */ Unk_08025BCC_88 unk_88;
};

EC void func_0802A31C(void * self);
EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);
EC void func_0800F4A0(HeldItem * self);

EC SECTION(".ce_08025BCC") void func_08025BCC(UnkEntity_08025BCC * self)
{
    func_0800F4A0(&self->farmer->unk_54);
    func_0802A31C(self);
    self->unk_3C = 0x11;

    u8 facing = self->unk_20;

    switch (facing)
    {
    case 2:
        self->unk_88.Set(0xFFF60000, 0, 0xC0000);
        break;
    case 3:
        self->unk_88.Set(0xA0000, 0, 0xC0000);
        break;
    case 1:
        self->unk_88.Set(0, 0xFFF60000, 0xC0000);
        break;
    case 0:
        self->unk_88.Set(0, 0xA0000, 0xC0000);
        break;
    }

    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)*(void ***)self->game_object + 0x14C))(self->game_object);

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
    func_08008B74(entity, 0x6A);
}
// 0x08025C90 (0xC8) —— 干净版（逐字节 MATCH；钉桩版见 ../f_08025C90.cc）
//
// 形状要点（详见钉桩版注释）：
//   * switch 的每个 case 通过**三参内联成员函数** `Set(x, y, z)` 写 +0x88 的三个字段；
//     直接按偏移写会得到 `adds r0,#0x8c` 或把 0xC0000 的物化提到公共尾巴。
//   * case 的书写顺序是 2,3,1,0（块序由书写顺序决定，ROM 就是这个块序）。
//   * +0x88 的三个字段是 16.16 定点速度：x(+04) / y(+08) / 计时(+14)。
//
// 类型说明：self 的类还没建模（+00 game_object、+20 facing、+38 Farmer*、
//   +3C u8、+88 速度块），这里用局部 struct 按偏移还原。
//   EntityList / func_08008CD8 / func_08008B74 / func_0802A31C 文件里已有声明，
//   不重复定义；func_0800F4D0 定义在 src/held_item.cc，这里只补声明（签名一致）。



struct Unk_08025C90_88
{
    /* +00 */ u8 unk_00;
    /* +01 */ u8 unk_01;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u32 x_speed_q16;
    /* +08 */ u32 y_speed_q16;
    STRUCT_PAD(0x0C, 0x14);
    /* +14 */ u32 unk_14;

    void Set(u32 x, u32 y, u32 z)
    {
        x_speed_q16 = x;
        y_speed_q16 = y;
        unk_14 = z;
    }
};

struct UnkSelf_08025C90
{
    /* +00 */ GameObject * game_object;
    STRUCT_PAD(0x04, 0x20);
    /* +20 */ u8 facing;
    STRUCT_PAD(0x21, 0x38);
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
    STRUCT_PAD(0x3D, 0x88);
    /* +88 */ Unk_08025C90_88 unk_88;
};

EC void func_0800F4D0(HeldItem * self, fu8 arg_1);

EC SECTION(".ce_08025BCC") void func_08025C90(UnkSelf_08025C90 * self, fu8 arg_1)
{
    func_0800F4D0(&self->farmer->unk_54, arg_1);

    func_0802A31C(self);

    self->unk_3C = 17;

    switch (self->facing)
    {
    case 2:
        self->unk_88.Set(0xFFF60000, 0, 0xC0000);
        break;
    case 3:
        self->unk_88.Set(0xA0000, 0, 0xC0000);
        break;
    case 1:
        self->unk_88.Set(0, 0xFFF60000, 0xC0000);
        break;
    case 0:
        self->unk_88.Set(0, 0xA0000, 0xC0000);
        break;
    }

    void ** vtable = *(void ***)self->game_object;
    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
    func_08008B74(entity, 0x6A);
}
// 0x08025D58 (0xC4) + 0x08025E1C (0xC8) —— 均为逐字节 MATCH
//
// 骨架与已 MATCH 的 func_08025C90 完全一致（同一个类：+00 game_object、
// +20 facing、+38 Farmer*、+3C u8、+88 16.16 速度块），两函数互为孪生：
//   0x08025D58: func_0800F4B8(&farmer->unk_54)
//   0x08025E1C: func_0800F4F0(&farmer->unk_54, arg)   ← arg 是 u16（lsls#16/lsrs#16）
// 其余（self->unk_3C = 17、facing 四分支速度、list 循环、末尾 0x6A）完全相同。
//
// 类型复用文件里已有的 UnkSelf_08025C90 / Unk_08025C90_88 / EntityList，
// 不重复定义；func_0800F4B8 / func_0800F4F0 定义在 src/held_item.cc，只需补声明。
//
// ⚠ 0x08025E1C 在 ELF 里没有符号（原先冻结为 .byte），这里给它补上 func_ 名字。

EC void func_0800F4B8(HeldItem * self);
EC void func_0800F4F0(HeldItem * self, int arg_1);

EC SECTION(".ce_08025BCC") void func_08025D58(UnkSelf_08025C90 * self)
{
    func_0800F4B8(&self->farmer->unk_54);

    func_0802A31C(self);

    self->unk_3C = 17;

    switch (self->facing)
    {
    case 2:
        self->unk_88.Set(0xFFF60000, 0, 0xC0000);
        break;
    case 3:
        self->unk_88.Set(0xA0000, 0, 0xC0000);
        break;
    case 1:
        self->unk_88.Set(0, 0xFFF60000, 0xC0000);
        break;
    case 0:
        self->unk_88.Set(0, 0xA0000, 0xC0000);
        break;
    }

    void ** vtable = *(void ***)self->game_object;
    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
                goto call1;
            }
        } while (it != end);
    }

    entity = end[-1];

call1:
    func_08008B74(entity, 0x6A);
}

EC SECTION(".ce_08025BCC") void func_08025E1C(UnkSelf_08025C90 * self, u16 arg)
{
    func_0800F4F0(&self->farmer->unk_54, arg);

    func_0802A31C(self);

    self->unk_3C = 17;

    switch (self->facing)
    {
    case 2:
        self->unk_88.Set(0xFFF60000, 0, 0xC0000);
        break;
    case 3:
        self->unk_88.Set(0xA0000, 0, 0xC0000);
        break;
    case 1:
        self->unk_88.Set(0, 0xFFF60000, 0xC0000);
        break;
    case 0:
        self->unk_88.Set(0, 0xA0000, 0xC0000);
        break;
    }

    void ** vtable = *(void ***)self->game_object;
    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
                goto call2;
            }
        } while (it != end);
    }

    entity = end[-1];

call2:
    func_08008B74(entity, 0x6A);
}
// 0x08025EE4 (0x174) —— 逐字节 MATCH（一次命中）
//
// 语义：把手上道具包装成 Product，登记到出货箱的显示表；再把手持物设成该道具，
// 最后和 func_08025D58 / func_08025C90 一样设置面向速度 + 走一遍 entity list。
//
// 骨架要点：
//   * Product product; 先默认构造（__7Product），switch 里再赋值
//     （food/article 两个 case 是 `product = Product(...)`，gcc 会各自建 1 字节临时再拷回）
//   * 出货箱指针必须显式取局部（ShippingBin * bin = &self->unk_34->shipping_bin;），
//     否则每次访问都会重新 ldr + adds，多出字节
//   * 尾部 `switch (self->facing)` + list 循环与 func_08025D58 一字不差
//
// 类型复用文件里已有的 EntityList / Farmer / HeldItem / Product / RucksackItem。
// 注：shipping_bin.hh 并不在本 TU 的包含链里（只有 farm.hh 用），所以这里按真实
// 类的名字补一个"只含用到的两个成员函数"的最小声明 —— 修饰名与 ROM 里的
// IsDisplayEnabled__C11ShippingBini / ForceEnableDisplay__11ShippingBini 完全一致。

struct ShippingBin
{
    bool IsDisplayEnabled(int product_id) const;
    void ForceEnableDisplay(int product_id);

    /* +00 */ u32 value_shipped;
};

struct Unk_08025EE4_88
{
    /* +00 */ u8 unk_00;
    /* +01 */ u8 unk_01;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u32 x_speed_q16;
    /* +08 */ u32 y_speed_q16;
    STRUCT_PAD(0x0C, 0x14);
    /* +14 */ u32 unk_14;

    void Set(u32 x, u32 y, u32 z)
    {
        x_speed_q16 = x;
        y_speed_q16 = y;
        unk_14 = z;
    }
};

struct Unk_08025EE4_Data
{
    STRUCT_PAD(0x0000, 0x54);
    /* +54 */ ShippingBin shipping_bin;
};

struct UnkSelf_08025EE4
{
    /* +00 */ GameObject * game_object;
    STRUCT_PAD(0x04, 0x20);
    /* +20 */ u8 facing;
    STRUCT_PAD(0x21, 0x34);
    /* +34 */ Unk_08025EE4_Data * unk_34;
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
    STRUCT_PAD(0x3D, 0x88);
    /* +88 */ Unk_08025EE4_88 unk_88;
};

EC void func_0800F508(HeldItem * self);

EC SECTION(".ce_08025BCC") void func_08025EE4(UnkSelf_08025EE4 * self, RucksackItem const & item, u8 arg)
{
    Product product;

    switch (item.GetKind())
    {
    case RucksackItem::KIND_FOOD:
        product = Product(item.GetFood());
        break;

    case RucksackItem::KIND_ARTICLE:
        product = Product(item.GetArticle());
        break;
    }

    ShippingBin * bin = &self->unk_34->shipping_bin;

    if (product.GetPrice() != 0 && !bin->IsDisplayEnabled(product.GetId()))
        bin->ForceEnableDisplay(product.GetId());

    func_0800F3F8(&self->farmer->unk_54, item);

    if (arg != 0)
        func_0800F508(&self->farmer->unk_54);

    func_0802A31C(self);

    self->unk_3C = 17;

    switch (self->facing)
    {
    case 2:
        self->unk_88.Set(0xFFF60000, 0, 0xC0000);
        break;
    case 3:
        self->unk_88.Set(0xA0000, 0, 0xC0000);
        break;
    case 1:
        self->unk_88.Set(0, 0xFFF60000, 0xC0000);
        break;
    case 0:
        self->unk_88.Set(0, 0xA0000, 0xC0000);
        break;
    }

    void ** vtable = *(void ***)self->game_object;
    EntityList * list =
        ((EntityList * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
    func_08008B74(entity, 0x6A);
}
// The class is not modelled yet; it holds a data block at +34 whose HeldItem
// sits at +1C2C.
struct Unk_08026058_Data
{
    /* +0000 */ STRUCT_PAD(0x0000, 0x1C2C);
    /* +1C2C */ HeldItem unk_1C2C;
};

struct Entity_08026058
{
    /* +00 */ STRUCT_PAD(0x00, 0x34);
    /* +34 */ Unk_08026058_Data * unk_34;
};

EC bool func_0800F368(HeldItem const * self);
EC Food func_0800F1EC(HeldItem const * self);
EC Article func_0800F238(HeldItem const * self);

EC SECTION(".ce_08025BCC") Product func_08026058(Entity_08026058 * self)
{
    HeldItem * item = &self->unk_34->unk_1C2C;

    if (!func_0800F170(item) && !func_0800F368(item))
    {
        switch (func_0800F1E4(item))
        {
        case HeldItem::KIND_FOOD:
            return Product(func_0800F1EC(item));

        case HeldItem::KIND_ARTICLE:
            return Product(func_0800F238(item));
        }
    }

    return Product();
}
/* asm 已抽到 src/code_entities/ce_080260E0.s */;
/* asm 已抽到 src/code_entities/ce_080265C4.s */;
/* asm 已抽到 src/code_entities/ce_08026AA8.s */;
/* asm 已抽到 src/code_entities/ce_08026FA0.s */;
/* asm 已抽到 src/code_entities/ce_080274B0.s */;
/* asm 已抽到 src/code_entities/ce_08027990.s */;
/* asm 已抽到 src/code_entities/ce_080283D8.s */;
/* asm 已抽到 src/code_entities/ce_080288E4.s */;
struct Unk_08028E10_Data
{
    /* +0000 */ STRUCT_PAD(0x0000, 0x1C2C);
    /* +1C2C */ HeldItem unk_1C2C;
};

struct Entity_08028E10
{
    /* +00 */ STRUCT_PAD(0x00, 0x34);
    /* +34 */ Unk_08028E10_Data * unk_34;
    /* +38 */ Farmer * unk_38;
};

// held_item.hh declares func_0800F170/func_0800F1E4/func_0800F370 only.
EC Article func_0800F238(HeldItem const * self);

// declared in src/code_entities.cc
EC void func_0802A56C(void * self);

EC SECTION(".ce_08028E10") void func_08028E10(Entity_08028E10 * self)
{
    HeldItem * item = &self->unk_34->unk_1C2C;

    if (!func_0800F170(item))
    {
        if (func_0800F1E4(item) == HeldItem::KIND_ARTICLE)
        {
            Article article = func_0800F238(item);

            if (article.GetId() == 0x35)
                func_0800ED0C(*self->unk_38);
        }

        func_0800F370(&self->unk_38->unk_54);

        func_0802A56C(self);
    }
}
/* asm 已抽到 src/code_entities/ce_08028E68.s */;
/* asm 已抽到 src/code_entities/ce_080292EC.s */;
// 0x080299D0（object 0x9970，28 字节）
EC SECTION(".ce_08029764") void func_08029764(AActorEntity * self)
{
    *(u8 *)((char *)self + 0xA4) = 0;
    *(u8 *)((char *)self + 0x88) = 0;

    self->SetAnim(0x192);
}

/* asm 已抽到 src/code_entities/ce_08029780.s */;
/* asm 已抽到 src/code_entities/ce_08029CC4.s */;
// CN 0x0802A194（192 字节，逐字节 MATCH；钉桩版见 ../f_0802A194.cc）
//
// 实体吃到一份食物后的反应：
//   1. 重置 +0x88 处的一组状态字段（+0xA4 的字节单独置 1）；
//   2. 若 +0x10 挂着对象，取食物图标、走「对象 -> 对象 -> vtable -> slot 0x64」
//      调一次虚函数，再把结果和动画号交给 func_0805E594（+0xB4 的动画器）；
//   3. 用食物的体力/疲劳恢复值调 +0x14 虚表 slot 0x64（this = self）；
//   4. 按 IsDrink() 写 +0x3C（54/55），置 +0xC0 = 1，最后 SetAnim(0x146)。
//
// 注意：+0x3C 那处必须写成「两条分支各自赋值」的 if/else（且 IsDrink() 反着判），
// ROM 里是 `cmp; bne` 跳到 55、默认路径写 54，两条分支各自算一次 self+0x3C，
// 汇合后才 strb。写成 `= IsDrink() ? 55 : 54;` 会得到相反的分支布局。
//
// 0x08031F44 = AActorEntity::SetAnim(u32)，这里按符号名声明（见 a2/f_0802B69C.cc 的先例）。

struct Unk_0802A194_88
{
    /* +00 */ u8 unk_00;
    /* +01 */ u8 unk_01;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u32 unk_04;
    /* +08 */ u32 unk_08;
    STRUCT_PAD(0x0C, 0x14);
    /* +14 */ u32 unk_14;
};

struct Unk_0802A194_Thing
{
    /* +000 */ void * unk_00;
    STRUCT_PAD(0x004, 0xB4);
    /* +0B4 */ u8 unk_B4[0x14];
    /* +0C8 */ u8 unk_C8;
    /* +0C9 */ u8 unk_C9;
    /* +0CA */ u8 unk_CA;
    /* +0CB */ u8 unk_CB;
};

struct Unk_0802A194_Vt
{
    STRUCT_PAD(0x00, 0x64);
    /* +64 */ void (*unk_64)(void * self, u32 a, u32 b);
};

struct Unk_0802A194
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ Unk_0802A194_Thing * unk_10;
    /* +14 */ Unk_0802A194_Vt * unk_14;
    STRUCT_PAD(0x18, 0x3C);
    /* +3C */ u8 unk_3C;
    STRUCT_PAD(0x3D, 0x88);
    /* +88 */ Unk_0802A194_88 unk_88;
    STRUCT_PAD(0xA0, 0xA4);
    /* +A4 */ u8 unk_A4;
    STRUCT_PAD(0xA5, 0xC0);
    /* +C0 */ u8 unk_C0;
};

EC void func_0805E594(SpriteAnimator * self, u32 a, u32 anim);
EC void SetAnim__12AActorEntityUi(void * self, u32 anim);

// 0x0800DD8C = Food::IsDrink() const。ROM 里调用完直接 `cmp r0, #0`，没有
// bool 归一化（`lsls r0, r0, #24`），说明原版签名不是 C++ bool。这里按符号名
// 声明成 u32 才能复现；直接用 include/item.hh 的 bool 版会多出 2 字节。
EC u32 IsDrink__C4Food(Food * self);

EC SECTION(".ce_0802A194") void func_0802A194(Unk_0802A194 * self, Food * food)
{
    self->unk_A4 = 1;

    Unk_0802A194_88 * p = &self->unk_88;

    p->unk_00 = 1;
    p->unk_01 = 0;

    u32 k = 0x150000;

    p->unk_04 = 0;
    p->unk_08 = 0;
    p->unk_14 = k;

    Unk_0802A194_Thing * obj = self->unk_10;

    if (obj != 0)
    {
        u16 icon = food->GetIconId();
        void * g = *(void **)obj;
        void * b = *(void **)g;
        void ** vt = *(void ***)b;
        u32 v = ((u32 (*)(void *)) * (void **)((char *)vt + 0x64))(b);

        func_0805E594((SpriteAnimator *)&obj->unk_B4, v, icon);

        obj->unk_C8 = 1;
        obj->unk_CA = 0;
        obj->unk_CB = 1;
    }

    Unk_0802A194_Vt * vt = self->unk_14;
    u32 sta = food->GetStaminaGain();
    u32 fat = food->GetFatigueGain();
    vt->unk_64(self, sta, fat);

    if (IsDrink__C4Food(food) == 0)
        self->unk_3C = 54;
    else
        self->unk_3C = 55;

    self->unk_C0 = 1;
    SetAnim__12AActorEntityUi(self, 0x146);
}
// The entity type and the object hanging off unk_10 are not modelled yet.

struct UnkMethodTable_0802A254
{
    /* +00 */ STRUCT_PAD(0x00, 0x64);
    /* +64 */ u32 (*unk_64)(void * self);
};

struct UnkObj_0802A254
{
    /* +00 */ UnkMethodTable_0802A254 * vt;
};

struct UnkMid_0802A254
{
    /* +00 */ UnkObj_0802A254 * unk_00;
};

struct UnkSpriteThing_0802A254
{
    /* +00 */ UnkMid_0802A254 * unk_00;
    /* +04 */ STRUCT_PAD(0x04, 0xB4);
    /* +B4 */ SpriteAnimator sprite_animator;
    /* +C8 */ u8 unk_C8;
    /* +C9 */ STRUCT_PAD(0xC9, 0xCA);
    /* +CA */ u8 unk_CA;
    /* +CB */ u8 unk_CB;
};

struct UnkEntity_0802A254
{
    /* +00 */ STRUCT_PAD(0x00, 0x10);
    /* +10 */ UnkSpriteThing_0802A254 * unk_10;
    /* +14 */ STRUCT_PAD(0x14, 0x88);
    /* +88 */ u8 unk_88;
    /* +89 */ u8 unk_89;
};

EC void func_0805E594(SpriteAnimator * self, u32 a, u32 anim);

EC SECTION(".ce_0802A194") void func_0802A254(UnkEntity_0802A254 * self, u32 anim, u32 mode)
{
    u8 * pf = &self->unk_88;

    *pf = 1;

    if (mode == 1)
        pf[1] = mode;
    else if (mode == 0)
        pf[1] = mode;

    UnkSpriteThing_0802A254 * ptr = self->unk_10;

    if (ptr != nullptr)
    {
        UnkObj_0802A254 * obj = ptr->unk_00->unk_00;
        u32 v = obj->vt->unk_64(obj);

        func_0805E594(&ptr->sprite_animator, v, anim);

        ptr->unk_C8 = 1;
        ptr->unk_CA = 0;
        ptr->unk_CB = 1;
    }
}
// 干净版 0x0802A2A4（120 字节，逐字节 MATCH；钉桩版见 ..\/f_0802A2A4.cc）
//
// 说明：+0x10 的那个对象在原版里是「对象 -> 对象 -> vtable -> slot 0x64」三层解引用，
// 类型未知，这里用局部 struct + 强转按偏移还原（强转零开销，字节不变）。

// 这两个不是自由函数，是 item.hh 里的成员函数：
//   0x0800DBF0 = ToolStack::GetTool() const
//   0x0800DB40 = Tool::GetIconId() const
// func_0805E594 的声明在文件更早处（SpriteAnimator * 版本），这里不再重复。

struct Unk_0802A2A4_88
{
    /* +00 */ u8 unk_00;
    /* +01 */ u8 unk_01;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u32 unk_04;
    /* +08 */ u32 unk_08;
    STRUCT_PAD(0x0C, 0x14);
    /* +14 */ u32 unk_14;
};

struct Unk_0802A2A4_Obj
{
    /* +000 */ void * unk_00;
    STRUCT_PAD(0x004, 0x0B4);
    /* +0B4 */ u8 unk_B4[0x14];
    /* +0C8 */ u8 unk_C8;
    /* +0C9 */ u8 unk_C9;
    /* +0CA */ u8 unk_CA;
    /* +0CB */ u8 unk_CB;
};

struct Unk_0802A2A4
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
    STRUCT_PAD(0x14, 0x38);
    /* +38 */ Farmer * farmer;
    STRUCT_PAD(0x3C, 0x88);
    /* +88 */ Unk_0802A2A4_88 unk_88;
};

EC void func_0802A2A4(Unk_0802A2A4 * self)
{
    Unk_0802A2A4_88 * p = &self->unk_88;

    p->unk_00 = 1;
    p->unk_01 = 0;
    u32 big = 0xFFF80000;
    u32 k = 0x110000;
    p->unk_04 = big;
    p->unk_08 = 0;
    p->unk_14 = k;

    Unk_0802A2A4_Obj * obj = (Unk_0802A2A4_Obj *)self->unk_10;

    if (obj == nullptr)
        return;

    Farmer * farmer = self->farmer;

    Tool tool = func_0800E530(*farmer, farmer->unk_5C.GetTool());
    u32 n = (u16)tool.GetIconId();

    void * g = *(void **)obj;
    void * b = *(void **)g;
    void ** vtable = *(void ***)b;
    u32 v = ((u32 (*)(void *)) * (void **)((char *)vtable + 0x64))(b);

    func_0805E594((SpriteAnimator *)&obj->unk_B4, v, n);

    obj->unk_C8 = 1;
    obj->unk_CA = 0;
    obj->unk_CB = 1;
}
/* asm 已抽到 src/code_entities/ce_0802A31C.s */;
// 0x0802A7D8（object 0xA778，8 字节）
EC void func_0802A56C(void * self)
{
    *(u8 *)((char *)self + 0x88) = 0;
}

/* asm 已抽到 src/code_entities/ce_0802A574.s */;
// 0x0802A818（0x114 字节）：按所持工具算"工具等级"，再查表得到数值
//
//   lvl = 0
//   if (!held.IsEmpty())  { t = func_0800E530(farmer, held.GetTool()); lvl = func_08024450(0, &t); }
//   for (i < rucksack.GetSize())  { if (!slot.IsEmpty()) { ... lvl = func_08024450(lvl, &t); } }
//   for (i <= 63)                 { if (!slot->IsEmpty()) { ... lvl = func_08024450(lvl, &t); } }
//   memcpy(tbl, gUnk_080F11B4, 7);
//   return tbl[lvl];
//
// ★★ 前几稿 `integ --verify` 过、`make compare` 挂的**唯一**原因：
//    ROM 在 +0x64 处 call 的是 `GetToolAt__C8RucksackUi` —— 末尾那个 `C` 表示
//    **const 成员函数**。`Rucksack` 同时声明了
//        ToolStack const & GetToolAt(u32) const;   -> GetToolAt__C8RucksackUi
//        ToolStack       & GetToolAt(u32);         -> GetToolAt__8RucksackUi
//    写成 `Rucksack * rs` 会静悄悄选中非 const 重载（少一个 `C`），链接到另一个
//    函数地址。`--verify` 把 bl 整条掩掉，所以看不到；只有 `make compare` 会炸。
//    → rucksack 指针必须是 `Rucksack const *`。
//    其余 6 个被调也逐条核对过，全部是 const 成员：
//        IsEmpty__C9ToolStack / GetTool__C9ToolStack /
//        GetSize__C8Rucksack / GetToolStackAt__C9ToolChestUi
//    另有 func_0800E530 / func_08024450 / memcpy / gUnk_080F11B4。
//
// 其它要点（前人实测）：
//  * 三个 `Tool t` 声明在各自 if 块内（Tool 无默认构造函数；ROM 里落在
//    sp+8 / sp+9 / sp+10 三个不同槽位）。
//  * 首个局部写 `u8 tbl[8]`（memcpy 只拷 7 字节；只有 8 字节的首个局部才把三个
//    Tool 顶到 +8/+9/+10）。
//  * `self->unk_34` 每次重新从内存读（ROM 三处都是 `ldr r0,[r8,#0x34]`）。
//  * 偏移：held 槽 +0x1C34 / rucksack +0x1C38 / farmer +0x1BD8 / toolchest +0x380。
//  * code_entities.cc 没有 include furniture.hh，所以 ToolChest 只能前向声明，
//    成员调用用「mangled 名当自由函数」。


struct Unk_0802A818_Self
{
    STRUCT_PAD(0x00, 0x34);
    /* +34 */ u8 * unk_34;
};

struct ToolChest;

EC u8 gUnk_080F11B4[];

EC ToolStack const * GetToolStackAt__C9ToolChestUi(ToolChest const * tc, u32 idx);

EC SECTION(".ce_0802A818") u8 func_0802A818(Unk_0802A818_Self * self)
{
    u8 tbl[8];
    u32 lvl = 0;

    ToolStack * held = (ToolStack *)(self->unk_34 + 0x1C34);

    if (!held->IsEmpty())
    {
        Tool t = func_0800E530(*(Farmer const *)(self->unk_34 + 0x1BD8), held->GetTool());
        lvl = func_08024450(0, &t);
    }

    Rucksack const * rs = (Rucksack const *)(self->unk_34 + 0x1C38);

    for (u32 i = 0; i < rs->GetSize(); i++)
    {
        ToolStack const * ts = &rs->GetToolAt(i);

        if (!ts->IsEmpty())
        {
            Tool t = func_0800E530(*(Farmer const *)(self->unk_34 + 0x1BD8), ts->GetTool());
            lvl = func_08024450(lvl, &t);
        }
    }

    ToolChest const * tc = (ToolChest const *)(self->unk_34 + 0x380);

    for (u32 i = 0; i <= 63; i++)
    {
        ToolStack const * ts = GetToolStackAt__C9ToolChestUi(tc, i);

        if (!ts->IsEmpty())
        {
            Tool t = func_0800E530(*(Farmer const *)(self->unk_34 + 0x1BD8), ts->GetTool());
            lvl = func_08024450(lvl, &t);
        }
    }

    memcpy(tbl, gUnk_080F11B4, 7);

    return tbl[lvl];
}
// Returns the interaction box for the given facing (0=down, 1=up, 2=left,
// 3=right) of an entity whose position is kept at +0A / +0E.
struct UnkSelf_0802A92C
{
    /* +00 */ STRUCT_PAD(0x00, 0x0A);
    /* +0A */ i16 unk_0A;
    /* +0C */ STRUCT_PAD(0x0C, 0x0E);
    /* +0E */ i16 unk_0E;
};

EC SECTION(".ce_0802A818") Box func_0802A92C(UnkSelf_0802A92C * self, i32 facing)
{
    switch (facing)
    {
    case 1:
    {
        i32 x = self->unk_0A;
        i32 y = self->unk_0E;
        return Box(x, y - 9, 8, 22);
    }
    case 0:
    {
        i32 x = self->unk_0A;
        i32 y = self->unk_0E;
        return Box(x, y + 6, 8, 24);
    }
    case 2:
    {
        i32 x = self->unk_0A;
        i32 y = self->unk_0E;
        return Box(x - 8, y - 6, 24, 16);
    }
    case 3:
    {
        i32 x = self->unk_0A;
        i32 y = self->unk_0E;
        return Box(x + 8, y - 6, 24, 16);
    }
    default:
        return Box(0, 0, 0, 0);
    }
}
/* asm 已抽到 src/code_entities/ce_0802A9C0.s */;
/* Farmer count-steps milestones. The values match the immediates in the ROM. */
enum
{
    UNK_STEPS_0802AB14_0 = 10000,
    UNK_STEPS_0802AB14_1 = 100000,
    UNK_STEPS_0802AB14_2 = 1000000,
    UNK_STEPS_0802AB14_3 = 10000000,
    UNK_STEPS_0802AB14_4 = 100000000,
    UNK_STEPS_0802AB14_5 = 1000000000,
};

struct UnkSelf_0802AB14
{
    /* +00 */ void * game_object;
    STRUCT_PAD(0x04, 0x38);
    /* +38 */ Farmer * farmer;
};

struct UnkParam_0802AB14
{
    UnkParam_0802AB14(u32 a, u32 b)
        : unk_00(a), unk_04(b)
    {
    }

    /* +00 */ u32 unk_00;
    /* +04 */ u32 unk_04;
};

typedef void (*NotifyFn_0802AB14)(void *, UnkParam_0802AB14 *, u32);

EC SECTION(".ce_0802AB14") void func_0802AB14(UnkSelf_0802AB14 * self)
{
    u32 steps = func_0800E938(*self->farmer);

    func_0800ED6C(*self->farmer);

    if (steps == func_0800E938(*self->farmer))
        return;

    switch (func_0800E938(*self->farmer))
    {
    case UNK_STEPS_0802AB14_0:
    {
        void **method = (void **)((char *)*(void ***)self->game_object + 0x140);
        UnkParam_0802AB14 p(0x336, 0);
        ((NotifyFn_0802AB14) * method)(self->game_object, &p, 1);
        break;
    }
    case UNK_STEPS_0802AB14_1:
    {
        void **method = (void **)((char *)*(void ***)self->game_object + 0x140);
        UnkParam_0802AB14 p(0x337, 0);
        ((NotifyFn_0802AB14) * method)(self->game_object, &p, 1);
        break;
    }
    case UNK_STEPS_0802AB14_2:
    {
        void **method = (void **)((char *)*(void ***)self->game_object + 0x140);
        UnkParam_0802AB14 p(0x338, 0);
        ((NotifyFn_0802AB14) * method)(self->game_object, &p, 1);
        break;
    }
    case UNK_STEPS_0802AB14_3:
    {
        void **method = (void **)((char *)*(void ***)self->game_object + 0x140);
        UnkParam_0802AB14 p(0x339, 0);
        ((NotifyFn_0802AB14) * method)(self->game_object, &p, 1);
        break;
    }
    case UNK_STEPS_0802AB14_4:
    {
        void **method = (void **)((char *)*(void ***)self->game_object + 0x140);
        UnkParam_0802AB14 p(0x33A, 0);
        ((NotifyFn_0802AB14) * method)(self->game_object, &p, 1);
        break;
    }
    case UNK_STEPS_0802AB14_5:
    {
        void **method = (void **)((char *)*(void ***)self->game_object + 0x140);
        UnkParam_0802AB14 p(0x33B, 0);
        ((NotifyFn_0802AB14) * method)(self->game_object, &p, 1);
        break;
    }
    }
}
/* asm 已抽到 src/code_entities/ce_0802AC38.s */;
/* Two-word argument block handed to GameObject::vfunc_140. */
struct UnkMsg_0802ADE8
{
    UnkMsg_0802ADE8(u32 a, u32 b)
        : unk_00(a), unk_04(b)
    {
    }

    /* +00 */ u32 unk_00;
    /* +04 */ u32 unk_04;
};

struct Unk_0802ADE8
{
    /* +00 */ void * game_object;
    STRUCT_PAD(0x04, 0x34);
    /* +34 */ u8 * unk_34;
    /* +38 */ Farmer * unk_38;
};

EC u8 func_0809D9E4(void * p);
EC u8 func_0809DA64(void * p);
EC u8 func_0809DBAC(void * p);
EC u8 func_0809DBBC(void * p);
EC u8 func_0809DBCC(void * p);
EC u8 func_0809DBDC(void * p);
EC u8 func_0809BD64(void * p);

EC u32 gUnk_080F11BC[];
EC u32 gUnk_080F11E0[];

EC SECTION(".ce_0802ADE8") void func_0802ADE8(Unk_0802ADE8 * self)
{
    if (func_0809D9E4(self->unk_34 + 0x2E58) == 9 && (self->unk_34[0x2189] & 0x30) == 0
        && func_0800F1E4(&self->unk_38->unk_54) == HeldItem::KIND_ARTICLE)
    {
        if (func_0800F238(&self->unk_38->unk_54).GetId() == 0x25)
        {
            void ** slot = (void **)((char *)*(void ***)self->game_object + 0x140);
            UnkMsg_0802ADE8 msg(0x330, 0);

            ((void (*)(void *, void *, u32))*slot)(self->game_object, &msg, 0);
        }
    }

    if (func_0809DA64(self->unk_34 + 0x2E58) == 9 && (self->unk_34[0x218B] & 0x18) == 0
        && func_0800F1E4(&self->unk_38->unk_54) == HeldItem::KIND_ARTICLE)
    {
        if (func_0800F238(&self->unk_38->unk_54).GetId() == 0x26)
        {
            void ** slot = (void **)((char *)*(void ***)self->game_object + 0x140);
            UnkMsg_0802ADE8 msg(0x332, 0);

            ((void (*)(void *, void *, u32))*slot)(self->game_object, &msg, 0);
        }
    }

    if ((self->unk_34[0x2194] & 0xC0) == 0)
    {
        bool ok = true;

        for (u32 i = 0; i <= 8; i++)
        {
            if (!((ShippingBin *)(self->unk_34 + 0x54))->IsDisplayEnabled(gUnk_080F11BC[i]))
            {
                ok = false;
                break;
            }
        }

        if (ok && func_0809DBBC(self->unk_34 + 0x2E58) != 0 && func_0809DBCC(self->unk_34 + 0x2E58) != 0
            && func_0809D9E4(self->unk_34 + 0x2E58) != 0 && func_0809DBDC(self->unk_34 + 0x2E58) != 0)
        {
            void ** slot = (void **)((char *)*(void ***)self->game_object + 0x140);
            UnkMsg_0802ADE8 msg(0x34D, 0);

            ((void (*)(void *, void *, u32))*slot)(self->game_object, &msg, 0);
        }
    }

    if ((self->unk_34[0x2195] & 3) == 0)
    {
        bool ok = true;

        for (u32 i = 0; i <= 0xD; i++)
        {
            if (!((ShippingBin *)(self->unk_34 + 0x54))->IsDisplayEnabled(gUnk_080F11E0[i]))
            {
                ok = false;
                break;
            }
        }

        if (ok && func_0809BD64(self->unk_34 + 0x3480) != 0 && func_0809DBAC(self->unk_34 + 0x2E58) != 0
            && func_0809DA64(self->unk_34 + 0x2E58) != 0)
        {
            void ** slot = (void **)((char *)*(void ***)self->game_object + 0x140);
            UnkMsg_0802ADE8 msg(0x34E, 0);

            ((void (*)(void *, void *, u32))*slot)(self->game_object, &msg, 0);
        }
    }
}
/* asm 已抽到 src/code_entities/ce_0802AFF4.s */;
// 0x0802B148 (0xB8) —— 逐字节 MATCH（干净版）
//
// 三条规律（本函数实测）：
//   1) unk_7C 必须声明成位域 u16 unk_7C : 16。普通 u16 字段会编译成
//      strh r3,[r2]；位域版才走 ROM 里的 load+or 存储路径
//      （ldrh / orrs r0,r1 / strh）。
//   2) 槽位循环里需要一个显式的零变量（u32 zero = 0），让 0 常驻 r2 并跨 bl
//      溢出（sub sp,#4 / str r2,[sp] / ldr r2,[sp]）——直接写 0 常量会每处
//      rematerialize，栈帧少 4 字节。
//   3) 真分支必须先 u32 r = func(...)，在分支末尾再 v = r，才会出现 ROM
//      里 join 前的 adds r0,r1,#0（v 落 r0，函数返回值落 r1）。


struct UnkB4_0802B148
{
    /* +00 */ u32 unk_00;
};

struct Unk_0802B148_Obj
{
    /* +000 */ STRUCT_PAD(0x000, 0x07C);
    /* +07C */ u16 unk_7C : 16;
    /* +07E */ STRUCT_PAD(0x07E, 0x088);
    /* +088 */ u8 unk_88;
};

struct Unk_0802B148_Slot
{
    /* +00 */ u8 unk_00;
    /* +01 */ STRUCT_PAD(0x01, 0x40);
    /* +40 */ u8 unk_40;
    /* +41 */ STRUCT_PAD(0x41, 0x43);
    /* +43 */ u8 unk_43;
    /* +44 */ STRUCT_PAD(0x44, 0x48);
};

struct Unk_0802B148
{
    /* +000 */ Unk_0802B148_Obj * game_object;
    /* +004 */ STRUCT_PAD(0x004, 0x044);
    /* +044 */ u8 unk_44;
    /* +045 */ STRUCT_PAD(0x045, 0x0B4);
    /* +0B4 */ UnkB4_0802B148 unk_B4;
    /* +0B8 */ STRUCT_PAD(0x0B8, 0x0C8);
    /* +0C8 */ u8 unk_C8;
    /* +0C9 */ STRUCT_PAD(0x0C9, 0x0CB);
    /* +0CB */ u8 unk_CB;
    /* +0CC */ STRUCT_PAD(0x0CC, 0x0D0);
    /* +0D0 */ Unk_0802B148_Slot slots[6];
};

EC void func_080323A0(void * self);
EC u32 func_0805E634(void * p);

EC SECTION(".ce_0802B148") void func_0802B148(Unk_0802B148 * self)
{
    func_080323A0(self);

    Unk_0802B148_Obj * obj = self->game_object;
    u8 q = *(u8 *)((char *)self + 0x44);

    if (obj->unk_7C != 0xFFFF && q == 0)
        obj->unk_7C = 0xFFFF;

    u8 * t = &obj->unk_88;
    u32 flag = 0;
    if (*t == 1)
        flag = 1;

    if (flag)
    {
        if (self->unk_CB == 0)
        {
            if (((i32)func_0805E634(&self->unk_B4) << 30) < 0)
                self->unk_C8 = 1;
        }
        else
        {
            self->unk_CB = 0;
        }
    }

    u32 i = 0;
    u32 zero = 0;
    u8 * unk = (u8 *)((char *)self + 0xFC);
    u8 * other = (u8 *)((char *)self + 0x113);
    u8 * active = (u8 *)((char *)self + 0xD0);

    for (i = 0; i <= 5; i++)
    {
        if (*active)
        {
            u32 v;

            if (*(u8 *)((char *)unk + 0x17) == 0)
            {
                u32 r = func_0805E634(unk);

                if (((i32)r << 30) < 0)
                    *(u8 *)((char *)unk + 0x14) = 1;

                v = r;
            }
            else
            {
                *other = zero;
                v = 2;
            }

            if (((i32)v << 29) < 0)
                *active = zero;
        }

        unk += 0x48;
        other += 0x48;
        active += 0x48;
    }
}
/* asm 已抽到 src/code_entities/ce_0802B200.s */;
EC u32 func_080005D4(u32 mode);
EC u32 func_08024708(u32 a, u32 b, u32 c);

EC SECTION(".ce_0802B680") u32 func_0802B680(u32 a, u32 b)
{
    return func_08024708(func_080005D4(0xC8), a, b);
}
// Farmer is only used behind a reference here; forward declared so this file
// does not depend on farmer.hh.  (Real declaration: include/farmer.hh:76)
struct Farmer;

EC ActorLocation func_0800E904(Farmer const & self);

// AActorEntity::AActorEntity(GameObject *, ActorLocation const &, u32, u32)
EC void __12AActorEntityP10GameObjectRC13ActorLocationUiUi(void * self, GameObject * game_object, ActorLocation const & location, u32 arg_2, u32 arg_3);

EC void * func_0802B69C(void * self, GameObject * game_object, u32 arg)
{
    ActorLocation location = func_0800E904(*(Farmer const *)(arg + 0x1BD8));

    __12AActorEntityP10GameObjectRC13ActorLocationUiUi(self, game_object, location, 2, 0x192);

    *(void **)((char *)self + 0x14) = (void *)0x080E5BAC;

    return self;
}
// 干净版 0x0802B6D8（124 字节，逐字节 MATCH；钉桩版见 ..\/f_0802B6D8.cc）
//
// 关键点：
//  * `Location(0x234, 0, 0)` 里的 0x234 就是 actor.hh 的 MAP_NONE；
//  * Location 是 PACKED 位域（map:10 / x:16 / y:16），赋值时对未初始化栈做 RMW，
//    这正是原版那串 ands/orrs 的来源；
//  * ActorLocation 的构造函数内联后把 6 字节 Location 走 memcpy（原版 bl 0x080D314C）；
//  * ActorLocation 多出来的 facing 紧接着单独 strb 0。

struct Unk_0802B6D8
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
};

EC SECTION(".ce_0802B680") void * func_0802B6D8(Unk_0802B6D8 * self, void * game_object)
{
    ActorLocation location(Location(MAP_NONE, 0, 0), 0);

    __12AActorEntityP10GameObjectRC13ActorLocationUiUi(self, (GameObject *)game_object, location, 2, 0);

    self->vtable = (void *)0x080E5B5C;

    return self;
}
// 0x0802B754（object 0x...，74 字节 + 2 对齐 + 4 字面量）：构造函数
//
// 关键点（实测）：
//  * 0x38 起是一个子结构；**必须**用显式局部指针 `Unk_0802B754_38 * s = &self->unk_38;`
//    再逐字段写，才会得到 ROM 的「基址停在 self+0x38、后面全部用位移」的寻址链
//    （直接写 self->unk_38.a / self->unk_3C 会让 gcc 改用 [r4,#0x3c] 这种 self 相对寻址）。
//  * 前两个字节 0x34/0x35 在子结构之外，走的是「adds #0x34 / +1 / +3」的链。
//  * 0x54/0x56/0x58/0x59 是子结构之后的独立字段。

struct Unk_0802B754_38
{
    /* +00 */ u8 a;
    /* +01 */ u8 b;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u32 c;
    /* +08 */ u32 d;
    /* +0C */ u32 e;
    /* +10 */ u32 f;
    /* +14 */ u32 g;
    /* +18 */ u32 h;
};

struct Unk_0802B754
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
    STRUCT_PAD(0x18, 0x34);
    /* +34 */ u8 unk_34;
    /* +35 */ u8 unk_35;
    STRUCT_PAD(0x36, 0x38);
    /* +38 */ Unk_0802B754_38 unk_38;
    /* +54 */ u8 unk_54;
    STRUCT_PAD(0x55, 0x56);
    /* +56 */ u16 unk_56;
    /* +58 */ u8 unk_58;
    /* +59 */ u8 unk_59;
};

EC void vfunc_10__7AEntity(void * self);

EC SECTION(".ce_0802B680") void * func_0802B754(Unk_0802B754 * self, void * game_object)
{
    func_0802B6D8((Unk_0802B6D8 *)self, game_object);

    // = vtable_unk_080E65F4（写成常量，避免未链接时的数据重定位）
    self->vtable = (void *)0x080E5A34;

    self->unk_34 = 0;
    self->unk_35 = 0;

    Unk_0802B754_38 * s = &self->unk_38;
    s->a = 0;
    s->b = 0;
    s->c = 0;
    s->d = 0;
    s->e = 0;
    s->f = 0;
    s->g = 0;
    s->h = 0;

    self->unk_54 = 0;
    self->unk_56 = 0;
    self->unk_58 = 0;
    self->unk_59 = 0;

    vfunc_10__7AEntity(self);

    return self;
}

// 0x0802B7A4 / 0x0802B7BC 两个无符号函数属于同一个 asm 块，删除会破坏 ROM，原样保留。
asm(".syntax unified\n"
    ".byte 0x10, 0xB5, 0x04, 0x1C, 0xD0, 0x20, 0xD4, 0xF7, 0x13, 0xFF, 0x21, 0x1C, 0x00, 0xF0, 0x86, 0xFA\n"
    ".byte 0x10, 0xBC, 0x02, 0xBC, 0x08, 0x47, 0x00, 0x00, 0x30, 0xB5, 0x04, 0x1C, 0x0D, 0x1C, 0x21, 0x1C\n"
    ".byte 0x58, 0x31, 0x08, 0x78, 0x00, 0x28, 0x13, 0xD1, 0x20, 0x1C, 0x54, 0x30, 0x00, 0x78, 0x00, 0x28\n"
    ".byte 0x10, 0xD0, 0x20, 0x1C, 0x00, 0xF0, 0x16, 0xF8, 0x20, 0x1C, 0x00, 0xF0, 0xFD, 0xF8, 0x00, 0x04\n"
    ".byte 0x01, 0x0C, 0x60, 0x8C, 0x88, 0x42, 0x05, 0xD0, 0x20, 0x1C, 0x06, 0xF0, 0xA9, 0xFB, 0x01, 0xE0\n"
    ".byte 0x00, 0x20, 0x08, 0x70, 0x20, 0x1C, 0x29, 0x1C, 0x06, 0xF0, 0xE0, 0xFC, 0x30, 0xBC, 0x01, 0xBC\n"
    ".byte 0x00, 0x47, 0x00, 0x00\n"
    ".syntax divided\n");
/* asm 已抽到 src/code_entities/ce_0802B808.s */;
// 0x0802B9DC（**真实函数只有 0x5A 字节**）：按 self+0x34 的状态选动画号
//
// ★ `hmcn.elf` 里 func_0802B9DC 的尺寸是 0x220 —— 那是「下一个符号 − 本符号」，
//   0x0802BA38 起还粘着两个早已冻结成 `.byte` 的函数（ELF 无符号）。真函数是
//   `push {lr}`(0x0802B9DC) .. `bx r1`(0x0802BA34)，共 0x5A，外加 2 字节
//   `.align 2` 填充。照 0x220 写会多出别人家的字节。
//
// 反汇编（switch 5 case，跳表在 0x0802B9FC）：
//   v = 0x192;                       // 默认值，先装进 r1 再分发
//   switch (self[0x34]) {
//   case 0: v = self[0x59] ? 0x152 : 0x192; break;
//   case 1: case 2: v = 0x19E; break;
//   case 3: v = 0x146; break;
//   case 4: v = 0x42;  break;
//   }
//   return v;                        // epilogue: adds r0,r1,#0 / pop {r1} / bx r1
//
// 要点：
//  * `default:` 写在 switch 体最前面 → 默认块(=尾声)内联、case 体外置，且 0x192
//    在分发前就被物化到 r1（case 0 的 0x192 则用 `adds r1,#0x40` 复用）。
//  * case 1/2 必须写成共用体（`case 1: case 2:`），否则是两次 beq。
//  * 0x34 / 0x59 都按字节读（ldrb），所以用 `u8 *` 取偏移最省事。
//
// 验证：钉桩版 try_fn MATCH 0x220 全区间（0x5A + 2 pad + 0x1C6 冻结字节）。
//
// 合并注意：asm 块里 0x0802BA38 之后还有两个冻结函数（共 0x1C6 字节），
// merge_cands / integ._splice 是**整块替换**，所以本文件末尾把那段字节原样带上。


EC SECTION(".ce_0802B9DC") u32 func_0802B9DC(AActorEntity * self)
{
    u8 * p = (u8 *)self;
    u32 v = 0x192;

    switch (p[0x34])
    {
    default:
        break;

    case 0:
        v = (p[0x59] == 0) ? 0x192 : 0x152;
        break;

    case 1:
    case 2:
        v = 0x19E;
        break;

    case 3:
        v = 0x146;
        break;

    case 4:
        v = 0x42;
        break;
    }

    return v;
}

// ==== 冻结尾巴（0x0802BA38 起两个函数，0x1C6 字节；整块替换时必须原样保留）====
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".byte 0xF0, 0xB5, 0x47, 0x46, 0x80, 0xB4, 0x81, 0xB0, 0x06, 0x1C, 0x0B, 0x1C\n"
    ".byte 0x38, 0x30, 0x00, 0x27, 0x01, 0x21, 0x88, 0x46, 0x41, 0x46, 0x01, 0x70, 0x47, 0x70, 0x23, 0x49\n"
    ".byte 0x88, 0x22, 0x52, 0x03, 0x41, 0x60, 0x87, 0x60, 0x42, 0x61, 0x35, 0x69, 0x00, 0x2D, 0x1F, 0xD0\n"
    ".byte 0x68, 0x46, 0x19, 0x1C, 0xE2, 0xF7, 0x50, 0xF8, 0x68, 0x46, 0xE2, 0xF7, 0x67, 0xF8, 0x04, 0x1C\n"
    ".byte 0x24, 0x04, 0x24, 0x0C, 0x28, 0x68, 0x00, 0x68, 0x01, 0x68, 0x49, 0x6E, 0xA7, 0xF0, 0x22, 0xFB\n"
    ".byte 0x01, 0x1C, 0x28, 0x1C, 0xB4, 0x30, 0x22, 0x1C, 0x32, 0xF0, 0x82, 0xFD, 0x28, 0x1C, 0xC8, 0x30\n"
    ".byte 0x41, 0x46, 0x01, 0x70, 0x02, 0x30, 0x07, 0x70, 0x01, 0x30, 0x01, 0x70, 0x01, 0x30, 0x04, 0x80\n"
    ".byte 0x31, 0x1C, 0x34, 0x31, 0x04, 0x20, 0x08, 0x70, 0x01, 0x31, 0x14, 0x20, 0x08, 0x70, 0x30, 0x1C\n"
    ".byte 0x58, 0x30, 0x41, 0x46, 0x01, 0x70, 0x30, 0x1C, 0xFF, 0xF7, 0x8E, 0xFF, 0x01, 0x1C, 0x09, 0x04\n"
    ".byte 0x09, 0x0C, 0x30, 0x1C, 0x06, 0xF0, 0x3C, 0xFA, 0x30, 0x1C, 0x54, 0x30, 0x41, 0x46, 0x01, 0x70\n"
    ".byte 0x01, 0xB0, 0x08, 0xBC, 0x98, 0x46, 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0xF8, 0xFF\n"
    ".byte 0xF0, 0xB5, 0x4F, 0x46, 0x46, 0x46, 0xC0, 0xB4, 0x05, 0x1C, 0x09, 0x04, 0x0E, 0x0C, 0xB1, 0x46\n"
    ".byte 0x12, 0x06, 0x13, 0x0E, 0x56, 0x30, 0x00, 0x21, 0x88, 0x46, 0x00, 0x22, 0x06, 0x80, 0x1E, 0x38\n"
    ".byte 0x01, 0x27, 0x07, 0x70, 0x41, 0x46, 0x41, 0x70, 0xA8, 0x21, 0x49, 0x03, 0x42, 0x60, 0x82, 0x60\n"
    ".byte 0x41, 0x61, 0x2C, 0x69, 0x00, 0x2C, 0x20, 0xD0, 0x00, 0x2B, 0x0A, 0xD1, 0x20, 0x68, 0x00, 0x68\n"
    ".byte 0x01, 0x68, 0x49, 0x6E, 0xA7, 0xF0, 0xCE, 0xFA, 0x01, 0x1C, 0x20, 0x1C, 0xB4, 0x30, 0x32, 0x1C\n"
    ".byte 0x09, 0xE0, 0x20, 0x68, 0x00, 0x68, 0x01, 0x68, 0x89, 0x6E, 0xA7, 0xF0, 0xC3, 0xFA, 0x01, 0x1C\n"
    ".byte 0x20, 0x1C, 0xB4, 0x30, 0x4A, 0x46, 0x32, 0xF0, 0x23, 0xFD, 0x20, 0x1C, 0xC8, 0x30, 0x07, 0x70\n"
    ".byte 0x02, 0x30, 0x41, 0x46, 0x01, 0x70, 0x01, 0x30, 0x07, 0x70, 0x28, 0x1C, 0x34, 0x30, 0x00, 0x24\n"
    ".byte 0x03, 0x21, 0x01, 0x70, 0x14, 0x38, 0x03, 0x78, 0x01, 0x2B, 0x1C, 0xD0, 0x01, 0x2B, 0x02, 0xDC\n"
    ".byte 0x00, 0x2B, 0x21, 0xD0, 0x29, 0xE0, 0x02, 0x2B, 0x02, 0xD0, 0x03, 0x2B, 0x0A, 0xD0, 0x24, 0xE0\n"
    ".byte 0x28, 0x1C, 0x38, 0x30, 0x02, 0x49, 0xC0, 0x22, 0x12, 0x03, 0x41, 0x60, 0x84, 0x60, 0x1B, 0xE0\n"
    ".byte 0x00, 0x00, 0xF6, 0xFF, 0x28, 0x1C, 0x38, 0x30, 0xA0, 0x21, 0x09, 0x03, 0xC0, 0x22, 0x12, 0x03\n"
    ".byte 0x41, 0x60, 0x84, 0x60, 0x10, 0xE0, 0x28, 0x1C, 0x38, 0x30, 0x02, 0x49, 0xC0, 0x22, 0x12, 0x03\n"
    ".byte 0x44, 0x60, 0x08, 0xE0, 0x00, 0x00, 0xF6, 0xFF, 0x28, 0x1C, 0x38, 0x30, 0xA0, 0x21, 0x09, 0x03\n"
    ".byte 0xC0, 0x22, 0x12, 0x03, 0x43, 0x60, 0x81, 0x60, 0x42, 0x61, 0x28, 0x1C, 0x58, 0x30, 0x01, 0x24\n"
    ".byte 0x04, 0x70, 0x28, 0x1C, 0xFF, 0xF7, 0x00, 0xFF, 0x01, 0x1C, 0x09, 0x04, 0x09, 0x0C, 0x28, 0x1C\n"
    ".byte 0x06, 0xF0, 0xAE, 0xF9, 0x28, 0x1C, 0x54, 0x30, 0x04, 0x70, 0x18, 0xBC, 0x98, 0x46, 0xA1, 0x46\n"
    ".byte 0xF0, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00\n"
    ".syntax divided\n");
// 0x0802BBFC — 干净版（逐字节 MATCH；钉桩版见 ../f_0802BBFC.cc）
//
// 细节：三个字段的写入必须写成「子结构上的内联成员函数」——
// `p->unk_0C = ...; p->unk_10 = ...; p->unk_18 = 0;` 直接展开时 agbcc 会把
// 零寄存器后置并跨 case 合并首条存储，导致块布局与 ROM 不同；
// 参数化后两个常量先各自就位（常量→r1、零→r2），末尾 `unk_18 = 0`
// 才会被交叉跳转合并成四条 case 共用的尾部块。
// case 的书写顺序 2,3,1,0 也是 ROM 块序（0 号落在共享尾巴之前，形成 fall-through）。

struct Unk_0802BBFC_38
{
    /* +00 */ STRUCT_PAD(0x00, 0x0C);
    /* +0C */ u32 unk_0C;
    /* +10 */ u32 unk_10;
    /* +14 */ STRUCT_PAD(0x14, 0x18);
    /* +18 */ u32 unk_18;

    void Set(u32 x, u32 y)
    {
        unk_0C = x;
        unk_10 = y;
        unk_18 = 0;
    }
};

struct Entity_0802BBFC : public AActorEntity
{
    Entity_0802BBFC(GameObject * game_object, ActorLocation const & location, u32 arg_2, u32 arg_3);

    /* +30 */ STRUCT_PAD(0x30, 0x34);
    /* +34 */ u8 unk_34;
    /* +35 */ STRUCT_PAD(0x35, 0x38);
    /* +38 */ Unk_0802BBFC_38 unk_38;
    /* +54 */ u8 unk_54;
    /* +55 */ STRUCT_PAD(0x55, 0x58);
    /* +58 */ u8 unk_58;
};

EC u32 func_0802B9DC(AActorEntity * self);

EC SECTION(".ce_0802B9DC") void func_0802BBFC(Entity_0802BBFC * self)
{
    switch (self->facing)
    {
    case 2:
        self->unk_38.Set(0xFFFE5556, 0);
        break;
    case 3:
        self->unk_38.Set(0x0001AAAA, 0);
        break;
    case 1:
        self->unk_38.Set(0, 0xFFFE5556);
        break;
    case 0:
        self->unk_38.Set(0, 0x0001AAAA);
        break;
    }

    self->unk_34 = 1;
    self->unk_58 = 1;

    self->SetAnim((u16)func_0802B9DC(self));

    self->unk_54 = 1;
}
// 0x0802BEFC（object 0xBE9C，48 字节）
EC u32 func_0802B9DC(AActorEntity * self);

EC SECTION(".ce_0802B9DC") void func_0802BC90(AActorEntity * self)
{
    *(u8 *)((char *)self + 0x34) = 2;
    *(u8 *)((char *)self + 0x58) = 1;

    self->SetAnim((u16)func_0802B9DC(self));

    *(u8 *)((char *)self + 0x54) = 1;
}

// 最佳努力版 0x0802BCC0（**未 MATCH**，钉桩版见 ..\/f_0802BCC0.cc）
//
// 剩余差异：+0x0A 起的寄存器分配。原版：r4=arg, r5=1, r6=0, r8=self；
// 本版：r4=1, r5=0, r6=arg, r8=self（代码形状/条数完全一致，只差这一处轮换）。
// 试过的写法见 ..\/NOTES_0802BCC0.txt。

EC void func_080322F4(void * self, void * arg, u32 a, void * table, u32 b, u32 c, u32 d, u32 e, bool f);
EC void func_080A4438(void * p, u32 v, u32 a, void * game_object, u32 b, u32 c, bool d);

struct Unk_0802BCC0_Arg
{
    /* +00 */ void * game_object;
};

struct Unk_0802BCC0
{
    /* +000 */ void * game_object;
    /* +004 */ void * vtable;
    STRUCT_PAD(0x008, 0x08C);
    /* +08C */ u8 unk_8C;
    STRUCT_PAD(0x08D, 0x0CC);
    /* +0CC */ u16 unk_CC;
};

EC SECTION(".ce_0802B9DC") void * func_0802BCC0(Unk_0802BCC0 * self, Unk_0802BCC0_Arg * arg)
{
    func_080322F4(self, arg, 6, (void *)0x080F0A84, 3, 1, 0, 0, 1);

    self->vtable = (void *)0x080E5A84;

    void * game_object = arg->game_object;
    void ** vtable = *(void ***)game_object;
    u32 v = ((u32 (*)(void *)) * (void **)((char *)vtable + 0x64))(game_object);

    void * go = arg->game_object;
    func_080A4438(&self->unk_8C, v, 0, go, 2, 1, 0);

    self->unk_CC = 0xFFFF;

    return self;
}
struct GameObject_38
{
    /* +00 */ STRUCT_PAD(0x00, 0x38);
    /* +38 */ u8 unk_38;
};

struct UnkB4
{
    /* +00 */ u32 unk_00;
};

struct Unk_0802BD34
{
    /* +000 */ GameObject_38 * game_object;
    /* +004 */ STRUCT_PAD(0x004, 0x0B4);
    /* +0B4 */ UnkB4 unk_B4;
    /* +0B8 */ STRUCT_PAD(0x0B8, 0x0C8);
    /* +0C8 */ u8 unk_C8;
    /* +0C9 */ STRUCT_PAD(0x0C9, 0x0CB);
    /* +0CB */ u8 unk_CB;
};

EC void func_080323A0(void * self);
EC u32 func_0805E634(void * p);

EC SECTION(".ce_0802B9DC") void func_0802BD34(Unk_0802BD34 * self)
{
    func_080323A0(self);

    // the pointer local keeps `movs r1,#0` scheduled between the address add and
    // the byte load, as in the original
    u8 * p = &self->game_object->unk_38;
    u32 flag = 0;
    if (*p == 1)
        flag = 1;

    if (!flag)
        return;

    if (self->unk_CB == 0)
    {
        // bit 1 of the result, sign test after shifting it into the sign bit
        if (((i32)func_0805E634(&self->unk_B4) << 30) < 0)
            self->unk_C8 = 1;
    }
    else
    {
        self->unk_CB = 0;
    }
}
/* asm 已抽到 src/code_entities/ce_0802BD78.s */;
/* asm 已抽到 src/code_entities/ce_0802BFA4.s */;
// 0x0802C2DC（object 0xC27C，4 字节）：空函数
EC void func_0802C070()
{
}

/* asm 已抽到 src/code_entities/ce_0802C074.s */;
// 0x0802C5F4 (0xA8) —— 逐字节 MATCH（干净版）
//
// 证据：../f_0802C5F4.cc（钉桩版，168 字节一致）。
//
// 骨架与已 MATCH 的 func_0801FE58 / func_08025564 的 list 循环一致：
//   self->[3C]=10; self->[3D]=20; func_0802A2A4(self);
//   list = game_object->vt[0x14C/4](game_object)
//   do { if (func_08008CD8(*it)) it++; else { entity=*it; goto call; } } while (it!=end);
//   entity = end[-1];
// call: func_08008B74(entity, 0xBC);
//   tool = func_0800E530(*farmer, farmer->unk_5C.GetTool());
//   vt[64/4](self, tool.GetId()==0x4D ? -2 : 0, func_080258A4(self));
//
// 类型：self 的类还没建模，用局部 struct 按偏移还原。
//   UnkEntityList_0802C5F4 与文件里的 EntityList（code_entities.cc:66）布局相同；
//   UnkMethodTable_0802C5F4 对应 +14 指向的方法表。
// func_0802A2A4 的形参用文件里已有的 Unk_0802A2A4*，调用处强转（零开销）。


struct GameObject;
struct Unk_0802A2A4;

struct UnkEntityList_0802C5F4
{
    /* +00 */ void ** begin;
    /* +04 */ void ** end;
};

struct UnkMethodTable_0802C5F4
{
    u8 pad_00[0x64];
    /* +64 */ u32 (*unk_64)(void * self, i32 a, u32 b);
};

struct UnkSelf_0802C5F4
{
    /* +00 */ GameObject * game_object;
    STRUCT_PAD(0x04, 0x14);
    /* +14 */ UnkMethodTable_0802C5F4 * unk_14;
    STRUCT_PAD(0x18, 0x38);
    /* +38 */ Farmer * unk_38;
    /* +3C */ u8 unk_3C;
    /* +3D */ u8 unk_3D;
};

EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);
EC void func_0802A2A4(Unk_0802A2A4 * self);
EC u32 func_080258A4(UnkSelf_0802C5F4 * self);

EC SECTION(".ce_0802C5F4") void func_0802C5F4(UnkSelf_0802C5F4 * self)
{
    self->unk_3C = 10;
    self->unk_3D = 20;

    func_0802A2A4((Unk_0802A2A4 *)self);

    void ** vtable = *(void ***)self->game_object;
    UnkEntityList_0802C5F4 * list =
        ((UnkEntityList_0802C5F4 * (*)(GameObject *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
    func_08008B74(entity, 0xBC);

    Farmer * farmer = self->unk_38;
    Tool tool = func_0800E530(*farmer, farmer->unk_5C.GetTool());

    if (tool.GetId() == 0x4D)
        self->unk_14->unk_64(self, -2, func_080258A4(self));
    else
        self->unk_14->unk_64(self, 0, func_080258A4(self));
}
// Merging note: layout-identical to EntityList (src/code_entities.cc:66);
// replace with EntityList when merging.
struct UnkEntityList_0802C69C
{
    /* +00 */ void ** begin;
    /* +04 */ void ** end;
};

// The class is not modelled yet; it keeps its game object at +00 and the three
// interaction counters at +40..+42.
struct UnkSelf_0802C69C
{
    /* +00 */ void * game_object;
    /* +04 */ STRUCT_PAD(0x04, 0x40);
    /* +40 */ u8 unk_40;
    /* +41 */ u8 unk_41;
    /* +42 */ u8 unk_42;
};

EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);

EC SECTION(".ce_0802C5F4") void func_0802C69C(UnkSelf_0802C69C * self)
{
    if (self->unk_41 != 0 && self->unk_40 < self->unk_41 - 1)
    {
        self->unk_42++;

        if (self->unk_42 == 20)
        {
            self->unk_42 = 0;
            self->unk_40++;

            if (self->unk_40 == 5)
            {
                void ** vtable = *(void ***)self->game_object;
                UnkEntityList_0802C69C * list =
                    ((UnkEntityList_0802C69C * (*)(void *)) * (void **)((char *)vtable + 0x14C))(self->game_object);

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
                func_08008B74(entity, 0xB8);
            }
        }
    }
}
/* asm 已抽到 src/code_entities/ce_0802C718.s */;
/* asm 已抽到 src/code_entities/ce_0802CB60.s */;
/* asm 已抽到 src/code_entities/ce_0802CEEC.s */;
/* asm 已抽到 src/code_entities/ce_0802D330.s */;
// 0x0802D5D8 — 干净版（逐字节 MATCH；钉桩版见 ../f_0802D5D8.cc）
//
// 方向键 → facing 的映射：0x20=左→2、0x10=右→3、0x40=上→1、0x80=下→0，
// 0x3F3 是「有任意输入」的掩码（含 A/B/L/R 位）。
// 第二参数允许为 null（`movs r5,#0 / cmp r1,#0 / beq` 的空指针保护）。

struct Entity_080E64C8;

struct Unk_0802D5D8_Arg
{
    /* +00 */ u32 unk_00;
    /* +04 */ u16 unk_04;
};

struct Entity_0802D5D8 : public AActorEntity
{
    Entity_0802D5D8(GameObject * game_object, ActorLocation const & location, u32 arg_2, u32 arg_3);

    /* +30 */ STRUCT_PAD(0x30, 0x3C);
    /* +3C */ u8 unk_3C;
    /* +3D */ STRUCT_PAD(0x3D, 0xC3);
    /* +C3 */ u8 unk_C3;
};

// 已有的声明签名（src/code_entities.cc），这里照抄，调用处强转
EC void func_0803215C(Entity_080E64C8 * a);

EC SECTION(".ce_0802D5D8") void func_0802D5D8(Entity_0802D5D8 * self, Unk_0802D5D8_Arg * arg)
{
    u32 v = 0;

    if (arg != 0)
        v = arg->unk_04;

    if (self->unk_C3 != 0 || (v & 0x3F3) != 0)
    {
        func_0803215C((Entity_080E64C8 *)self);

        self->unk_3C = 0x18;

        if (v & 0x20)
        {
            if (self->facing != 2)
                self->SetAnimFacing(2);
        }
        else if (v & 0x10)
        {
            if (self->facing != 3)
                self->SetAnimFacing(3);
        }
        else if (v & 0x40)
        {
            if (self->facing != 1)
                self->SetAnimFacing(1);
        }
        else if (v & 0x80)
        {
            if (self->facing != 0)
                self->SetAnimFacing(0);
        }
    }
}
// 0x0802D67C（0xC4）—— 干净版（逐字节 MATCH；钉桩版见 ../f_0802D67C.cc）
//
// 形状要点：
//   * v 的四项 OR 必须拆成**三个独立临时变量**（v1/v2/v3）。每项是独立伪寄存器，
//     `orrs` 的目标寄存器因此逐级迁移 r2 -> r0 -> r4，与 ROM 完全一致；
//     写成单个 `u32 v = a|b|c|d;` 会让 gcc 从第一条起就把累加器钉在 r4，
//     并把 `b` 挤到 r6（push / movs / ldrh 全部错位）。
//   * `b` 在 v1 处死亡，v3 的最终 OR 直接复用 r4 —— 这就是 ROM 里 b/v 共用 r4 的来源。
//   * self+0 是 game_object，+0x140 是**虚调用**（`*(void***)game_object` 取 vtable 再 +0x140）。
//   * 第一个测试是正问 `if (ap[0] & 1)`，其后的 `if (ap[1] & 1)`；两处都按字节取。
//   * self 类型直接复用文件里已有的 `Entity_0802D5D8`（+3C unk_3C / +C3 unk_C3 同布局）。

struct Unk_0802D67C_Arg
{
    /* +0 */ u16 unk_00;
    STRUCT_PAD(0x02, 0x04);
    /* +4 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x08);
    /* +8 */ u16 unk_08;
};

struct UnkLoc_0802D67C
{
    /* +0 */ u32 unk_00;
    /* +4 */ u32 unk_04;
    /* +8 */ u32 unk_08;
};

struct UnkSelf_080257D4;
EC void func_080257D4(UnkSelf_080257D4 * self, u8 arg);

typedef void (*Fn140_0802D67C)(void *, UnkLoc_0802D67C *, u32);

EC SECTION(".ce_0802D5D8") void func_0802D67C(Entity_0802D5D8 * self, Unk_0802D67C_Arg * arg)
{
    UnkLoc_0802D67C loc;
    u32 c = 0;

    loc.unk_08 = 0;

    u32 b = 0;

    if (arg != 0)
    {
        c = arg->unk_00;
        loc.unk_08 = arg->unk_04;
        b = arg->unk_08;
    }

    if (self->unk_C3 != 0)
    {
        self->unk_3C = 0;
        return;
    }

    if (((c << 30) >> 31) | ((c << 22) >> 31))
    {
        if (((b << 25) >> 31) | ((b << 26) >> 31))
        {
            func_080257D4((UnkSelf_080257D4 *)self, 1);
            return;
        }

        u32 v1 = ((b << 24) >> 31) | ((b << 27) >> 31);
        u32 v2 = ((loc.unk_08 << 30) >> 31) | v1;
        u32 v3 = ((loc.unk_08 << 22) >> 31) | v2;

        if (v3 != 0)
        {
            func_080257D4((UnkSelf_080257D4 *)self, 0);
            return;
        }

        u8 * ap = (u8 *)&loc.unk_08;

        if (ap[0] & 1)
        {
            Fn140_0802D67C * slot =
                (Fn140_0802D67C *)((char *)*(void ***)self->game_object + 0x140);

            loc.unk_00 = 0x3CE;
            loc.unk_04 = v3;

            (*slot)(self->game_object, &loc, 0);

            self->unk_3C = v3;
            return;
        }

        if (ap[1] & 1)
            self->unk_3C = 0;

        return;
    }

    self->unk_3C = 0;
}
/* asm 已抽到 src/code_entities/ce_0802D740.s */;
/* asm 已抽到 src/code_entities/ce_0802D984.s */;
// CN 0x0802DC28（0x268 = 616 字节，含尾部 2 字节对齐填充）—— 干净版
// （钉桩版逐字节 MATCH，见 ../f_0802DC28.cc）
//
// 实体动作处理器族的一员（兄弟：0802D5D8 / 0802D67C / 0802D740 / 0802D984）。
// 语义按 arg->unk_00 的 bit1 分流：
//   * bit1 == 0：看手里拿的东西 —— 空手 → func_08025634；否则按 +0x3F 的
//     15/14/其它 分别清状态 / func_0802C5F4 / func_0802C074。
//   * bit1 != 0：先吃东西（HeldItem::GetFood → vt[0x64] → IsDrink），
//     再按方向位 0x10/0x20/0x40/0x80 设 facing；否则按 arg->unk_04 的
//     bit0/bit8/bit9 分别清状态 / 调 game_object 的 vt[0x140] / 走「吃食物」
//     完整流程（消耗一份食物：置状态 15/16、遍历实体表 0x14C、
//     func_08008B74(entity, 101/102)、func_0802A56C、清空 HeldItem）。
//
// 形状要点（都是实测出来的，别改）：
//   * `u8 m;` 这个**掩码变量**是关键：`m = 2; x = c & m;` 再在第二处用
//     `ap[1] & m`。写成两处字面量 2 会让 gcc 把常量重新物化到 r0，
//     与 ROM 的「一次 movs r5,#2 后全程复用」差 3 条指令。`u32 m` 会
//     被塞进 r7 并把整个后段寄存器轮换，只有 `u8 m` 落到 r5。
//   * `if (x == 0) goto elsebody;` + 把 `zero:` 放在主块之后、else 块之前，
//     才能得到 ROM 的块序「主块 / 清状态块 / else 块」。写成 if-else 会把
//     else 块排在清状态块前面（整体差 12 字节位移）。
//   * 三处 `self->unk_3C = 0` 必须共用 `zero:` 标签，跨块合并成一条。
//   * 里层 `Moved`/掩码那处必须用 `u8 t = ap[1] & 1;`，并让 `loc.unk_04`
//     与 `self->unk_3C` 都写 `t`（ROM 里两处都是 `strb r4`）。
//   * `loc` 的写入必须走显式指针 `UnkLoc *ploc = &loc;`，且 `ploc` 的声明
//     放在 `slot` 之后 —— 才会出现 ROM 的 `add r1,sp,#8` 在常量装载之前。
//   * 0x14C 实体表遍历必须按 src 里 func_08025564/080255CC 的写法（do/while
//     + goto + `entity = end[-1]`），且 101/102 两条路径各写一遍（ROM 里是
//     两份完整的遍历，共享尾部在 0x802DE32）。
//   * `EntityList` 已在 src/code_entities.cc 定义，这里不重复定义。



struct Unk_0802DC28_Arg
{
    /* +00 */ u16 unk_00;
    STRUCT_PAD(0x02, 0x04);
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x08);
    /* +08 */ u16 unk_08;
};

struct UnkLoc_0802DC28
{
    /* +00 */ u32 unk_00;
    /* +04 */ u32 unk_04;
};

struct Unk_0802DC28_Vt
{
    STRUCT_PAD(0x00, 0x64);
    /* +64 */ void (*unk_64)(void * self, u32 a, u32 b);
};

typedef void (*Fn140_0802DC28)(void *, UnkLoc_0802DC28 *, u32);

struct Unk_0802DC28_Self
{
    /* +00 */ GameObject * game_object;
    STRUCT_PAD(0x04, 0x14);
    /* +14 */ Unk_0802DC28_Vt * unk_14;
    STRUCT_PAD(0x18, 0x20);
    /* +20 */ u8 unk_20;
    STRUCT_PAD(0x21, 0x38);
    /* +38 */ Farmer * farmer;
    /* +3C */ u8 unk_3C;
    STRUCT_PAD(0x3D, 0x3F);
    /* +3F */ u8 unk_3F;
    STRUCT_PAD(0x40, 0xC3);
    /* +C3 */ u8 unk_C3;
};

// 已有声明的照抄（src/code_entities.cc），避免 integ 报声明冲突。
// 签名与文件里不一致的（func_0800F170 / F1E4 / F370 / 0802C074 / C5F4 /
// C69C / 08025634 / 080257D4）用 asm 别名绕开。
EC u32 GetStaminaGain__C4Food(Food const * self);
EC u32 GetFatigueGain__C4Food(Food const * self);
EC u32 IsDrink__C4Food(Food * self);
EC bool func_0800F368(HeldItem const * self);
EC Food func_0800F1EC(HeldItem const * self);
EC void func_0802A56C(void * self);
EC bool func_08008CD8(void * entity);
EC void func_08008B74(void * entity, u16 value);
EC void SetAnimFacing__12AActorEntityUi(void * self, u32 arg);
EC bool c_0800F170(HeldItem const * self) asm("func_0800F170");
EC HeldItem::Kind c_0800F1E4(HeldItem const * self) asm("func_0800F1E4");
EC void c_0800F370(HeldItem * self) asm("func_0800F370");
EC void c_0802C074(void * self) asm("func_0802C074");
EC void c_0802C5F4(void * self) asm("func_0802C5F4");
EC void c_0802C69C(void * self) asm("func_0802C69C");
EC void c_08025634(void * self) asm("func_08025634");
EC void c_080257D4(void * self, u8 arg) asm("func_080257D4");

EC SECTION(".ce_0802DC28") void func_0802DC28(Unk_0802DC28_Self * self, Unk_0802DC28_Arg * arg)
{
    u32 c = 0;
    u32 d = 0;
    u8 m;
    u8 x;
    UnkLoc_0802DC28 loc;

    if (arg != 0)
    {
        c = arg->unk_00;
        d = arg->unk_04;
    }

    if (self->unk_C3 != 0)
        goto zero;

    m = 2;
    x = c & m;

    if (x == 0)
        goto elsebody;

    {
        if (c_0800F170(&self->farmer->unk_54))
            c_0802C69C(self);

        u32 v1 = ((d << 25) >> 31) | ((d << 24) >> 31);
        u32 v2 = ((d << 26) >> 31) | v1;
        u32 v3 = ((d << 27) >> 31) | v2;

        if (v3 != 0)
        {
            u8 * ap = (u8 *)&d;

            if (ap[0] & 0x20)
            {
                if (self->unk_20 != 2)
                    SetAnimFacing__12AActorEntityUi(self, 2);
                return;
            }

            if (ap[0] & 0x10)
            {
                if (self->unk_20 != 3)
                    SetAnimFacing__12AActorEntityUi(self, 3);
                return;
            }

            if (ap[0] & 0x40)
            {
                if (self->unk_20 != 1)
                    SetAnimFacing__12AActorEntityUi(self, 1);
                return;
            }

            if (ap[0] & 0x80)
            {
                if (self->unk_20 != 0)
                    SetAnimFacing__12AActorEntityUi(self, 0);
            }

            return;
        }

        u8 * ap = (u8 *)&d;
        u8 t = ap[1] & 1;

        if (t)
        {
            self->unk_3C = 0;
            return;
        }

        if (ap[0] & 1)
        {
            Fn140_0802DC28 * slot =
                (Fn140_0802DC28 *)((char *)*(void ***)self->game_object + 0x140);

            UnkLoc_0802DC28 *ploc = &loc;

            ploc->unk_00 = 0x3CE;
            ploc->unk_04 = t;

            (*slot)(self->game_object, ploc, 0);

            self->unk_3C = t;
            return;
        }

        if (ap[1] & m)
        {
            if (c_0800F170(&self->farmer->unk_54))
            {
                c_080257D4(self, 0);
                return;
            }

            if (func_0800F368(&self->farmer->unk_54))
                goto zero;

            if (c_0800F1E4(&self->farmer->unk_54) != 0)
                goto zero;

            Food food = func_0800F1EC(&self->farmer->unk_54);

            Unk_0802DC28_Vt * vt = self->unk_14;
            u32 sta = GetStaminaGain__C4Food(&food);
            u32 fat = GetFatigueGain__C4Food(&food);

            vt->unk_64(self, sta, fat);

            if (IsDrink__C4Food(&food) == 0)
            {
                self->unk_3C = 15;

                EntityList * list =
                    ((EntityList * (*)(GameObject *)) * (void **)((char *)*(void ***)self->game_object + 0x14C))(self->game_object);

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
                            goto call1;
                        }
                    } while (it != end);
                }

                entity = end[-1];

            call1:
                func_08008B74(entity, 101);
            }
            else
            {
                self->unk_3C = 16;

                EntityList * list =
                    ((EntityList * (*)(GameObject *)) * (void **)((char *)*(void ***)self->game_object + 0x14C))(self->game_object);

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
                            goto call2;
                        }
                    } while (it != end);
                }

                entity = end[-1];

            call2:
                func_08008B74(entity, 102);
            }

            func_0802A56C(self);
            c_0800F370(&self->farmer->unk_54);
        }
    }

    return;

zero:
    self->unk_3C = 0;
    return;

elsebody:
    if (!c_0800F170(&self->farmer->unk_54))
    {
        c_08025634(self);
        return;
    }

    if (self->unk_3F == 15)
        self->unk_3C = 0;
    else if (self->unk_3F == 14)
        c_0802C5F4(self);
    else
        c_0802C074(self);
}
// 尾部（0x0802DE90 起）整体留在 .text；这里强制复位，
// 否则下面的汇编/函数会继承上一个 .section
asm(".text\n");

asm(".syntax unified\n"
    ".align 2, 0\n"
    ".globl func_0802DE90\n"
    ".thumb_func\n"
    "func_0802DE90:\n"
    "push {r4, r5, r6, r7, lr}\n"
    "mov r7, sl\n"
    "mov r6, sb\n"
    "mov r5, r8\n"
    "push {r5, r6, r7}\n"
    "sub sp, #0x84\n"
    "adds r7, r0, #0\n"
    "movs r2, #0\n"
    "str r2, [sp, #0x28]\n"
    "cmp r1, #0\n"
    "beq .L0802E118\n"
    "ldrh r2, [r1]\n"
    "ldrh r0, [r1, #4]\n"
    "str r0, [sp, #0x28]\n"
    ".L0802E118:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0xc3\n"
    "ldrb r4, [r0]\n"
    "cmp r4, #0\n"
    "beq .L0802E12E\n"
    "adds r1, r7, #0\n"
    "adds r1, #0x3c\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "bl .L0802EBE6\n"
    ".L0802E12E:\n"
    "movs r5, #1\n"
    "adds r0, r5, #0\n"
    "ands r0, r2\n"
    "cmp r0, #0\n"
    "beq .L0802E1BA\n"
    "add r2, sp, #0x28\n"
    "ldrb r1, [r2]\n"
    "movs r3, #2\n"
    "adds r0, r3, #0\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "beq .L0802E170\n"
    "ldr r0, [r7]\n"
    "ldr r3, [r0]\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #1\n"
    "adds r3, r3, r1\n"
    "add r1, sp, #0x20\n"
    "ldr r2, .L0802E16C @ =0x000003CE\n"
    "str r2, [sp, #0x20]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r3]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x3c\n"
    "strb r4, [r0]\n"
    "bl .L0802EBE6\n"
    ".align 2, 0\n"
    ".L0802E16C: .4byte 0x000003CE\n"
    ".L0802E170:\n"
    "ldrb r1, [r2, #1]\n"
    "adds r0, r3, #0\n"
    "ands r0, r1\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r2, r0, #0x18\n"
    "cmp r2, #0\n"
    "beq .L0802E1A4\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E198\n"
    "adds r0, r7, #0\n"
    "movs r1, #1\n"
    "bl func_08025564\n"
    "bl .L0802EBE6\n"
    ".L0802E198:\n"
    "adds r0, r7, #0\n"
    "movs r1, #0\n"
    "bl func_080255CC\n"
    "bl .L0802EBE6\n"
    ".L0802E1A4:\n"
    "adds r0, r5, #0\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "bne .L0802E1B0\n"
    "bl .L0802EBE6\n"
    ".L0802E1B0:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x3c\n"
    "strb r2, [r0]\n"
    "bl .L0802EBE6\n"
    ".L0802E1BA:\n"
    "adds r5, r7, #0\n"
    "adds r5, #0x3c\n"
    "strb r0, [r5]\n"
    "ldr r2, [r7]\n"
    "mov sb, r2\n"
    "mov r0, sp\n"
    "adds r1, r7, #0\n"
    "bl GetLocation__C7AEntity\n"
    "mov r3, sp\n"
    "str r3, [sp, #0x68]\n"
    "adds r4, r7, #0\n"
    "adds r4, #0x20\n"
    "ldrb r2, [r4]\n"
    "add r0, sp, #0x2c\n"
    "adds r1, r7, #0\n"
    "bl func_0802A92C\n"
    "ldr r0, [sp, #0x2c]\n"
    "ldr r1, [sp, #0x30]\n"
    "str r0, [sp, #0x34]\n"
    "str r1, [sp, #0x38]\n"
    "add r2, sp, #0x34\n"
    "mov r1, sb\n"
    "ldr r0, [r1]\n"
    "movs r3, #0x9a\n"
    "lsls r3, r3, #1\n"
    "adds r0, r0, r3\n"
    "ldr r3, [r0]\n"
    "mov r0, sb\n"
    "mov r1, sp\n"
    "bl _call_via_r3\n"
    "adds r6, r0, #0\n"
    "movs r0, #0\n"
    "str r0, [sp, #0x6c]\n"
    "movs r1, #0\n"
    "str r1, [sp, #0x70]\n"
    "adds r0, r6, #0\n"
    "subs r0, #0x2b\n"
    "str r5, [sp, #0x7c]\n"
    "str r4, [sp, #0x78]\n"
    "cmp r0, #0x39\n"
    "bls .L0802E214\n"
    "b .L0802E792\n"
    ".L0802E214:\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L0802E220 @ =.L0802E224\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L0802E220: .4byte .L0802E224\n"
    ".L0802E224: @ jump table\n"
    ".4byte .L0802E516 @ case 0\n"
    ".4byte .L0802E30C @ case 1\n"
    ".4byte .L0802E792 @ case 2\n"
    ".4byte .L0802E60C @ case 3\n"
    ".4byte .L0802E60C @ case 4\n"
    ".4byte .L0802E60C @ case 5\n"
    ".4byte .L0802E60C @ case 6\n"
    ".4byte .L0802E60C @ case 7\n"
    ".4byte .L0802E60C @ case 8\n"
    ".4byte .L0802E60C @ case 9\n"
    ".4byte .L0802E60C @ case 10\n"
    ".4byte .L0802E65A @ case 11\n"
    ".4byte .L0802E65A @ case 12\n"
    ".4byte .L0802E65A @ case 13\n"
    ".4byte .L0802E65A @ case 14\n"
    ".4byte .L0802E65A @ case 15\n"
    ".4byte .L0802E65A @ case 16\n"
    ".4byte .L0802E65A @ case 17\n"
    ".4byte .L0802E65A @ case 18\n"
    ".4byte .L0802E65A @ case 19\n"
    ".4byte .L0802E65A @ case 20\n"
    ".4byte .L0802E65A @ case 21\n"
    ".4byte .L0802E65A @ case 22\n"
    ".4byte .L0802E65A @ case 23\n"
    ".4byte .L0802E65A @ case 24\n"
    ".4byte .L0802E65A @ case 25\n"
    ".4byte .L0802E65A @ case 26\n"
    ".4byte .L0802E792 @ case 27\n"
    ".4byte .L0802E792 @ case 28\n"
    ".4byte .L0802E792 @ case 29\n"
    ".4byte .L0802E792 @ case 30\n"
    ".4byte .L0802E55C @ case 31\n"
    ".4byte .L0802E740 @ case 32\n"
    ".4byte .L0802E680 @ case 33\n"
    ".4byte .L0802E680 @ case 34\n"
    ".4byte .L0802E680 @ case 35\n"
    ".4byte .L0802E680 @ case 36\n"
    ".4byte .L0802E680 @ case 37\n"
    ".4byte .L0802E680 @ case 38\n"
    ".4byte .L0802E680 @ case 39\n"
    ".4byte .L0802E680 @ case 40\n"
    ".4byte .L0802E792 @ case 41\n"
    ".4byte .L0802E792 @ case 42\n"
    ".4byte .L0802E792 @ case 43\n"
    ".4byte .L0802E792 @ case 44\n"
    ".4byte .L0802E792 @ case 45\n"
    ".4byte .L0802E792 @ case 46\n"
    ".4byte .L0802E792 @ case 47\n"
    ".4byte .L0802E792 @ case 48\n"
    ".4byte .L0802E792 @ case 49\n"
    ".4byte .L0802E792 @ case 50\n"
    ".4byte .L0802E792 @ case 51\n"
    ".4byte .L0802E792 @ case 52\n"
    ".4byte .L0802E792 @ case 53\n"
    ".4byte .L0802E792 @ case 54\n"
    ".4byte .L0802E792 @ case 55\n"
    ".4byte .L0802E792 @ case 56\n"
    ".4byte .L0802E7BA @ case 57\n"
    ".L0802E30C:\n"
    "ldr r0, [r7, #0x34]\n"
    "adds r0, #0x14\n"
    "bl GetHorse__4Farm\n"
    "bl GetGrowthStage__C5Horse\n"
    "cmp r0, #1\n"
    "beq .L0802E31E\n"
    "b .L0802E510\n"
    ".L0802E31E:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E32E\n"
    "b .L0802E486\n"
    ".L0802E32E:\n"
    "ldrh r2, [r7, #4]\n"
    "add r3, sp, #8\n"
    "mov r8, r3\n"
    "mov r5, sb\n"
    "ldr r1, [r5]\n"
    "mov r0, r8\n"
    "ldr r3, [r1, #0x34]\n"
    "mov r1, sb\n"
    "bl _call_via_r3\n"
    "movs r0, #0xa\n"
    "ldrsh r5, [r7, r0]\n"
    "movs r1, #0xe\n"
    "ldrsh r4, [r7, r1]\n"
    "add r1, sp, #0x3c\n"
    "subs r0, r5, #7\n"
    "strh r0, [r1]\n"
    "adds r0, r4, #0\n"
    "subs r0, #9\n"
    "strh r0, [r1, #2]\n"
    "adds r0, r5, #7\n"
    "strh r0, [r1, #4]\n"
    "adds r0, r4, #5\n"
    "strh r0, [r1, #6]\n"
    "ldr r0, [sp, #0x3c]\n"
    "ldr r1, [sp, #0x40]\n"
    "str r0, [sp, #0x44]\n"
    "str r1, [sp, #0x48]\n"
    "add r6, sp, #0x44\n"
    "mov r0, r8\n"
    "adds r1, r6, #0\n"
    "bl func_080ABAA8\n"
    "movs r2, #1\n"
    "mov sl, r2\n"
    "mov r3, sl\n"
    "eors r0, r3\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E3C0\n"
    "add r0, sp, #0x4c\n"
    "mov r1, r8\n"
    "adds r2, r6, #0\n"
    "bl func_080244B8\n"
    "ldr r0, [sp, #0x4c]\n"
    "str r0, [sp, #0x50]\n"
    "add r1, sp, #0x50\n"
    "movs r2, #0\n"
    "ldrsh r0, [r1, r2]\n"
    "adds r5, r5, r0\n"
    "movs r3, #2\n"
    "ldrsh r0, [r1, r3]\n"
    "adds r4, r4, r0\n"
    "add r1, sp, #0x54\n"
    "subs r0, r5, #7\n"
    "strh r0, [r1]\n"
    "adds r0, r4, #0\n"
    "subs r0, #9\n"
    "strh r0, [r1, #2]\n"
    "adds r0, r5, #7\n"
    "strh r0, [r1, #4]\n"
    "adds r0, r4, #5\n"
    "strh r0, [r1, #6]\n"
    "mov r0, r8\n"
    "bl func_080ABAA8\n"
    "mov r1, sl\n"
    "eors r0, r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E3C0\n"
    "b .L0802E7BA\n"
    ".L0802E3C0:\n"
    "lsls r6, r5, #0x10\n"
    "lsls r4, r4, #0x10\n"
    "mov r8, r4\n"
    "mov r2, sb\n"
    "ldr r0, [r2]\n"
    "ldr r2, [r0, #0x40]\n"
    "mov r0, sb\n"
    "movs r1, #0x2c\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "bl func_08021C74\n"
    "str r6, [r4, #8]\n"
    "mov r3, r8\n"
    "str r3, [r4, #0xc]\n"
    "movs r5, #0\n"
    "str r5, [r4, #0x18]\n"
    "str r5, [r4, #0x1c]\n"
    "ldr r1, [sp, #0x78]\n"
    "ldrb r0, [r1]\n"
    "cmp r0, #1\n"
    "beq .L0802E402\n"
    "cmp r0, #1\n"
    "bgt .L0802E3F8\n"
    "cmp r0, #0\n"
    "beq .L0802E416\n"
    "b .L0802E450\n"
    ".L0802E3F8:\n"
    "cmp r0, #2\n"
    "beq .L0802E42A\n"
    "cmp r0, #3\n"
    "beq .L0802E43E\n"
    "b .L0802E450\n"
    ".L0802E402:\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #3\n"
    "beq .L0802E450\n"
    "adds r0, r4, #0\n"
    "movs r1, #3\n"
    "bl SetAnimFacing__12AActorEntityUi\n"
    "b .L0802E450\n"
    ".L0802E416:\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #2\n"
    "beq .L0802E450\n"
    "adds r0, r4, #0\n"
    "movs r1, #2\n"
    "bl SetAnimFacing__12AActorEntityUi\n"
    "b .L0802E450\n"
    ".L0802E42A:\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #1\n"
    "beq .L0802E450\n"
    "adds r0, r4, #0\n"
    "movs r1, #1\n"
    "bl SetAnimFacing__12AActorEntityUi\n"
    "b .L0802E450\n"
    ".L0802E43E:\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L0802E450\n"
    "adds r0, r4, #0\n"
    "movs r1, #0\n"
    "bl SetAnimFacing__12AActorEntityUi\n"
    ".L0802E450:\n"
    "ldr r0, [r7, #8]\n"
    "adds r5, r7, #0\n"
    "adds r5, #0xb8\n"
    "subs r0, r6, r0\n"
    "movs r1, #0x18\n"
    "bl __divsi3\n"
    "str r0, [r5]\n"
    "ldr r0, [r7, #0xc]\n"
    "adds r4, r7, #0\n"
    "adds r4, #0xbc\n"
    "mov r2, r8\n"
    "subs r0, r2, r0\n"
    "movs r1, #0x18\n"
    "bl __divsi3\n"
    "str r0, [r4]\n"
    "ldr r0, [r5]\n"
    "str r0, [r7, #0x18]\n"
    "ldr r0, [r4]\n"
    "str r0, [r7, #0x1c]\n"
    "movs r3, #1\n"
    "str r3, [sp, #0x70]\n"
    "movs r0, #0x22\n"
    "ldr r5, [sp, #0x7c]\n"
    "strb r0, [r5]\n"
    "b .L0802E7BA\n"
    ".L0802E486:\n"
    "adds r0, r7, #0\n"
    "bl func_08026058\n"
    "add r4, sp, #0x5c\n"
    "strb r0, [r4]\n"
    "adds r0, r4, #0\n"
    "bl GetPrice__C7Product\n"
    "cmp r0, #0\n"
    "bne .L0802E49C\n"
    "b .L0802E7BA\n"
    ".L0802E49C:\n"
    "ldr r5, [r7]\n"
    "ldr r0, [r5]\n"
    "movs r1, #0xae\n"
    "lsls r1, r1, #1\n"
    "adds r0, r0, r1\n"
    "ldr r2, [r0]\n"
    "adds r0, r5, #0\n"
    "adds r1, r4, #0\n"
    "bl _call_via_r2\n"
    "movs r0, #0xe\n"
    "ldr r2, [sp, #0x7c]\n"
    "strb r0, [r2]\n"
    "movs r3, #1\n"
    "str r3, [sp, #0x70]\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r5, #0\n"
    "movs r1, #0x2c\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "cmp r4, #0\n"
    "beq .L0802E4E4\n"
    "ldr r0, [r4, #0x14]\n"
    "adds r0, #0x88\n"
    "ldr r2, [r0]\n"
    "adds r0, r4, #0\n"
    "movs r1, #0x3c\n"
    "bl _call_via_r2\n"
    "adds r0, r4, #0\n"
    "movs r1, #5\n"
    "movs r2, #0\n"
    "bl func_08032118\n"
    ".L0802E4E4:\n"
    "ldr r0, [r5]\n"
    "movs r1, #0xa6\n"
    "lsls r1, r1, #1\n"
    "adds r0, r0, r1\n"
    "ldr r1, [r0]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802E5F6\n"
    ".L0802E4FC:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802E57E\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802E4FC\n"
    "b .L0802E5F6\n"
    ".L0802E510:\n"
    "movs r2, #9\n"
    "str r2, [sp, #0x6c]\n"
    "b .L0802E7BA\n"
    ".L0802E516:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E526\n"
    "b .L0802E7BA\n"
    ".L0802E526:\n"
    "ldr r4, [r7]\n"
    "ldr r0, [r4]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r4, #0\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "adds r1, r0, #0\n"
    "cmp r1, #0\n"
    "beq .L0802E548\n"
    "ldr r0, [r1, #0x14]\n"
    "adds r0, #0x88\n"
    "ldr r2, [r0]\n"
    "adds r0, r1, #0\n"
    "movs r1, #0x3c\n"
    "bl _call_via_r2\n"
    ".L0802E548:\n"
    "ldr r0, [r4]\n"
    "ldr r2, [r0, #0x3c]\n"
    "adds r0, r4, #0\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "adds r0, r7, #0\n"
    "bl func_08025BCC\n"
    "b .L0802EBE6\n"
    ".L0802E55C:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802E582\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x3c]\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "adds r0, r7, #0\n"
    "bl func_08025D58\n"
    "b .L0802EBE6\n"
    ".L0802E57E:\n"
    "ldr r0, [r4]\n"
    "b .L0802E5FA\n"
    ".L0802E582:\n"
    "adds r0, r7, #0\n"
    "bl func_08026058\n"
    "mov r4, sp\n"
    "adds r4, #0x5d\n"
    "strb r0, [r4]\n"
    "adds r0, r4, #0\n"
    "bl GetPrice__C7Product\n"
    "cmp r0, #0\n"
    "bne .L0802E59A\n"
    "b .L0802E7BA\n"
    ".L0802E59A:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "movs r1, #0x4a\n"
    "bl _call_via_r2\n"
    "adds r5, r0, #0\n"
    "ldr r0, [r5, #0x18]\n"
    "bl func_0800FFB0\n"
    "movs r1, #0\n"
    "cmp r0, #0x1e\n"
    "bne .L0802E5B6\n"
    "movs r1, #1\n"
    ".L0802E5B6:\n"
    "cmp r1, #0\n"
    "bne .L0802E602\n"
    "adds r0, r5, #0\n"
    "adds r1, r4, #0\n"
    "bl func_08037C48\n"
    "movs r0, #0xe\n"
    "ldr r3, [sp, #0x7c]\n"
    "strb r0, [r3]\n"
    "movs r5, #1\n"
    "str r5, [sp, #0x70]\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0xa6\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802E5F6\n"
    ".L0802E5E4:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802E57E\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802E5E4\n"
    ".L0802E5F6:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802E5FA:\n"
    "movs r1, #0x6e\n"
    "bl func_08008B74\n"
    "b .L0802E7BA\n"
    ".L0802E602:\n"
    "ldr r3, .L0802E608 @ =0x000003CD\n"
    "str r3, [sp, #0x6c]\n"
    "b .L0802E7BA\n"
    ".align 2, 0\n"
    ".L0802E608: .4byte 0x000003CD\n"
    ".L0802E60C:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E61C\n"
    "b .L0802E7BA\n"
    ".L0802E61C:\n"
    "ldr r4, [r7]\n"
    "ldr r0, [r4]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r4, #0\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "adds r1, r0, #0\n"
    "cmp r1, #0\n"
    "beq .L0802E63E\n"
    "ldr r0, [r1, #0x14]\n"
    "adds r0, #0x88\n"
    "ldr r2, [r0]\n"
    "adds r0, r1, #0\n"
    "movs r1, #0x3c\n"
    "bl _call_via_r2\n"
    ".L0802E63E:\n"
    "ldr r0, [r4]\n"
    "ldr r2, [r0, #0x3c]\n"
    "adds r0, r4, #0\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "adds r1, r6, #0\n"
    "subs r1, #0x2e\n"
    "lsls r1, r1, #0x18\n"
    "lsrs r1, r1, #0x18\n"
    "adds r0, r7, #0\n"
    "bl func_08025C90\n"
    "b .L0802EBE6\n"
    ".L0802E65A:\n"
    "adds r1, r6, #0\n"
    "subs r1, #0x36\n"
    "adds r0, r7, #0\n"
    "adds r0, #0xb1\n"
    "strb r1, [r0]\n"
    "ldr r0, [r7, #0x34]\n"
    "movs r5, #0xbe\n"
    "lsls r5, r5, #3\n"
    "adds r0, r0, r5\n"
    "bl GetCow__4BarnUi\n"
    "movs r1, #0xd\n"
    "str r1, [sp, #0x6c]\n"
    "cmp r0, #0\n"
    "bne .L0802E67A\n"
    "b .L0802E7BA\n"
    ".L0802E67A:\n"
    "movs r2, #8\n"
    "str r2, [sp, #0x6c]\n"
    "b .L0802E7BA\n"
    ".L0802E680:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E690\n"
    "b .L0802E7BA\n"
    ".L0802E690:\n"
    "adds r4, r6, #0\n"
    "subs r4, #0x4c\n"
    "ldr r0, [r7, #0x34]\n"
    "movs r3, #0x82\n"
    "lsls r3, r3, #3\n"
    "adds r0, r0, r3\n"
    "adds r1, r4, #0\n"
    "bl GetEgg__C4CoopUi\n"
    "cmp r0, #0\n"
    "bne .L0802E6A8\n"
    "b .L0802E7BA\n"
    ".L0802E6A8:\n"
    "ldrb r0, [r0, #6]\n"
    "lsls r0, r0, #0x1d\n"
    "lsrs r0, r0, #0x1d\n"
    "movs r5, #0xf\n"
    "mov r8, r5\n"
    "cmp r0, #5\n"
    "bhi .L0802E6FC\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L0802E6C0 @ =.L0802E6C4\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L0802E6C0: .4byte .L0802E6C4\n"
    ".L0802E6C4: @ jump table\n"
    ".4byte .L0802E6DC @ case 0\n"
    ".4byte .L0802E6E0 @ case 1\n"
    ".4byte .L0802E6E6 @ case 2\n"
    ".4byte .L0802E6EC @ case 3\n"
    ".4byte .L0802E6F2 @ case 4\n"
    ".4byte .L0802E6F8 @ case 5\n"
    ".L0802E6DC:\n"
    "movs r0, #0xf\n"
    "b .L0802E6FA\n"
    ".L0802E6E0:\n"
    "movs r1, #0x10\n"
    "mov r8, r1\n"
    "b .L0802E6FC\n"
    ".L0802E6E6:\n"
    "movs r2, #0x11\n"
    "mov r8, r2\n"
    "b .L0802E6FC\n"
    ".L0802E6EC:\n"
    "movs r3, #0x12\n"
    "mov r8, r3\n"
    "b .L0802E6FC\n"
    ".L0802E6F2:\n"
    "movs r5, #0x13\n"
    "mov r8, r5\n"
    "b .L0802E6FC\n"
    ".L0802E6F8:\n"
    "movs r0, #0x14\n"
    ".L0802E6FA:\n"
    "mov r8, r0\n"
    ".L0802E6FC:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x3c]\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "ldr r0, [r7, #0x34]\n"
    "movs r1, #0x82\n"
    "lsls r1, r1, #3\n"
    "adds r0, r0, r1\n"
    "adds r1, r4, #0\n"
    "bl method_0800C9B8__4CoopUi\n"
    "add r5, sp, #8\n"
    "add r4, sp, #0xc\n"
    "adds r0, r4, #0\n"
    "mov r1, r8\n"
    "bl __4FoodUi\n"
    "ldrb r1, [r4]\n"
    "mov r0, sp\n"
    "adds r0, #0xd\n"
    "ldrb r0, [r0]\n"
    "lsls r0, r0, #8\n"
    "orrs r0, r1\n"
    "mov r1, sp\n"
    "adds r1, #0xe\n"
    "ldrb r1, [r1]\n"
    "lsls r1, r1, #0x10\n"
    "orrs r1, r0\n"
    "adds r0, r5, #0\n"
    "bl __12RucksackItemG4Food\n"
    "b .L0802E786\n"
    ".L0802E740:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802E7BA\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "movs r1, #0x4b\n"
    "bl _call_via_r2\n"
    "bl func_08037E9C\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802E7BA\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x3c]\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "add r5, sp, #8\n"
    "mov r4, sp\n"
    "adds r4, #0x5e\n"
    "adds r0, r4, #0\n"
    "movs r1, #0x35\n"
    "bl __7ArticleUi\n"
    "ldrb r1, [r4]\n"
    "adds r0, r5, #0\n"
    "bl __12RucksackItemG7Article\n"
    ".L0802E786:\n"
    "adds r0, r7, #0\n"
    "adds r1, r5, #0\n"
    "movs r2, #0\n"
    "bl func_08025EE4\n"
    "b .L0802EBE6\n"
    ".L0802E792:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0x96\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r2, [r1]\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r2\n"
    "adds r2, r0, #0\n"
    "cmp r2, #0\n"
    "beq .L0802E7BA\n"
    "ldr r0, [r2, #0x14]\n"
    "ldr r1, [r0, #0x34]\n"
    "adds r0, r2, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x10\n"
    "lsrs r0, r0, #0x10\n"
    "str r0, [sp, #0x6c]\n"
    ".L0802E7BA:\n"
    "ldr r3, [sp, #0x70]\n"
    "cmp r3, #0\n"
    "beq .L0802E7C2\n"
    "b .L0802EBE6\n"
    ".L0802E7C2:\n"
    "ldr r5, [sp, #0x6c]\n"
    "cmp r5, #0\n"
    "beq .L0802E7CA\n"
    "b .L0802E906\n"
    ".L0802E7CA:\n"
    "add r4, sp, #8\n"
    "adds r0, r4, #0\n"
    "ldr r1, [sp, #0x68]\n"
    "movs r2, #6\n"
    "bl memcpy\n"
    "ldr r1, [sp, #0x78]\n"
    "ldrb r0, [r1]\n"
    "adds r1, r0, #0\n"
    "cmp r0, #1\n"
    "beq .L0802E7F4\n"
    "cmp r0, #1\n"
    "bgt .L0802E7EA\n"
    "cmp r0, #0\n"
    "beq .L0802E83C\n"
    "b .L0802E89A\n"
    ".L0802E7EA:\n"
    "cmp r1, #2\n"
    "beq .L0802E87C\n"
    "cmp r1, #3\n"
    "beq .L0802E886\n"
    "b .L0802E89A\n"
    ".L0802E7F4:\n"
    "mov r2, sp\n"
    "ldrb r3, [r2, #0xb]\n"
    "lsrs r0, r3, #2\n"
    "ldrh r1, [r2, #0xc]\n"
    "ldr r4, .L0802E830 @ =0x000003FF\n"
    "ands r1, r4\n"
    "lsls r1, r1, #6\n"
    "orrs r1, r0\n"
    "lsls r1, r1, #0x10\n"
    "ldr r5, .L0802E834 @ =0xFFF00000\n"
    "adds r1, r1, r5\n"
    "lsrs r2, r1, #0x10\n"
    "movs r0, #0x3f\n"
    "ands r2, r0\n"
    "lsls r2, r2, #2\n"
    "movs r0, #3\n"
    "ands r0, r3\n"
    "orrs r0, r2\n"
    "mov r2, sp\n"
    "strb r0, [r2, #0xb]\n"
    "lsrs r1, r1, #0x16\n"
    "ands r1, r4\n"
    "ldrh r2, [r2, #0xc]\n"
    "ldr r0, .L0802E838 @ =0xFFFFFC00\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "mov r3, sp\n"
    "strh r0, [r3, #0xc]\n"
    "b .L0802E89A\n"
    ".align 2, 0\n"
    ".L0802E830: .4byte 0x000003FF\n"
    ".L0802E834: .4byte 0xFFF00000\n"
    ".L0802E838: .4byte 0xFFFFFC00\n"
    ".L0802E83C:\n"
    "mov r5, sp\n"
    "ldrb r3, [r5, #0xb]\n"
    "lsrs r0, r3, #2\n"
    "ldrh r1, [r5, #0xc]\n"
    "ldr r4, .L0802E874 @ =0x000003FF\n"
    "ands r1, r4\n"
    "lsls r1, r1, #6\n"
    "orrs r1, r0\n"
    "lsls r1, r1, #0x10\n"
    "movs r0, #0x80\n"
    "lsls r0, r0, #0xd\n"
    "adds r1, r1, r0\n"
    "lsrs r2, r1, #0x10\n"
    "movs r0, #0x3f\n"
    "ands r2, r0\n"
    "lsls r2, r2, #2\n"
    "movs r0, #3\n"
    "ands r0, r3\n"
    "orrs r0, r2\n"
    "strb r0, [r5, #0xb]\n"
    "lsrs r1, r1, #0x16\n"
    "ands r1, r4\n"
    "ldrh r2, [r5, #0xc]\n"
    "ldr r0, .L0802E878 @ =0xFFFFFC00\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strh r0, [r5, #0xc]\n"
    "b .L0802E89A\n"
    ".align 2, 0\n"
    ".L0802E874: .4byte 0x000003FF\n"
    ".L0802E878: .4byte 0xFFFFFC00\n"
    ".L0802E87C:\n"
    "ldr r0, [sp, #8]\n"
    "lsls r1, r0, #6\n"
    "asrs r1, r1, #0x10\n"
    "subs r1, #0x10\n"
    "b .L0802E88E\n"
    ".L0802E886:\n"
    "ldr r0, [sp, #8]\n"
    "lsls r1, r0, #6\n"
    "asrs r1, r1, #0x10\n"
    "adds r1, #0x10\n"
    ".L0802E88E:\n"
    "lsls r1, r1, #0x10\n"
    "lsrs r1, r1, #6\n"
    "ldr r2, .L0802E8EC @ =0xFC0003FF\n"
    "ands r2, r0\n"
    "orrs r2, r1\n"
    "str r2, [sp, #8]\n"
    ".L0802E89A:\n"
    "ldrh r2, [r7, #4]\n"
    "ldr r1, [r7]\n"
    "add r4, sp, #0x14\n"
    "ldr r3, [r1]\n"
    "adds r0, r4, #0\n"
    "ldr r3, [r3, #0x34]\n"
    "bl _call_via_r3\n"
    "ldr r0, [sp, #8]\n"
    "lsls r0, r0, #6\n"
    "asrs r5, r0, #0x13\n"
    "mov r1, sp\n"
    "ldrb r2, [r1, #0xb]\n"
    "lsrs r2, r2, #2\n"
    "ldrh r0, [r1, #0xc]\n"
    "ldr r1, .L0802E8F0 @ =0x000003FF\n"
    "ands r0, r1\n"
    "lsls r0, r0, #6\n"
    "orrs r0, r2\n"
    "lsls r0, r0, #0x10\n"
    "asrs r3, r0, #0x13\n"
    "ldr r2, [sp, #0x14]\n"
    "ldrh r0, [r4, #8]\n"
    "cmp r2, #0\n"
    "beq .L0802E8F4\n"
    "cmp r5, r0\n"
    "bhi .L0802E8F4\n"
    "ldrh r1, [r4, #0xa]\n"
    "cmp r3, r1\n"
    "bhi .L0802E8F4\n"
    "ldr r1, [r4, #4]\n"
    "muls r0, r3, r0\n"
    "adds r0, r0, r5\n"
    "cmp r1, #0\n"
    "beq .L0802E8E4\n"
    "adds r0, r1, r0\n"
    "ldrb r0, [r0]\n"
    ".L0802E8E4:\n"
    "lsls r0, r0, #2\n"
    "adds r0, r2, r0\n"
    "b .L0802E8F6\n"
    ".align 2, 0\n"
    ".L0802E8EC: .4byte 0xFC0003FF\n"
    ".L0802E8F0: .4byte 0x000003FF\n"
    ".L0802E8F4:\n"
    "movs r0, #0\n"
    ".L0802E8F6:\n"
    "cmp r0, #0\n"
    "beq .L0802E900\n"
    "ldr r0, [r0]\n"
    "lsrs r0, r0, #0x11\n"
    "str r0, [sp, #0x6c]\n"
    ".L0802E900:\n"
    "ldr r2, [sp, #0x6c]\n"
    "cmp r2, #0\n"
    "beq .L0802E928\n"
    ".L0802E906:\n"
    "ldr r0, [r7]\n"
    "ldr r2, [r0]\n"
    "movs r3, #0xa0\n"
    "lsls r3, r3, #1\n"
    "adds r2, r2, r3\n"
    "add r1, sp, #0x60\n"
    "movs r4, #0\n"
    "ldr r5, [sp, #0x6c]\n"
    "str r5, [sp, #0x60]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "ldr r0, [sp, #0x7c]\n"
    "strb r4, [r0]\n"
    "b .L0802EBE6\n"
    ".L0802E928:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r5, r0, #0x18\n"
    "cmp r5, #0\n"
    "beq .L0802E93A\n"
    "b .L0802EB14\n"
    ".L0802E93A:\n"
    "adds r0, r7, #0\n"
    "bl func_0802A574\n"
    "cmp r0, #1\n"
    "beq .L0802E9E8\n"
    "cmp r0, #1\n"
    "bgt .L0802E94E\n"
    "cmp r0, #0\n"
    "beq .L0802E95C\n"
    "b .L0802EBE6\n"
    ".L0802E94E:\n"
    "cmp r0, #2\n"
    "bne .L0802E954\n"
    "b .L0802EBE6\n"
    ".L0802E954:\n"
    "cmp r0, #3\n"
    "bne .L0802E95A\n"
    "b .L0802EA86\n"
    ".L0802E95A:\n"
    "b .L0802EBE6\n"
    ".L0802E95C:\n"
    "movs r0, #0xb\n"
    "ldr r1, [sp, #0x7c]\n"
    "strb r0, [r1]\n"
    "adds r1, r7, #0\n"
    "adds r1, #0x88\n"
    "movs r0, #0xa8\n"
    "lsls r0, r0, #0xd\n"
    "str r5, [r1, #4]\n"
    "str r5, [r1, #8]\n"
    "str r0, [r1, #0x14]\n"
    "ldr r2, [sp, #0x78]\n"
    "ldrb r4, [r2]\n"
    "cmp r4, #1\n"
    "beq .L0802E9A4\n"
    "cmp r4, #1\n"
    "bgt .L0802E982\n"
    "cmp r4, #0\n"
    "beq .L0802E9AC\n"
    "b .L0802E9B4\n"
    ".L0802E982:\n"
    "cmp r4, #2\n"
    "beq .L0802E98C\n"
    "cmp r4, #3\n"
    "beq .L0802E998\n"
    "b .L0802E9B4\n"
    ".L0802E98C:\n"
    "ldr r0, .L0802E994 @ =0xFFFE5556\n"
    "str r0, [r1, #0xc]\n"
    "str r5, [r1, #0x10]\n"
    "b .L0802E9B2\n"
    ".align 2, 0\n"
    ".L0802E994: .4byte 0xFFFE5556\n"
    ".L0802E998:\n"
    "ldr r0, .L0802E9A0 @ =0x0001AAAA\n"
    "str r0, [r1, #0xc]\n"
    "str r5, [r1, #0x10]\n"
    "b .L0802E9B2\n"
    ".align 2, 0\n"
    ".L0802E9A0: .4byte 0x0001AAAA\n"
    ".L0802E9A4:\n"
    "ldr r0, .L0802E9A8 @ =0xFFFE5556\n"
    "b .L0802E9AE\n"
    ".align 2, 0\n"
    ".L0802E9A8: .4byte 0xFFFE5556\n"
    ".L0802E9AC:\n"
    "ldr r0, .L0802E9E4 @ =0x0001AAAA\n"
    ".L0802E9AE:\n"
    "str r5, [r1, #0xc]\n"
    "str r0, [r1, #0x10]\n"
    ".L0802E9B2:\n"
    "str r5, [r1, #0x18]\n"
    ".L0802E9B4:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r3, #0xa6\n"
    "lsls r3, r3, #1\n"
    "adds r1, r1, r3\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "bne .L0802E9CE\n"
    "b .L0802EB02\n"
    ".L0802E9CE:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EA82\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802E9CE\n"
    "b .L0802EB02\n"
    ".align 2, 0\n"
    ".L0802E9E4: .4byte 0x0001AAAA\n"
    ".L0802E9E8:\n"
    "movs r0, #0xd\n"
    "ldr r1, [sp, #0x7c]\n"
    "strb r0, [r1]\n"
    "ldr r2, [sp, #0x78]\n"
    "ldrb r4, [r2]\n"
    "cmp r4, #1\n"
    "beq .L0802EA32\n"
    "cmp r4, #1\n"
    "bgt .L0802EA00\n"
    "cmp r4, #0\n"
    "beq .L0802EA44\n"
    "b .L0802EA56\n"
    ".L0802EA00:\n"
    "cmp r4, #2\n"
    "beq .L0802EA0A\n"
    "cmp r4, #3\n"
    "beq .L0802EA20\n"
    "b .L0802EA56\n"
    ".L0802EA0A:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x88\n"
    "ldr r1, .L0802EA1C @ =0xFFF60000\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r1, [r0, #4]\n"
    "str r5, [r0, #8]\n"
    "b .L0802EA54\n"
    ".align 2, 0\n"
    ".L0802EA1C: .4byte 0xFFF60000\n"
    ".L0802EA20:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #0xc\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r1, [r0, #4]\n"
    "str r5, [r0, #8]\n"
    "b .L0802EA54\n"
    ".L0802EA32:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x88\n"
    "ldr r1, .L0802EA40 @ =0xFFF60000\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r5, [r0, #4]\n"
    "b .L0802EA52\n"
    ".align 2, 0\n"
    ".L0802EA40: .4byte 0xFFF60000\n"
    ".L0802EA44:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #0xc\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r4, [r0, #4]\n"
    ".L0802EA52:\n"
    "str r1, [r0, #8]\n"
    ".L0802EA54:\n"
    "str r2, [r0, #0x14]\n"
    ".L0802EA56:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r3, #0xa6\n"
    "lsls r3, r3, #1\n"
    "adds r1, r1, r3\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802EB02\n"
    ".L0802EA6E:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EA82\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802EA6E\n"
    "b .L0802EB02\n"
    ".L0802EA82:\n"
    "ldr r0, [r4]\n"
    "b .L0802EB06\n"
    ".L0802EA86:\n"
    "movs r0, #0xc\n"
    "ldr r5, [sp, #0x7c]\n"
    "strb r0, [r5]\n"
    "adds r0, r7, #0\n"
    "bl func_0802A56C\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "ldr r4, [r7, #0x34]\n"
    "ldr r0, .L0802EB10 @ =0x00001CCC\n"
    "adds r4, r4, r0\n"
    "add r0, sp, #8\n"
    "adds r1, r7, #0\n"
    "bl GetLocation__C7AEntity\n"
    "adds r0, r4, #0\n"
    "add r1, sp, #8\n"
    "movs r2, #6\n"
    "bl memcpy\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x38]\n"
    "movs r1, #0x4b\n"
    "bl _call_via_r2\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "movs r1, #0x4b\n"
    "bl _call_via_r2\n"
    "cmp r0, #0\n"
    "bne .L0802EAD0\n"
    "b .L0802EBE6\n"
    ".L0802EAD0:\n"
    "ldr r2, [sp, #0x78]\n"
    "ldrb r1, [r2]\n"
    "bl func_08037E80\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r3, #0xa6\n"
    "lsls r3, r3, #1\n"
    "adds r1, r1, r3\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802EB02\n"
    ".L0802EAF0:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EA82\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802EAF0\n"
    ".L0802EB02:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802EB06:\n"
    "movs r1, #0x6c\n"
    "bl func_08008B74\n"
    "b .L0802EBE6\n"
    ".align 2, 0\n"
    ".L0802EB10: .4byte 0x00001CCC\n"
    ".L0802EB14:\n"
    "movs r0, #0xa\n"
    "ldrsh r5, [r7, r0]\n"
    "movs r2, #0xe\n"
    "ldrsh r1, [r7, r2]\n"
    "mov sl, r1\n"
    "ldr r3, [sp, #0x78]\n"
    "ldrb r4, [r3]\n"
    "cmp r4, #1\n"
    "beq .L0802EB3A\n"
    "cmp r4, #1\n"
    "bgt .L0802EB30\n"
    "cmp r4, #0\n"
    "beq .L0802EB42\n"
    "b .L0802EB4E\n"
    ".L0802EB30:\n"
    "cmp r4, #2\n"
    "beq .L0802EB48\n"
    "cmp r4, #3\n"
    "beq .L0802EB4C\n"
    "b .L0802EB4E\n"
    ".L0802EB3A:\n"
    "movs r0, #0x10\n"
    "rsbs r0, r0, #0\n"
    "add sl, r0\n"
    "b .L0802EB4E\n"
    ".L0802EB42:\n"
    "movs r1, #0x10\n"
    "add sl, r1\n"
    "b .L0802EB4E\n"
    ".L0802EB48:\n"
    "subs r5, #0x10\n"
    "b .L0802EB4E\n"
    ".L0802EB4C:\n"
    "adds r5, #0x10\n"
    ".L0802EB4E:\n"
    "add r0, sp, #8\n"
    "bl __12RucksackItem\n"
    "ldr r0, [r7]\n"
    "ldr r2, [r0]\n"
    "adds r2, #0xe0\n"
    "str r2, [sp, #0x74]\n"
    "ldrh r3, [r7, #4]\n"
    "add r1, sp, #0xc\n"
    "ldr r2, .L0802EBF8 @ =0x000003FF\n"
    "mov sb, r2\n"
    "mov r2, sb\n"
    "ands r3, r2\n"
    "ldrh r4, [r1]\n"
    "ldr r6, .L0802EBFC @ =0xFFFFFC00\n"
    "adds r2, r6, #0\n"
    "ands r2, r4\n"
    "orrs r2, r3\n"
    "strh r2, [r1]\n"
    "lsls r5, r5, #0x10\n"
    "lsrs r3, r5, #0x10\n"
    "movs r2, #0x3f\n"
    "mov ip, r2\n"
    "ands r3, r2\n"
    "lsls r3, r3, #2\n"
    "str r3, [sp, #0x80]\n"
    "ldrb r3, [r1, #1]\n"
    "mov r8, r3\n"
    "movs r4, #3\n"
    "adds r2, r4, #0\n"
    "mov r3, r8\n"
    "ands r2, r3\n"
    "ldr r3, [sp, #0x80]\n"
    "orrs r2, r3\n"
    "strb r2, [r1, #1]\n"
    "lsrs r5, r5, #0x16\n"
    "mov r2, sb\n"
    "ands r5, r2\n"
    "ldrh r3, [r1, #2]\n"
    "adds r2, r6, #0\n"
    "ands r2, r3\n"
    "orrs r2, r5\n"
    "strh r2, [r1, #2]\n"
    "mov r5, sl\n"
    "lsls r3, r5, #0x10\n"
    "lsrs r2, r3, #0x10\n"
    "mov r5, ip\n"
    "ands r2, r5\n"
    "lsls r2, r2, #2\n"
    "ldrb r5, [r1, #3]\n"
    "ands r4, r5\n"
    "orrs r4, r2\n"
    "strb r4, [r1, #3]\n"
    "lsrs r3, r3, #0x16\n"
    "mov r2, sb\n"
    "ands r3, r2\n"
    "ldrh r2, [r1, #4]\n"
    "ands r6, r2\n"
    "orrs r6, r3\n"
    "strh r6, [r1, #4]\n"
    "ldr r5, [sp, #0x74]\n"
    "ldr r3, [r5]\n"
    "add r2, sp, #8\n"
    "bl _call_via_r3\n"
    "add r0, sp, #8\n"
    "bl IsEmpty__C12RucksackItem\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802EBE6\n"
    "adds r0, r7, #0\n"
    "add r1, sp, #8\n"
    "movs r2, #0\n"
    "bl func_08025EE4\n"
    ".L0802EBE6:\n"
    "add sp, #0x84\n"
    "pop {r3, r4, r5}\n"
    "mov r8, r3\n"
    "mov sb, r4\n"
    "mov sl, r5\n"
    "pop {r4, r5, r6, r7}\n"
    "pop {r0}\n"
    "bx r0\n"
    ".align 2, 0\n"
    ".L0802EBF8: .4byte 0x000003FF\n"
    ".L0802EBFC: .4byte 0xFFFFFC00\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".globl func_0802E994\n"
    ".thumb_func\n"
    "func_0802E994:\n"
    "push {r4, r5, r6, r7, lr}\n"
    "mov r7, sl\n"
    "mov r6, sb\n"
    "mov r5, r8\n"
    "push {r5, r6, r7}\n"
    "sub sp, #0x14\n"
    "adds r7, r0, #0\n"
    "mov sb, r1\n"
    "adds r0, #0xc0\n"
    "movs r2, #0\n"
    "strb r2, [r0]\n"
    "subs r0, #0x46\n"
    "strb r2, [r0]\n"
    "adds r3, r7, #0\n"
    "adds r3, #0xc3\n"
    "ldrb r1, [r3]\n"
    "adds r4, r1, #0\n"
    "cmp r4, #0\n"
    "beq .L0802EC40\n"
    "subs r0, #0x3e\n"
    "strb r1, [r0]\n"
    "adds r1, r7, #0\n"
    "adds r1, #0xa6\n"
    "movs r0, #0\n"
    "strh r2, [r1]\n"
    "strb r0, [r3]\n"
    "ldr r0, [r7, #0x14]\n"
    "ldr r1, [r0, #0x6c]\n"
    "adds r0, r7, #0\n"
    "bl _call_via_r1\n"
    "b .L0802F0DC\n"
    ".L0802EC40:\n"
    "adds r0, r7, #0\n"
    "bl func_0802AC38\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EC5A\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x3c\n"
    "movs r1, #0x35\n"
    "strb r1, [r0]\n"
    "adds r0, #0x6a\n"
    "strh r4, [r0]\n"
    "b .L0802F0DC\n"
    ".L0802EC5A:\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r4, r0, #0\n"
    "adds r4, #0x54\n"
    "adds r0, r4, #0\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EC6E\n"
    "b .L0802EDA2\n"
    ".L0802EC6E:\n"
    "adds r0, r4, #0\n"
    "bl func_0800F1E4\n"
    "cmp r0, #5\n"
    "beq .L0802EC7A\n"
    "b .L0802EDA2\n"
    ".L0802EC7A:\n"
    "adds r0, r4, #0\n"
    "bl func_0800F340\n"
    "adds r1, r0, #0\n"
    "ldr r0, .L0802ECA0 @ =0x00000155\n"
    "cmp r1, r0\n"
    "beq .L0802ED78\n"
    "cmp r1, r0\n"
    "bgt .L0802ECB8\n"
    "cmp r1, #0x6b\n"
    "beq .L0802ED78\n"
    "cmp r1, #0x6b\n"
    "bgt .L0802ECA4\n"
    "cmp r1, #0xb\n"
    "beq .L0802ED78\n"
    "cmp r1, #0x62\n"
    "beq .L0802ED78\n"
    "b .L0802EDA2\n"
    ".align 2, 0\n"
    ".L0802ECA0: .4byte 0x00000155\n"
    ".L0802ECA4:\n"
    "cmp r1, #0xf7\n"
    "beq .L0802ED78\n"
    "cmp r1, #0xf7\n"
    "bgt .L0802ECB2\n"
    "cmp r1, #0xd6\n"
    "beq .L0802ED82\n"
    "b .L0802EDA2\n"
    ".L0802ECB2:\n"
    "movs r0, #0x91\n"
    "lsls r0, r0, #1\n"
    "b .L0802ECF2\n"
    ".L0802ECB8:\n"
    "movs r0, #0xc6\n"
    "lsls r0, r0, #1\n"
    "cmp r1, r0\n"
    "beq .L0802ED78\n"
    "cmp r1, r0\n"
    "bgt .L0802ECDC\n"
    "subs r0, #0x25\n"
    "cmp r1, r0\n"
    "beq .L0802ED82\n"
    "cmp r1, r0\n"
    "bgt .L0802ECD6\n"
    "subs r0, #8\n"
    "cmp r1, r0\n"
    "beq .L0802ED00\n"
    "b .L0802EDA2\n"
    ".L0802ECD6:\n"
    "movs r0, #0xc0\n"
    "lsls r0, r0, #1\n"
    "b .L0802ECEA\n"
    ".L0802ECDC:\n"
    "movs r0, #0xd3\n"
    "lsls r0, r0, #1\n"
    "cmp r1, r0\n"
    "beq .L0802ED78\n"
    "cmp r1, r0\n"
    "bgt .L0802ECF0\n"
    "subs r0, #0x15\n"
    ".L0802ECEA:\n"
    "cmp r1, r0\n"
    "beq .L0802ED78\n"
    "b .L0802EDA2\n"
    ".L0802ECF0:\n"
    "ldr r0, .L0802ECF8 @ =0x000001CD\n"
    ".L0802ECF2:\n"
    "cmp r1, r0\n"
    "beq .L0802ED82\n"
    "b .L0802EDA2\n"
    ".align 2, 0\n"
    ".L0802ECF8: .4byte 0x000001CD\n"
    ".L0802ECFC:\n"
    "ldr r0, [r4]\n"
    "b .L0802ED44\n"
    ".L0802ED00:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0xa6\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "movs r3, #0x3c\n"
    "adds r3, r3, r7\n"
    "mov sb, r3\n"
    "adds r6, r7, #0\n"
    "adds r6, #0xa6\n"
    "movs r0, #0x88\n"
    "adds r0, r0, r7\n"
    "mov r8, r0\n"
    "movs r1, #0x3d\n"
    "adds r1, r1, r7\n"
    "mov sl, r1\n"
    "cmp r4, r5\n"
    "beq .L0802ED40\n"
    ".L0802ED2E:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802ECFC\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802ED2E\n"
    ".L0802ED40:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802ED44:\n"
    "movs r1, #0xb6\n"
    "bl func_08008B74\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "ldr r0, .L0802ED74 @ =0xFFF80000\n"
    "movs r2, #0\n"
    "movs r1, #0x88\n"
    "lsls r1, r1, #0xd\n"
    "mov r3, r8\n"
    "str r0, [r3, #4]\n"
    "str r2, [r3, #8]\n"
    "str r1, [r3, #0x14]\n"
    "movs r0, #0x2f\n"
    "mov r1, sb\n"
    "strb r0, [r1]\n"
    "strh r2, [r6]\n"
    "movs r0, #0x78\n"
    "mov r2, sl\n"
    "strb r0, [r2]\n"
    "b .L0802F0DC\n"
    ".align 2, 0\n"
    ".L0802ED74: .4byte 0xFFF80000\n"
    ".L0802ED78:\n"
    "adds r1, r7, #0\n"
    "adds r1, #0x3c\n"
    "movs r2, #0\n"
    "movs r0, #0x38\n"
    "b .L0802ED8A\n"
    ".L0802ED82:\n"
    "adds r1, r7, #0\n"
    "adds r1, #0x3c\n"
    "movs r2, #0\n"
    "movs r0, #0x39\n"
    ".L0802ED8A:\n"
    "strb r0, [r1]\n"
    "adds r0, r7, #0\n"
    "adds r0, #0xa6\n"
    "strh r2, [r0]\n"
    "adds r1, #1\n"
    "movs r0, #0x1e\n"
    "strb r0, [r1]\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "b .L0802F0DC\n"
    ".L0802EDA2:\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x3e\n"
    "ldrb r5, [r0]\n"
    "mov r8, r0\n"
    "cmp r5, #0\n"
    "bne .L0802EDDC\n"
    "adds r0, r4, #0\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EDDC\n"
    "adds r0, r7, #0\n"
    "adds r0, #0xa6\n"
    "ldrh r2, [r0]\n"
    "movs r1, #0x96\n"
    "lsls r1, r1, #2\n"
    "adds r6, r0, #0\n"
    "cmp r2, r1\n"
    "bls .L0802EDD6\n"
    "adds r1, r7, #0\n"
    "adds r1, #0x3c\n"
    "movs r0, #0x17\n"
    "strb r0, [r1]\n"
    "strh r5, [r6]\n"
    "b .L0802F0DC\n"
    ".L0802EDD6:\n"
    "adds r0, r2, #1\n"
    "strh r0, [r6]\n"
    "b .L0802EDE6\n"
    ".L0802EDDC:\n"
    "adds r1, r7, #0\n"
    "adds r1, #0xa6\n"
    "movs r0, #0\n"
    "strh r0, [r1]\n"
    "adds r6, r1, #0\n"
    ".L0802EDE6:\n"
    "mov r3, r8\n"
    "ldrb r1, [r3]\n"
    "cmp r1, #0\n"
    "bne .L0802EDF6\n"
    "adds r0, r7, #0\n"
    "adds r0, #0xc4\n"
    "strb r1, [r0]\n"
    "b .L0802EE08\n"
    ".L0802EDF6:\n"
    "cmp r1, #0\n"
    "blt .L0802EE08\n"
    "cmp r1, #2\n"
    "bgt .L0802EE08\n"
    "adds r1, r7, #0\n"
    "adds r1, #0xc4\n"
    "ldrb r0, [r1]\n"
    "adds r0, #1\n"
    "strb r0, [r1]\n"
    ".L0802EE08:\n"
    "movs r2, #0\n"
    "str r2, [sp, #0x10]\n"
    "str r2, [sp, #0xc]\n"
    "mov r0, sb\n"
    "cmp r0, #0\n"
    "beq .L0802EE1E\n"
    "ldrh r0, [r0]\n"
    "str r0, [sp, #0x10]\n"
    "mov r1, sb\n"
    "ldrh r0, [r1, #4]\n"
    "str r0, [sp, #0xc]\n"
    ".L0802EE1E:\n"
    "mov r3, r8\n"
    "strb r2, [r3]\n"
    "add r4, sp, #0xc\n"
    "ldrb r3, [r4]\n"
    "movs r5, #1\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "cmp r1, #0\n"
    "beq .L0802EE3A\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x3c\n"
    "strb r5, [r0]\n"
    "strh r2, [r6]\n"
    "b .L0802EFA2\n"
    ".L0802EE3A:\n"
    "movs r2, #2\n"
    "adds r0, r2, #0\n"
    "ands r0, r3\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r3, r0, #0x18\n"
    "cmp r3, #0\n"
    "beq .L0802EE68\n"
    "adds r0, r7, #0\n"
    "adds r0, #0x3c\n"
    "strb r2, [r0]\n"
    "strh r1, [r6]\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L0802EE60\n"
    "b .L0802EFA2\n"
    ".L0802EE60:\n"
    "adds r0, r7, #0\n"
    "bl func_0802C718\n"
    "b .L0802EFA2\n"
    ".L0802EE68:\n"
    "ldrb r1, [r4, #1]\n"
    "adds r0, r2, #0\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "beq .L0802EE7E\n"
    "adds r1, r7, #0\n"
    "adds r1, #0x3c\n"
    "movs r0, #3\n"
    "strb r0, [r1]\n"
    "strh r3, [r6]\n"
    "b .L0802EFA2\n"
    ".L0802EE7E:\n"
    "ldr r1, [sp, #0x10]\n"
    "lsls r2, r1, #0x19\n"
    "lsrs r2, r2, #0x1f\n"
    "lsls r0, r1, #0x18\n"
    "lsrs r0, r0, #0x1f\n"
    "orrs r2, r0\n"
    "lsls r0, r1, #0x1a\n"
    "lsrs r0, r0, #0x1f\n"
    "orrs r0, r2\n"
    "lsls r2, r1, #0x1b\n"
    "lsrs r2, r2, #0x1f\n"
    "orrs r2, r0\n"
    "lsls r1, r1, #0x17\n"
    "lsrs r1, r1, #0x1f\n"
    "orrs r1, r2\n"
    "cmp r1, #0\n"
    "bne .L0802EEA2\n"
    "b .L0802EFA2\n"
    ".L0802EEA2:\n"
    "adds r2, r7, #0\n"
    "adds r2, #0x20\n"
    "ldrb r5, [r2]\n"
    "adds r4, r5, #0\n"
    "add r1, sp, #0x10\n"
    "ldrb r3, [r1]\n"
    "movs r0, #0x20\n"
    "ands r0, r3\n"
    "adds r6, r2, #0\n"
    "mov sb, r1\n"
    "cmp r0, #0\n"
    "beq .L0802EEBE\n"
    "movs r5, #2\n"
    "b .L0802EEE0\n"
    ".L0802EEBE:\n"
    "movs r0, #0x10\n"
    "ands r0, r3\n"
    "cmp r0, #0\n"
    "beq .L0802EECA\n"
    "movs r5, #3\n"
    "b .L0802EEE0\n"
    ".L0802EECA:\n"
    "movs r0, #0x40\n"
    "ands r0, r3\n"
    "cmp r0, #0\n"
    "beq .L0802EED6\n"
    "movs r5, #1\n"
    "b .L0802EEE0\n"
    ".L0802EED6:\n"
    "movs r0, #0x80\n"
    "ands r0, r3\n"
    "cmp r0, #0\n"
    "beq .L0802EEE0\n"
    "movs r5, #0\n"
    ".L0802EEE0:\n"
    "cmp r5, r4\n"
    "beq .L0802EF10\n"
    "adds r1, r7, #0\n"
    "adds r1, #0xb3\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "movs r4, #0x2b\n"
    ".L0802EEEE:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r4, #0\n"
    "bl _call_via_r2\n"
    "adds r2, r0, #0\n"
    "cmp r2, #0\n"
    "beq .L0802EF0A\n"
    "ldr r0, [r2, #0x14]\n"
    "ldr r1, [r0, #0x40]\n"
    "adds r0, r2, #0\n"
    "bl _call_via_r1\n"
    ".L0802EF0A:\n"
    "adds r4, #1\n"
    "cmp r4, #0x45\n"
    "bls .L0802EEEE\n"
    ".L0802EF10:\n"
    "ldrb r0, [r6]\n"
    "cmp r0, r5\n"
    "beq .L0802EF1E\n"
    "adds r0, r7, #0\n"
    "adds r1, r5, #0\n"
    "bl SetAnimFacing__12AActorEntityUi\n"
    ".L0802EF1E:\n"
    "ldrb r2, [r6]\n"
    "cmp r2, #1\n"
    "beq .L0802EF42\n"
    "cmp r2, #1\n"
    "bgt .L0802EF2E\n"
    "cmp r2, #0\n"
    "beq .L0802EF48\n"
    "b .L0802EF36\n"
    ".L0802EF2E:\n"
    "cmp r2, #2\n"
    "beq .L0802EF36\n"
    "cmp r2, #3\n"
    "beq .L0802EF3C\n"
    ".L0802EF36:\n"
    "movs r2, #0xff\n"
    "movs r4, #0\n"
    "b .L0802EF4C\n"
    ".L0802EF3C:\n"
    "movs r2, #1\n"
    "movs r4, #0\n"
    "b .L0802EF4C\n"
    ".L0802EF42:\n"
    "movs r2, #0\n"
    "movs r4, #0xff\n"
    "b .L0802EF4C\n"
    ".L0802EF48:\n"
    "movs r2, #0\n"
    "movs r4, #1\n"
    ".L0802EF4C:\n"
    "ldr r0, [r7, #0x34]\n"
    "ldr r1, .L0802EF6C @ =0x00002210\n"
    "adds r0, r0, r1\n"
    "ldrb r0, [r0]\n"
    "lsls r0, r0, #0x1f\n"
    "cmp r0, #0\n"
    "bne .L0802EF70\n"
    "mov r3, sb\n"
    "ldrb r1, [r3, #1]\n"
    "movs r3, #1\n"
    "adds r0, r3, #0\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "beq .L0802EF92\n"
    "b .L0802EF7E\n"
    ".align 2, 0\n"
    ".L0802EF6C: .4byte 0x00002210\n"
    ".L0802EF70:\n"
    "mov r3, sb\n"
    "ldrb r1, [r3, #1]\n"
    "movs r3, #1\n"
    "adds r0, r3, #0\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "bne .L0802EF92\n"
    ".L0802EF7E:\n"
    "movs r0, #2\n"
    "mov r1, r8\n"
    "strb r0, [r1]\n"
    "lsls r0, r2, #0x19\n"
    "lsrs r2, r0, #0x18\n"
    "lsls r0, r4, #0x19\n"
    "lsrs r4, r0, #0x18\n"
    "b .L0802EF96\n"
    ".L0802EF8E:\n"
    "ldr r0, [r4]\n"
    "b .L0802F02E\n"
    ".L0802EF92:\n"
    "mov r0, r8\n"
    "strb r3, [r0]\n"
    ".L0802EF96:\n"
    "lsls r0, r2, #0x18\n"
    "asrs r0, r0, #8\n"
    "str r0, [r7, #0x18]\n"
    "lsls r0, r4, #0x18\n"
    "asrs r0, r0, #8\n"
    "str r0, [r7, #0x1c]\n"
    ".L0802EFA2:\n"
    "ldr r1, .L0802F038 @ =gUnk_080F117F\n"
    "mov r0, sp\n"
    "movs r2, #3\n"
    "bl memcpy\n"
    "mov r1, r8\n"
    "ldrb r0, [r1]\n"
    "add r0, sp\n"
    "ldrb r1, [r0]\n"
    "cmp r1, #0\n"
    "beq .L0802F0AE\n"
    "adds r2, r7, #0\n"
    "adds r2, #0xc4\n"
    "ldrb r0, [r2]\n"
    "cmp r0, r1\n"
    "blo .L0802F0AE\n"
    "movs r0, #0\n"
    "strb r0, [r2]\n"
    "ldr r6, [r7]\n"
    "ldr r4, [r6]\n"
    "movs r2, #0x90\n"
    "lsls r2, r2, #1\n"
    "adds r4, r4, r2\n"
    "add r5, sp, #4\n"
    "adds r0, r5, #0\n"
    "adds r1, r7, #0\n"
    "bl GetLocation__C7AEntity\n"
    "ldr r2, [r4]\n"
    "adds r0, r6, #0\n"
    "adds r1, r5, #0\n"
    "bl _call_via_r2\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F07A\n"
    "ldr r0, [r7, #0x10]\n"
    "cmp r0, #0\n"
    "beq .L0802EFF4\n"
    "bl func_0802B200\n"
    ".L0802EFF4:\n"
    "ldr r0, [r7, #0x34]\n"
    "adds r0, #0x10\n"
    "bl func_0800E304\n"
    "cmp r0, #3\n"
    "beq .L0802F040\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r3, #0xa6\n"
    "lsls r3, r3, #1\n"
    "adds r1, r1, r3\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802F02A\n"
    ".L0802F018:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802EF8E\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802F018\n"
    ".L0802F02A:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802F02E:\n"
    "movs r1, #0xd0\n"
    "bl func_08008B74\n"
    "b .L0802F0AE\n"
    ".align 2, 0\n"
    ".L0802F038: .4byte gUnk_080F117F\n"
    ".L0802F03C:\n"
    "ldr r0, [r4]\n"
    "b .L0802F06E\n"
    ".L0802F040:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0xa6\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802F06A\n"
    ".L0802F058:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F03C\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802F058\n"
    ".L0802F06A:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802F06E:\n"
    "movs r1, #0xd1\n"
    "bl func_08008B74\n"
    "b .L0802F0AE\n"
    ".L0802F076:\n"
    "ldr r0, [r4]\n"
    "b .L0802F0A8\n"
    ".L0802F07A:\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r3, #0xa6\n"
    "lsls r3, r3, #1\n"
    "adds r1, r1, r3\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802F0A4\n"
    ".L0802F092:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F076\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802F092\n"
    ".L0802F0A4:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802F0A8:\n"
    "movs r1, #0xd0\n"
    "bl func_08008B74\n"
    ".L0802F0AE:\n"
    "movs r1, #0\n"
    "ldrh r0, [r7, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0802F0B8\n"
    "movs r1, #1\n"
    ".L0802F0B8:\n"
    "cmp r1, #0\n"
    "beq .L0802F0DC\n"
    "mov r1, r8\n"
    "ldrb r0, [r1]\n"
    "cmp r0, #1\n"
    "bne .L0802F0CC\n"
    "adds r0, r7, #0\n"
    "bl func_0802AB14\n"
    "b .L0802F0DC\n"
    ".L0802F0CC:\n"
    "cmp r0, #2\n"
    "bne .L0802F0DC\n"
    "adds r0, r7, #0\n"
    "bl func_0802AB14\n"
    "adds r0, r7, #0\n"
    "bl func_0802AB14\n"
    ".L0802F0DC:\n"
    "add sp, #0x14\n"
    "pop {r3, r4, r5}\n"
    "mov r8, r3\n"
    "mov sb, r4\n"
    "mov sl, r5\n"
    "pop {r4, r5, r6, r7}\n"
    "pop {r0}\n"
    "bx r0\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".globl func_0802EE80\n"
    ".thumb_func\n"
    "func_0802EE80:\n"
    "push {r4, r5, r6, r7, lr}\n"
    "mov r7, sl\n"
    "mov r6, sb\n"
    "mov r5, r8\n"
    "push {r5, r6, r7}\n"
    "sub sp, #0x18c\n"
    "mov sl, r0\n"
    "adds r4, r1, #0\n"
    "lsls r2, r2, #0x18\n"
    "lsrs r2, r2, #0x18\n"
    "movs r3, #0\n"
    "str r3, [r0, #0x18]\n"
    "str r3, [r0, #0x1c]\n"
    "mov r1, sl\n"
    "adds r1, #0xc5\n"
    "ldrb r0, [r1]\n"
    "cmp r0, #0\n"
    "beq .L0802F116\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "movs r4, #0\n"
    ".L0802F116:\n"
    "mov r1, sl\n"
    "adds r1, #0xc1\n"
    "strb r3, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x3c\n"
    "ldrb r3, [r0]\n"
    "adds r5, r1, #0\n"
    "str r0, [sp, #0x13c]\n"
    "cmp r3, #0x39\n"
    "bls .L0802F12E\n"
    "bl .L08031F0E\n"
    ".L0802F12E:\n"
    "lsls r0, r3, #2\n"
    "ldr r1, .L0802F138 @ =.L0802F13C\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L0802F138: .4byte .L0802F13C\n"
    ".L0802F13C: @ jump table\n"
    ".4byte .L0802F224 @ case 0\n"
    ".4byte .L0802F238 @ case 1\n"
    ".4byte .L0802F244 @ case 2\n"
    ".4byte .L0802F250 @ case 3\n"
    ".4byte .L0802F264 @ case 4\n"
    ".4byte .L0802F270 @ case 5\n"
    ".4byte .L0802F27C @ case 6\n"
    ".4byte .L0802F296 @ case 7\n"
    ".4byte .L0802F2A2 @ case 8\n"
    ".4byte .L0802FC14 @ case 9\n"
    ".4byte .L0802FA30 @ case 10\n"
    ".4byte .L0802F884 @ case 11\n"
    ".4byte .L0802F396 @ case 12\n"
    ".4byte .L0802F3C8 @ case 13\n"
    ".4byte .L0802F332 @ case 14\n"
    ".4byte .L08031A92 @ case 15\n"
    ".4byte .L08031A92 @ case 16\n"
    ".4byte .L08031A64 @ case 17\n"
    ".4byte .L08031936 @ case 18\n"
    ".4byte .L08031950 @ case 19\n"
    ".4byte .L080319A6 @ case 20\n"
    ".4byte .L08031886 @ case 21\n"
    ".4byte .L080318A0 @ case 22\n"
    ".4byte .L080319BC @ case 23\n"
    ".4byte .L08031A92 @ case 24\n"
    ".4byte .L0803123E @ case 25\n"
    ".4byte .L080316C6 @ case 26\n"
    ".4byte .L08031698 @ case 27\n"
    ".4byte .L080314E6 @ case 28\n"
    ".4byte .L08031682 @ case 29\n"
    ".4byte .L08030E50 @ case 30\n"
    ".4byte .L08030EE2 @ case 31\n"
    ".4byte .L08030F5A @ case 32\n"
    ".4byte .L080311F4 @ case 33\n"
    ".4byte .L080319E0 @ case 34\n"
    ".4byte .L08031A38 @ case 35\n"
    ".4byte .L08031AA8 @ case 36\n"
    ".4byte .L08031AA8 @ case 37\n"
    ".4byte .L08031AA8 @ case 38\n"
    ".4byte .L08031AA8 @ case 39\n"
    ".4byte .L08031AA8 @ case 40\n"
    ".4byte .L08031AA8 @ case 41\n"
    ".4byte .L08031AC0 @ case 42\n"
    ".4byte .L08031F0E @ case 43\n"
    ".4byte .L08031B82 @ case 44\n"
    ".4byte .L08031AFC @ case 45\n"
    ".4byte .L08031C64 @ case 46\n"
    ".4byte .L08031C84 @ case 47\n"
    ".4byte .L08031CB6 @ case 48\n"
    ".4byte .L08031D0C @ case 49\n"
    ".4byte .L08031D2A @ case 50\n"
    ".4byte .L08031D80 @ case 51\n"
    ".4byte .L08031E8A @ case 52\n"
    ".4byte .L08031EAE @ case 53\n"
    ".4byte .L08031D9A @ case 54\n"
    ".4byte .L08031E10 @ case 55\n"
    ".4byte .L08031DB8 @ case 56\n"
    ".4byte .L08031E34 @ case 57\n"
    ".L0802F224:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802E994\n"
    "movs r1, #0\n"
    "ldr r2, [sp, #0x13c]\n"
    "ldrb r0, [r2]\n"
    "cmp r0, #0\n"
    "bne .L0802F290\n"
    "b .L0802F28E\n"
    ".L0802F238:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802DE90\n"
    "bl .L08031F0E\n"
    ".L0802F244:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802DC28\n"
    "bl .L08031F0E\n"
    ".L0802F250:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802D984\n"
    "movs r1, #0\n"
    "ldr r3, [sp, #0x13c]\n"
    "ldrb r0, [r3]\n"
    "cmp r0, #3\n"
    "bne .L0802F290\n"
    "b .L0802F28E\n"
    ".L0802F264:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802D740\n"
    "bl .L08031F0E\n"
    ".L0802F270:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802D67C\n"
    "bl .L08031F0E\n"
    ".L0802F27C:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802D5D8\n"
    "movs r1, #0\n"
    "ldr r4, [sp, #0x13c]\n"
    "ldrb r0, [r4]\n"
    "cmp r0, #6\n"
    "bne .L0802F290\n"
    ".L0802F28E:\n"
    "movs r1, #1\n"
    ".L0802F290:\n"
    "strb r1, [r5]\n"
    "bl .L08031F0E\n"
    ".L0802F296:\n"
    "mov r0, sl\n"
    "adds r1, r4, #0\n"
    "bl func_0802D330\n"
    "bl .L08031F0E\n"
    ".L0802F2A2:\n"
    "mov r5, sl\n"
    "adds r5, #0xc3\n"
    "ldrb r0, [r5]\n"
    "cmp r0, #0\n"
    "beq .L0802F2E0\n"
    "cmp r0, #0x2a\n"
    "bne .L0802F2DC\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r2, [r0]\n"
    "movs r7, #0xa0\n"
    "lsls r7, r7, #1\n"
    "adds r2, r2, r7\n"
    "add r1, sp, #0x30\n"
    "ldr r3, .L0802F2D8 @ =0x000002B6\n"
    "movs r4, #0\n"
    "str r3, [sp, #0x30]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #2\n"
    "bl _call_via_r3\n"
    "strb r4, [r5]\n"
    "ldr r0, [r6, #0x14]\n"
    "ldr r1, [r0, #0x6c]\n"
    "bl .L08031EA6\n"
    ".align 2, 0\n"
    ".L0802F2D8: .4byte 0x000002B6\n"
    ".L0802F2DC:\n"
    "movs r0, #0\n"
    "strb r0, [r5]\n"
    ".L0802F2E0:\n"
    "cmp r4, #0\n"
    "beq .L0802F306\n"
    "ldrh r0, [r4, #8]\n"
    "movs r1, #1\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "beq .L0802F306\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r2, [r0]\n"
    "movs r3, #0xa0\n"
    "lsls r3, r3, #1\n"
    "adds r2, r2, r3\n"
    "add r1, sp, #0x38\n"
    "movs r3, #0x56\n"
    "movs r4, #0\n"
    "str r3, [sp, #0x38]\n"
    "bl sub_0802F990\n"
    ".L0802F306:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "cmp r0, #0\n"
    "beq .L0802F314\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    ".L0802F314:\n"
    "cmp r2, #0\n"
    "bne .L0802F31C\n"
    "bl .L08031F0E\n"
    ".L0802F31C:\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x14]\n"
    "movs r2, #1\n"
    "rsbs r2, r2, #0\n"
    "ldr r3, [r0, #0x64]\n"
    "mov r0, sl\n"
    "movs r1, #1\n"
    "bl _call_via_r3\n"
    "bl .L08031F0E\n"
    ".L0802F332:\n"
    "movs r1, #0\n"
    "mov r5, sl\n"
    "ldrh r0, [r5, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0802F33E\n"
    "movs r1, #1\n"
    ".L0802F33E:\n"
    "cmp r1, #0\n"
    "bne .L0802F346\n"
    "bl .L08031F0E\n"
    ".L0802F346:\n"
    "movs r0, #0\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r0, [r6]\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r4, r0, #0\n"
    "adds r4, #0x54\n"
    "adds r0, r4, #0\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F364\n"
    "bl .L08031D78\n"
    ".L0802F364:\n"
    "adds r0, r4, #0\n"
    "bl func_0800F1E4\n"
    "cmp r0, #1\n"
    "bne .L0802F388\n"
    "adds r0, r4, #0\n"
    "bl func_0800F238\n"
    "adds r1, r0, #0\n"
    "add r0, sp, #0x40\n"
    "strb r1, [r0]\n"
    "bl GetId__C7Article\n"
    "cmp r0, #0x35\n"
    "bne .L0802F388\n"
    "ldr r0, [r7, #0x38]\n"
    "bl func_0800ED0C\n"
    ".L0802F388:\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "bl .L08031D78\n"
    ".L0802F396:\n"
    "movs r1, #0\n"
    "mov r2, sl\n"
    "ldrh r0, [r2, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0802F3A2\n"
    "movs r1, #1\n"
    ".L0802F3A2:\n"
    "cmp r1, #0\n"
    "bne .L0802F3AA\n"
    "bl .L08031F0E\n"
    ".L0802F3AA:\n"
    "movs r2, #0\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r2, [r3]\n"
    "mov r1, sl\n"
    "adds r1, #0xa8\n"
    "movs r0, #1\n"
    "str r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0xb0\n"
    "strb r2, [r0]\n"
    "adds r1, #4\n"
    "movs r0, #0x35\n"
    "str r0, [r1]\n"
    "bl .L08031F0E\n"
    ".L0802F3C8:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0802F3D4\n"
    "movs r1, #1\n"
    ".L0802F3D4:\n"
    "cmp r1, #0\n"
    "bne .L0802F3DC\n"
    "bl .L08031F0E\n"
    ".L0802F3DC:\n"
    "movs r0, #0\n"
    "ldr r5, [sp, #0x13c]\n"
    "strb r0, [r5]\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x38]\n"
    "adds r4, r0, #0\n"
    "adds r4, #0x54\n"
    "movs r0, #0xa\n"
    "ldrsh r7, [r6, r0]\n"
    "movs r2, #0xe\n"
    "ldrsh r1, [r6, r2]\n"
    "str r1, [sp, #0xec]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #1\n"
    "beq .L0802F412\n"
    "cmp r0, #1\n"
    "bgt .L0802F408\n"
    "cmp r0, #0\n"
    "beq .L0802F41A\n"
    "b .L0802F428\n"
    ".L0802F408:\n"
    "cmp r0, #2\n"
    "beq .L0802F422\n"
    "cmp r0, #3\n"
    "beq .L0802F426\n"
    "b .L0802F428\n"
    ".L0802F412:\n"
    "ldr r3, [sp, #0xec]\n"
    "subs r3, #0x10\n"
    "str r3, [sp, #0xec]\n"
    "b .L0802F428\n"
    ".L0802F41A:\n"
    "ldr r5, [sp, #0xec]\n"
    "adds r5, #0x10\n"
    "str r5, [sp, #0xec]\n"
    "b .L0802F428\n"
    ".L0802F422:\n"
    "subs r7, #0x10\n"
    "b .L0802F428\n"
    ".L0802F426:\n"
    "adds r7, #0x10\n"
    ".L0802F428:\n"
    "adds r0, r4, #0\n"
    "bl func_0800F1E4\n"
    "cmp r0, #5\n"
    "bls .L0802F436\n"
    "bl .L08031D78\n"
    ".L0802F436:\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L0802F440 @ =.L0802F444\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L0802F440: .4byte .L0802F444\n"
    ".L0802F444: @ jump table\n"
    ".4byte .L08031D78 @ case 0\n"
    ".4byte .L0802F45C @ case 1\n"
    ".4byte .L0802F500 @ case 2\n"
    ".4byte .L0802F648 @ case 3\n"
    ".4byte .L0802F7E6 @ case 4\n"
    ".4byte .L08031D78 @ case 5\n"
    ".L0802F45C:\n"
    "adds r0, r4, #0\n"
    "bl func_0800F238\n"
    "mov r6, sp\n"
    "adds r6, #0x41\n"
    "str r6, [sp, #0x128]\n"
    "strb r0, [r6]\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "mov r2, sl\n"
    "ldr r0, [r2]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xe4\n"
    "str r1, [sp, #0xf0]\n"
    "ldrh r2, [r2, #4]\n"
    "mov r6, sp\n"
    "ldr r3, .L0802F4F8 @ =0x000003FF\n"
    "mov sb, r3\n"
    "mov r4, sb\n"
    "ands r2, r4\n"
    "ldrh r3, [r6]\n"
    "ldr r5, .L0802F4FC @ =0xFFFFFC00\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strh r1, [r6]\n"
    "lsls r4, r7, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r7, #0x3f\n"
    "mov ip, r7\n"
    "mov r1, ip\n"
    "ands r2, r1\n"
    "lsls r2, r2, #2\n"
    "ldrb r3, [r6, #1]\n"
    "mov r8, r3\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r7, r8\n"
    "ands r1, r7\n"
    "orrs r1, r2\n"
    "strb r1, [r6, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r1, sb\n"
    "ands r4, r1\n"
    "ldrh r2, [r6, #2]\n"
    "adds r1, r5, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r6, #2]\n"
    "ldr r4, [sp, #0xec]\n"
    "lsls r2, r4, #0x10\n"
    "lsrs r1, r2, #0x10\n"
    "mov r7, ip\n"
    "ands r1, r7\n"
    "lsls r1, r1, #2\n"
    "ldrb r4, [r6, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r1\n"
    "strb r3, [r6, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r1, sb\n"
    "ands r2, r1\n"
    "ldrh r1, [r6, #4]\n"
    "ands r5, r1\n"
    "orrs r5, r2\n"
    "strh r5, [r6, #4]\n"
    "ldr r2, [sp, #0xf0]\n"
    "ldr r3, [r2]\n"
    "mov r1, sp\n"
    "ldr r2, [sp, #0x128]\n"
    "bl _call_via_r3\n"
    "bl .L08031D78\n"
    ".align 2, 0\n"
    ".L0802F4F8: .4byte 0x000003FF\n"
    ".L0802F4FC: .4byte 0xFFFFFC00\n"
    ".L0802F500:\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x34]\n"
    "ldr r5, .L0802F5E8 @ =0x00001C70\n"
    "adds r5, r0, r5\n"
    "str r5, [sp, #0xf4]\n"
    "ldrh r1, [r4, #4]\n"
    "mov r5, sp\n"
    "ldr r6, .L0802F5EC @ =0x000003FF\n"
    "mov r8, r6\n"
    "mov r0, r8\n"
    "ands r1, r0\n"
    "ldrh r2, [r5]\n"
    "ldr r4, .L0802F5F0 @ =0xFFFFFC00\n"
    "adds r0, r4, #0\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strh r0, [r5]\n"
    "lsls r3, r7, #0x10\n"
    "lsrs r1, r3, #0x10\n"
    "movs r2, #0x3f\n"
    "mov sb, r2\n"
    "ands r1, r2\n"
    "lsls r1, r1, #2\n"
    "ldrb r6, [r5, #1]\n"
    "movs r2, #3\n"
    "adds r0, r2, #0\n"
    "ands r0, r6\n"
    "orrs r0, r1\n"
    "strb r0, [r5, #1]\n"
    "lsrs r3, r3, #0x16\n"
    "mov r6, r8\n"
    "ands r3, r6\n"
    "ldrh r1, [r5, #2]\n"
    "adds r0, r4, #0\n"
    "ands r0, r1\n"
    "orrs r0, r3\n"
    "strh r0, [r5, #2]\n"
    "ldr r7, [sp, #0xec]\n"
    "lsls r1, r7, #0x10\n"
    "lsrs r0, r1, #0x10\n"
    "mov r3, sb\n"
    "ands r0, r3\n"
    "lsls r0, r0, #2\n"
    "ldrb r3, [r5, #3]\n"
    "ands r2, r3\n"
    "orrs r2, r0\n"
    "strb r2, [r5, #3]\n"
    "lsrs r1, r1, #0x16\n"
    "ands r1, r6\n"
    "ldrh r0, [r5, #4]\n"
    "ands r4, r0\n"
    "orrs r4, r1\n"
    "strh r4, [r5, #4]\n"
    "add r4, sp, #8\n"
    "movs r5, #0\n"
    "adds r0, r4, #0\n"
    "mov r1, sp\n"
    "movs r2, #6\n"
    "bl memcpy\n"
    "strb r5, [r4, #6]\n"
    "ldr r0, [sp, #0xf4]\n"
    "adds r1, r4, #0\n"
    "bl SetLocation__5ActorRC13ActorLocation\n"
    "ldr r0, [sp, #0xf4]\n"
    "bl HasBeenTalkedTo__C6Animal\n"
    "movs r1, #1\n"
    "eors r0, r1\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r6, r0, #0x18\n"
    "cmp r6, #0\n"
    "beq .L0802F5AC\n"
    "ldr r0, [sp, #0xf4]\n"
    "bl SetTalkedTo__6Animal\n"
    "ldr r0, [sp, #0xf4]\n"
    "movs r1, #1\n"
    "bl AddAffection__6Animali\n"
    ".L0802F5AC:\n"
    "mov r4, sl\n"
    "ldr r5, [r4]\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x38]\n"
    "adds r0, r5, #0\n"
    "movs r1, #0x2b\n"
    "bl _call_via_r2\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r5, #0\n"
    "movs r1, #0x2b\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "cmp r4, #0\n"
    "bne .L0802F5D2\n"
    "bl .L08031D78\n"
    ".L0802F5D2:\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x14]\n"
    "ldr r1, [r0, #0x28]\n"
    "mov r0, sl\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F5F8\n"
    "b .L0802F742\n"
    ".align 2, 0\n"
    ".L0802F5E8: .4byte 0x00001C70\n"
    ".L0802F5EC: .4byte 0x000003FF\n"
    ".L0802F5F0: .4byte 0xFFFFFC00\n"
    ".L0802F5F4:\n"
    "ldr r0, [r4]\n"
    "b .L0802F642\n"
    ".L0802F5F8:\n"
    "ldr r0, [r4, #0x14]\n"
    "adds r0, #0x88\n"
    "ldr r2, [r0]\n"
    "adds r0, r4, #0\n"
    "movs r1, #0x3c\n"
    "bl _call_via_r2\n"
    "cmp r6, #0\n"
    "beq .L0802F614\n"
    "adds r0, r4, #0\n"
    "movs r1, #1\n"
    "movs r2, #0\n"
    "bl func_08032118\n"
    ".L0802F614:\n"
    "ldr r0, [r5]\n"
    "movs r1, #0xa6\n"
    "lsls r1, r1, #1\n"
    "adds r0, r0, r1\n"
    "ldr r1, [r0]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802F63E\n"
    ".L0802F62C:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F5F4\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802F62C\n"
    ".L0802F63E:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0802F642:\n"
    "movs r1, #0xd2\n"
    "bl sub_08031B08\n"
    ".L0802F648:\n"
    "adds r0, r4, #0\n"
    "bl func_0800F324\n"
    "str r0, [sp, #0xfc]\n"
    "mov r2, sl\n"
    "ldr r0, [r2, #0x34]\n"
    "movs r3, #0x82\n"
    "lsls r3, r3, #3\n"
    "adds r0, r0, r3\n"
    "ldr r1, [sp, #0xfc]\n"
    "bl GetChicken__4CoopUi\n"
    "str r0, [sp, #0xf8]\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "ldrh r2, [r4, #4]\n"
    "add r1, sp, #8\n"
    "ldr r5, .L0802F750 @ =0x000003FF\n"
    "mov r8, r5\n"
    "mov r6, r8\n"
    "ands r2, r6\n"
    "ldrh r3, [r1]\n"
    "ldr r5, .L0802F754 @ =0xFFFFFC00\n"
    "adds r0, r5, #0\n"
    "ands r0, r3\n"
    "orrs r0, r2\n"
    "strh r0, [r1]\n"
    "lsls r4, r7, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r7, #0x3f\n"
    "mov sb, r7\n"
    "mov r0, sb\n"
    "ands r2, r0\n"
    "lsls r2, r2, #2\n"
    "ldrb r6, [r1, #1]\n"
    "movs r3, #3\n"
    "adds r0, r3, #0\n"
    "ands r0, r6\n"
    "orrs r0, r2\n"
    "strb r0, [r1, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r2, r8\n"
    "ands r4, r2\n"
    "ldrh r2, [r1, #2]\n"
    "adds r0, r5, #0\n"
    "ands r0, r2\n"
    "orrs r0, r4\n"
    "strh r0, [r1, #2]\n"
    "ldr r4, [sp, #0xec]\n"
    "lsls r2, r4, #0x10\n"
    "lsrs r0, r2, #0x10\n"
    "mov r6, sb\n"
    "ands r0, r6\n"
    "lsls r0, r0, #2\n"
    "ldrb r4, [r1, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r0\n"
    "strb r3, [r1, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r7, r8\n"
    "ands r2, r7\n"
    "ldrh r0, [r1, #4]\n"
    "ands r5, r0\n"
    "orrs r5, r2\n"
    "strh r5, [r1, #4]\n"
    "mov r5, sp\n"
    "movs r4, #0\n"
    "mov r0, sp\n"
    "movs r2, #6\n"
    "bl memcpy\n"
    "strb r4, [r5, #6]\n"
    "ldr r0, [sp, #0xf8]\n"
    "mov r1, sp\n"
    "bl SetLocation__5ActorRC13ActorLocation\n"
    "ldr r0, [sp, #0xf8]\n"
    "bl HasBeenTalkedTo__C6Animal\n"
    "movs r1, #1\n"
    "eors r0, r1\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r6, r0, #0x18\n"
    "cmp r6, #0\n"
    "beq .L0802F706\n"
    "ldr r0, [sp, #0xf8]\n"
    "bl SetTalkedTo__6Animal\n"
    "ldr r0, [sp, #0xf8]\n"
    "movs r1, #1\n"
    "bl AddAffection__6Animali\n"
    ".L0802F706:\n"
    "mov r0, sl\n"
    "ldr r5, [r0]\n"
    "ldr r4, [sp, #0xfc]\n"
    "adds r4, #0x2e\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x38]\n"
    "adds r0, r5, #0\n"
    "adds r1, r4, #0\n"
    "bl _call_via_r2\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r5, #0\n"
    "adds r1, r4, #0\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "cmp r4, #0\n"
    "bne .L0802F730\n"
    "bl .L08031D78\n"
    ".L0802F730:\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x14]\n"
    "ldr r1, [r0, #0x28]\n"
    "mov r0, sl\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F758\n"
    ".L0802F742:\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x20]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "bl .L08031D78\n"
    ".align 2, 0\n"
    ".L0802F750: .4byte 0x000003FF\n"
    ".L0802F754: .4byte 0xFFFFFC00\n"
    ".L0802F758:\n"
    "ldr r0, [r4, #0x14]\n"
    "adds r0, #0x88\n"
    "ldr r2, [r0]\n"
    "adds r0, r4, #0\n"
    "movs r1, #0x3c\n"
    "bl _call_via_r2\n"
    "ldr r0, [sp, #0xf8]\n"
    "bl IsSick__C9Livestock\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F778\n"
    "adds r0, r4, #0\n"
    "movs r1, #7\n"
    "b .L0802F788\n"
    ".L0802F778:\n"
    "ldr r0, [sp, #0xf8]\n"
    "bl IsUnhappy__C9Livestock\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F796\n"
    "adds r0, r4, #0\n"
    "movs r1, #6\n"
    ".L0802F788:\n"
    "movs r2, #0\n"
    "bl func_08032118\n"
    "bl .L08031D78\n"
    ".L0802F792:\n"
    "ldr r4, [r4]\n"
    "b .L0802F7D2\n"
    ".L0802F796:\n"
    "cmp r6, #0\n"
    "beq .L0802F7A4\n"
    "adds r0, r4, #0\n"
    "movs r1, #1\n"
    "movs r2, #0\n"
    "bl func_08032118\n"
    ".L0802F7A4:\n"
    "ldr r0, [r5]\n"
    "movs r2, #0xa6\n"
    "lsls r2, r2, #1\n"
    "adds r0, r0, r2\n"
    "ldr r1, [r0]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0802F7CE\n"
    ".L0802F7BC:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802F792\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0802F7BC\n"
    ".L0802F7CE:\n"
    "subs r0, r5, #4\n"
    "ldr r4, [r0]\n"
    ".L0802F7D2:\n"
    "ldr r0, [sp, #0xf8]\n"
    "bl GetGrowthStage__C7Chicken\n"
    "movs r1, #0xa5\n"
    "cmp r0, #1\n"
    "bne .L0802F7E0\n"
    "movs r1, #0xcc\n"
    ".L0802F7E0:\n"
    "adds r0, r4, #0\n"
    "bl sub_08031B08\n"
    ".L0802F7E6:\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x34]\n"
    "movs r5, #0xe5\n"
    "lsls r5, r5, #5\n"
    "adds r0, r0, r5\n"
    "ldrh r2, [r4, #4]\n"
    "mov r6, sp\n"
    "ldr r1, .L0802F87C @ =0x000003FF\n"
    "mov sb, r1\n"
    "mov r3, sb\n"
    "ands r2, r3\n"
    "ldrh r3, [r6]\n"
    "ldr r5, .L0802F880 @ =0xFFFFFC00\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strh r1, [r6]\n"
    "lsls r4, r7, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r7, #0x3f\n"
    "mov ip, r7\n"
    "mov r1, ip\n"
    "ands r2, r1\n"
    "lsls r2, r2, #2\n"
    "ldrb r3, [r6, #1]\n"
    "mov r8, r3\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r7, r8\n"
    "ands r1, r7\n"
    "orrs r1, r2\n"
    "strb r1, [r6, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r1, sb\n"
    "ands r4, r1\n"
    "ldrh r2, [r6, #2]\n"
    "adds r1, r5, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r6, #2]\n"
    "ldr r4, [sp, #0xec]\n"
    "lsls r2, r4, #0x10\n"
    "lsrs r1, r2, #0x10\n"
    "mov r7, ip\n"
    "ands r1, r7\n"
    "lsls r1, r1, #2\n"
    "ldrb r4, [r6, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r1\n"
    "strb r3, [r6, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r1, sb\n"
    "ands r2, r1\n"
    "ldrh r1, [r6, #4]\n"
    "ands r5, r1\n"
    "orrs r5, r2\n"
    "strh r5, [r6, #4]\n"
    "mov r1, sp\n"
    "bl func_0800FFF4\n"
    "mov r2, sl\n"
    "ldr r0, [r2]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x38]\n"
    "movs r1, #0x4a\n"
    "bl _call_via_r2\n"
    "bl .L08031D78\n"
    ".align 2, 0\n"
    ".L0802F87C: .4byte 0x000003FF\n"
    ".L0802F880: .4byte 0xFFFFFC00\n"
    ".L0802F884:\n"
    "mov r2, sl\n"
    "adds r2, #0x88\n"
    "ldr r0, [r2, #4]\n"
    "ldr r1, [r2, #0xc]\n"
    "adds r0, r0, r1\n"
    "str r0, [r2, #4]\n"
    "ldr r0, [r2, #8]\n"
    "ldr r1, [r2, #0x10]\n"
    "adds r0, r0, r1\n"
    "str r0, [r2, #8]\n"
    "ldr r0, [r2, #0x18]\n"
    "ldr r3, .L0802F8AC @ =0xFFFFB556\n"
    "adds r0, r0, r3\n"
    "str r0, [r2, #0x18]\n"
    "ldr r1, [r2, #0x14]\n"
    "adds r1, r1, r0\n"
    "cmp r1, #0\n"
    "ble .L0802F8B0\n"
    "str r1, [r2, #0x14]\n"
    "b .L0802F8B6\n"
    ".align 2, 0\n"
    ".L0802F8AC: .4byte 0xFFFFB556\n"
    ".L0802F8B0:\n"
    "movs r0, #0\n"
    "str r0, [r2, #0x14]\n"
    "str r0, [r2, #0x18]\n"
    ".L0802F8B6:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0802F8C2\n"
    "movs r1, #1\n"
    ".L0802F8C2:\n"
    "cmp r1, #0\n"
    "bne .L0802F8CA\n"
    "bl .L08031F0E\n"
    ".L0802F8CA:\n"
    "movs r0, #0\n"
    "ldr r5, [sp, #0x13c]\n"
    "strb r0, [r5]\n"
    "mov r6, sl\n"
    "ldr r1, [r6, #0x38]\n"
    "adds r1, #0x54\n"
    "mov r0, sp\n"
    "bl func_0800F274\n"
    "ldr r0, [r6, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F1E4\n"
    "mov r4, sl\n"
    "adds r4, #0xa8\n"
    "str r0, [r4]\n"
    "ldr r0, [r6, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F368\n"
    "mov r1, sl\n"
    "adds r1, #0xb0\n"
    "strb r0, [r1]\n"
    "ldr r0, [r4]\n"
    "adds r5, r4, #0\n"
    "cmp r0, #0\n"
    "beq .L0802F906\n"
    "cmp r0, #1\n"
    "beq .L0802F924\n"
    "b .L0802F940\n"
    ".L0802F906:\n"
    "mov r7, sl\n"
    "ldr r1, [r7, #0x38]\n"
    "adds r1, #0x54\n"
    "add r4, sp, #4\n"
    "adds r0, r4, #0\n"
    "bl func_0800F1EC\n"
    "adds r0, r4, #0\n"
    "bl GetId__C4Food\n"
    "mov r1, sl\n"
    "adds r1, #0xac\n"
    "str r0, [r1]\n"
    "adds r7, r4, #0\n"
    "b .L0802F942\n"
    ".L0802F924:\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F238\n"
    "adds r1, r0, #0\n"
    "mov r0, sp\n"
    "adds r0, #0x42\n"
    "strb r1, [r0]\n"
    "bl GetId__C7Article\n"
    "mov r1, sl\n"
    "adds r1, #0xac\n"
    "str r0, [r1]\n"
    ".L0802F940:\n"
    "add r7, sp, #4\n"
    ".L0802F942:\n"
    "mov r2, sl\n"
    "ldr r0, [r2, #0x38]\n"
    "adds r0, #0x54\n"
    "bl func_0800F370\n"
    "ldr r0, [r5]\n"
    "cmp r0, #1\n"
    "bne .L0802F964\n"
    "mov r0, sl\n"
    "adds r0, #0xac\n"
    "ldr r0, [r0]\n"
    "cmp r0, #0x35\n"
    "bne .L0802F964\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x38]\n"
    "bl func_0800ED0C\n"
    ".L0802F964:\n"
    "mov r0, sl\n"
    "bl func_0802A56C\n"
    "mov r4, sl\n"
    "movs r5, #0xa\n"
    "ldrsh r3, [r4, r5]\n"
    "movs r0, #0xe\n"
    "ldrsh r6, [r4, r0]\n"
    "mov sb, r6\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "adds r1, r0, #0\n"
    "cmp r0, #1\n"
    "beq .L0802F99C\n"
    "cmp r0, #1\n"
    "bgt .L0802F98C\n"
    "cmp r0, #0\n"
    "beq .L0802F996\n"
    "b .L0802F9AA\n"
    ".L0802F98C:\n"
    "cmp r1, #2\n"
    "beq .L0802F9A4\n"
    "cmp r1, #3\n"
    "beq .L0802F9A8\n"
    "b .L0802F9AA\n"
    ".L0802F996:\n"
    "movs r1, #0x14\n"
    "add sb, r1\n"
    "b .L0802F9AA\n"
    ".L0802F99C:\n"
    "movs r2, #0x14\n"
    "rsbs r2, r2, #0\n"
    "add sb, r2\n"
    "b .L0802F9AA\n"
    ".L0802F9A4:\n"
    "subs r3, #0x14\n"
    "b .L0802F9AA\n"
    ".L0802F9A8:\n"
    "adds r3, #0x14\n"
    ".L0802F9AA:\n"
    "mov r4, sl\n"
    "ldrh r1, [r4, #4]\n"
    "ldr r5, .L0802FA28 @ =0x000003FF\n"
    "adds r6, r5, #0\n"
    "ands r1, r6\n"
    "ldrh r2, [r7]\n"
    "ldr r4, .L0802FA2C @ =0xFFFFFC00\n"
    "adds r0, r4, #0\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strh r0, [r7]\n"
    "lsls r3, r3, #0x10\n"
    "lsrs r1, r3, #0x10\n"
    "movs r0, #0x3f\n"
    "mov r8, r0\n"
    "ands r1, r0\n"
    "lsls r1, r1, #2\n"
    "ldrb r5, [r7, #1]\n"
    "movs r2, #3\n"
    "adds r0, r2, #0\n"
    "ands r0, r5\n"
    "orrs r0, r1\n"
    "strb r0, [r7, #1]\n"
    "lsrs r3, r3, #0x16\n"
    "ands r3, r6\n"
    "ldrh r1, [r7, #2]\n"
    "adds r0, r4, #0\n"
    "ands r0, r1\n"
    "orrs r0, r3\n"
    "strh r0, [r7, #2]\n"
    "mov r3, sb\n"
    "lsls r1, r3, #0x10\n"
    "lsrs r0, r1, #0x10\n"
    "mov r5, r8\n"
    "ands r0, r5\n"
    "lsls r0, r0, #2\n"
    "ldrb r3, [r7, #3]\n"
    "ands r2, r3\n"
    "orrs r2, r0\n"
    "strb r2, [r7, #3]\n"
    "lsrs r1, r1, #0x16\n"
    "ands r1, r6\n"
    "ldrh r0, [r7, #4]\n"
    "ands r4, r0\n"
    "orrs r4, r1\n"
    "strh r4, [r7, #4]\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0xac\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r3, [r1]\n"
    "adds r1, r7, #0\n"
    "mov r2, sp\n"
    "bl _call_via_r3\n"
    "mov r1, sl\n"
    "adds r1, #0xc5\n"
    "strb r0, [r1]\n"
    "bl .L08031F0E\n"
    ".align 2, 0\n"
    ".L0802FA28: .4byte 0x000003FF\n"
    ".L0802FA2C: .4byte 0xFFFFFC00\n"
    ".L0802FA30:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r5, r0, #0x18\n"
    "cmp r5, #0\n"
    "beq .L0802FA46\n"
    "bl .L08031F0E\n"
    ".L0802FA46:\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r5, [r3]\n"
    "adds r1, #0x3d\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "bl func_0802A56C\n"
    "mov r6, sl\n"
    "ldr r4, [r6, #0x38]\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x5c\n"
    "bl GetTool__C9ToolStack\n"
    "adds r1, r0, #0\n"
    "adds r0, r4, #0\n"
    "bl func_0800E530\n"
    "adds r1, r0, #0\n"
    "mov r0, sp\n"
    "adds r0, #0x43\n"
    "strb r1, [r0]\n"
    "bl GetId__C4Tool\n"
    "cmp r0, #0x4c\n"
    "bne .L0802FA7E\n"
    "bl .L08031BEE\n"
    ".L0802FA7E:\n"
    "cmp r0, #0x4c\n"
    "bgt .L0802FA8A\n"
    "cmp r0, #0x4b\n"
    "beq .L0802FABC\n"
    "bl .L08031F0E\n"
    ".L0802FA8A:\n"
    "cmp r0, #0x4d\n"
    "beq .L0802FA92\n"
    "bl .L08031F0E\n"
    ".L0802FA92:\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x38]\n"
    "bl func_0800E4DC\n"
    "cmp r0, #0x64\n"
    "bne .L0802FAA2\n"
    "bl .L08031F0E\n"
    ".L0802FAA2:\n"
    "ldr r0, [r7]\n"
    "ldr r3, [r0]\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #1\n"
    "adds r3, r3, r1\n"
    "add r1, sp, #0x44\n"
    "ldr r2, .L0802FAB8 @ =0x000003DF\n"
    "str r2, [sp, #0x44]\n"
    "str r5, [r1, #4]\n"
    "ldr r3, [r3]\n"
    "b .L0802FC00\n"
    ".align 2, 0\n"
    ".L0802FAB8: .4byte 0x000003DF\n"
    ".L0802FABC:\n"
    "mov r0, sp\n"
    "mov r1, sl\n"
    "bl GetLocation__C7AEntity\n"
    "mov r4, sl\n"
    "adds r4, #0x20\n"
    "ldrb r2, [r4]\n"
    "add r0, sp, #0x4c\n"
    "mov r1, sl\n"
    "bl func_0802A92C\n"
    "ldr r0, [sp, #0x4c]\n"
    "ldr r1, [sp, #0x50]\n"
    "str r0, [sp, #0x54]\n"
    "str r1, [sp, #0x58]\n"
    "add r2, sp, #0x54\n"
    "mov r3, sl\n"
    "ldr r0, [r3]\n"
    "ldr r1, [r0]\n"
    "movs r6, #0x9a\n"
    "lsls r6, r6, #1\n"
    "adds r1, r1, r6\n"
    "ldr r3, [r1]\n"
    "mov r1, sp\n"
    "bl _call_via_r3\n"
    "adds r3, r0, #0\n"
    "subs r0, r3, #1\n"
    "cmp r0, #0x29\n"
    "bhi .L0802FB3C\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0x96\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r2, [r1]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r2, r0, #0\n"
    "cmp r2, #0\n"
    "bne .L0802FB16\n"
    "bl .L08031F0E\n"
    ".L0802FB16:\n"
    "ldr r0, [r2, #0x14]\n"
    "ldr r1, [r0, #0x34]\n"
    "adds r0, r2, #0\n"
    "bl _call_via_r1\n"
    "adds r3, r0, #0\n"
    "cmp r3, #0\n"
    "bne .L0802FB2A\n"
    "bl .L08031F0E\n"
    ".L0802FB2A:\n"
    "ldr r0, [r7]\n"
    "ldr r2, [r0]\n"
    "movs r4, #0xa0\n"
    "lsls r4, r4, #1\n"
    "adds r2, r2, r4\n"
    "add r1, sp, #0x5c\n"
    "str r3, [sp, #0x5c]\n"
    "str r5, [r1, #4]\n"
    "b .L0802FBFE\n"
    ".L0802FB3C:\n"
    "ldrb r0, [r4]\n"
    "cmp r0, #1\n"
    "beq .L0802FB56\n"
    "cmp r0, #1\n"
    "bgt .L0802FB4C\n"
    "cmp r0, #0\n"
    "beq .L0802FB78\n"
    "b .L0802FBDA\n"
    ".L0802FB4C:\n"
    "cmp r0, #2\n"
    "beq .L0802FBBC\n"
    "cmp r0, #3\n"
    "beq .L0802FBC6\n"
    "b .L0802FBDA\n"
    ".L0802FB56:\n"
    "mov r3, sp\n"
    "mov r0, sp\n"
    "ldrb r4, [r0, #3]\n"
    "lsrs r2, r4, #2\n"
    "ldrh r1, [r0, #4]\n"
    "ldr r5, .L0802FB70 @ =0x000003FF\n"
    "ands r1, r5\n"
    "lsls r1, r1, #6\n"
    "orrs r1, r2\n"
    "lsls r1, r1, #0x10\n"
    "ldr r6, .L0802FB74 @ =0xFFF00000\n"
    "adds r1, r1, r6\n"
    "b .L0802FB92\n"
    ".align 2, 0\n"
    ".L0802FB70: .4byte 0x000003FF\n"
    ".L0802FB74: .4byte 0xFFF00000\n"
    ".L0802FB78:\n"
    "mov r3, sp\n"
    "mov r0, sp\n"
    "ldrb r4, [r0, #3]\n"
    "lsrs r2, r4, #2\n"
    "ldrh r1, [r0, #4]\n"
    "ldr r5, .L0802FBB4 @ =0x000003FF\n"
    "ands r1, r5\n"
    "lsls r1, r1, #6\n"
    "orrs r1, r2\n"
    "lsls r1, r1, #0x10\n"
    "movs r7, #0x80\n"
    "lsls r7, r7, #0xd\n"
    "adds r1, r1, r7\n"
    ".L0802FB92:\n"
    "lsrs r2, r1, #0x10\n"
    "movs r0, #0x3f\n"
    "ands r2, r0\n"
    "lsls r2, r2, #2\n"
    "movs r0, #3\n"
    "ands r0, r4\n"
    "orrs r0, r2\n"
    "strb r0, [r3, #3]\n"
    "lsrs r1, r1, #0x16\n"
    "ands r1, r5\n"
    "ldrh r2, [r3, #4]\n"
    "ldr r0, .L0802FBB8 @ =0xFFFFFC00\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strh r0, [r3, #4]\n"
    "b .L0802FBDA\n"
    ".align 2, 0\n"
    ".L0802FBB4: .4byte 0x000003FF\n"
    ".L0802FBB8: .4byte 0xFFFFFC00\n"
    ".L0802FBBC:\n"
    "ldr r0, [sp]\n"
    "lsls r1, r0, #6\n"
    "asrs r1, r1, #0x10\n"
    "subs r1, #0x10\n"
    "b .L0802FBCE\n"
    ".L0802FBC6:\n"
    "ldr r0, [sp]\n"
    "lsls r1, r0, #6\n"
    "asrs r1, r1, #0x10\n"
    "adds r1, #0x10\n"
    ".L0802FBCE:\n"
    "lsls r1, r1, #0x10\n"
    "lsrs r1, r1, #6\n"
    "ldr r2, .L0802FC0C @ =0xFC0003FF\n"
    "ands r2, r0\n"
    "orrs r2, r1\n"
    "str r2, [sp]\n"
    ".L0802FBDA:\n"
    "mov r0, sp\n"
    "bl func_080A3FE0\n"
    "cmp r0, #2\n"
    "beq .L0802FBE8\n"
    "bl .L08031F0E\n"
    ".L0802FBE8:\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r2, [r0]\n"
    "movs r3, #0xa0\n"
    "lsls r3, r3, #1\n"
    "adds r2, r2, r3\n"
    "add r1, sp, #0x64\n"
    "ldr r3, .L0802FC10 @ =0x0000034F\n"
    "movs r4, #0\n"
    "str r3, [sp, #0x64]\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".globl sub_0802F990\n"
    ".thumb_func\n"
    "sub_0802F990:\n"
    "str r4, [r1, #4]\n"
    ".L0802FBFE:\n"
    "ldr r3, [r2]\n"
    ".L0802FC00:\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "bl .L08031F0E\n"
    ".align 2, 0\n"
    ".L0802FC0C: .4byte 0xFC0003FF\n"
    ".L0802FC10: .4byte 0x0000034F\n"
    ".L0802FC14:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0802FC20\n"
    "movs r1, #1\n"
    ".L0802FC20:\n"
    "adds r3, r1, #0\n"
    "cmp r3, #0\n"
    "bne .L0802FC2A\n"
    "bl sub_08030B9E\n"
    ".L0802FC2A:\n"
    "mov r1, sl\n"
    "adds r1, #0x78\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "movs r3, #0\n"
    "mov r5, sl\n"
    "ldrh r2, [r5, #4]\n"
    "str r1, [sp, #0x160]\n"
    "cmp r2, #0x33\n"
    "ble .L0802FC46\n"
    "ldr r0, .L0802FC94 @ =0x00000233\n"
    "cmp r2, r0\n"
    "bgt .L0802FC46\n"
    "movs r3, #1\n"
    ".L0802FC46:\n"
    "adds r6, r3, #0\n"
    "mov r0, sl\n"
    "adds r0, #0x3f\n"
    "ldrb r1, [r0]\n"
    "adds r7, r0, #0\n"
    "cmp r1, #0\n"
    "blt .L0802FCBC\n"
    "cmp r1, #1\n"
    "ble .L0802FC60\n"
    "cmp r1, #4\n"
    "bgt .L0802FCBC\n"
    "cmp r1, #3\n"
    "blt .L0802FCBC\n"
    ".L0802FC60:\n"
    "ldr r0, .L0802FC98 @ =gUnk_080F1170\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r0, #4]\n"
    "mov r0, sl\n"
    "bl func_0802A9C0\n"
    "mov r0, sl\n"
    "adds r0, #0xb2\n"
    "ldrb r3, [r0]\n"
    "movs r1, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "cmp r0, #0x1a\n"
    "bhi .L0802FC7E\n"
    "movs r1, #1\n"
    ".L0802FC7E:\n"
    "cmp r1, #0\n"
    "beq .L0802FC9C\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "b .L0802FC9E\n"
    ".align 2, 0\n"
    ".L0802FC94: .4byte 0x00000233\n"
    ".L0802FC98: .4byte gUnk_080F1170\n"
    ".L0802FC9C:\n"
    "movs r4, #0\n"
    ".L0802FC9E:\n"
    "cmp r4, #0\n"
    "beq .L0802FCBC\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x44]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802FCBC\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x64]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    ".L0802FCBC:\n"
    "mov r2, sl\n"
    "ldr r4, [r2, #0x38]\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x5c\n"
    "bl GetTool__C9ToolStack\n"
    "adds r1, r0, #0\n"
    "adds r0, r4, #0\n"
    "bl func_0800E530\n"
    "adds r1, r0, #0\n"
    "add r0, sp, #0x6c\n"
    "strb r1, [r0]\n"
    "bl GetId__C4Tool\n"
    "cmp r0, #0x15\n"
    "beq .L0802FCE4\n"
    "cmp r0, #0x2d\n"
    "beq .L0802FD44\n"
    "b .L0802FD9A\n"
    ".L0802FCE4:\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x34]\n"
    "movs r4, #0xd2\n"
    "lsls r4, r4, #6\n"
    "adds r0, r0, r4\n"
    "movs r1, #0x15\n"
    "bl func_0809BEEC\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802FD9A\n"
    "mov r0, sl\n"
    "ldr r5, [r0, #0x38]\n"
    "mov r4, sp\n"
    "adds r4, #0x6d\n"
    "adds r0, r4, #0\n"
    "movs r1, #0x16\n"
    "bl __4ToolUi\n"
    "ldrb r1, [r4]\n"
    "mov r0, sp\n"
    "movs r2, #1\n"
    "bl __9ToolStackG4ToolUi\n"
    "adds r5, #0x5c\n"
    "adds r0, r5, #0\n"
    "mov r1, sp\n"
    "movs r2, #2\n"
    "bl memcpy\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r2, [r0]\n"
    "movs r3, #0xa0\n"
    "lsls r3, r3, #1\n"
    "adds r2, r2, r3\n"
    "add r1, sp, #0x70\n"
    "ldr r3, .L0802FD40 @ =0x000003DE\n"
    "movs r4, #0\n"
    "str r3, [sp, #0x70]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "b .L0802FD9A\n"
    ".align 2, 0\n"
    ".L0802FD40: .4byte 0x000003DE\n"
    ".L0802FD44:\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x34]\n"
    "movs r5, #0xd2\n"
    "lsls r5, r5, #6\n"
    "adds r0, r0, r5\n"
    "movs r1, #0x2d\n"
    "bl func_0809BEEC\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0802FD9A\n"
    "ldr r5, [r4, #0x38]\n"
    "add r4, sp, #0x78\n"
    "adds r0, r4, #0\n"
    "movs r1, #0x2e\n"
    "bl __4ToolUi\n"
    "ldrb r1, [r4]\n"
    "mov r0, sp\n"
    "movs r2, #1\n"
    "bl __9ToolStackG4ToolUi\n"
    "adds r5, #0x5c\n"
    "adds r0, r5, #0\n"
    "mov r1, sp\n"
    "movs r2, #2\n"
    "bl memcpy\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r2, [r0]\n"
    "movs r3, #0xa0\n"
    "lsls r3, r3, #1\n"
    "adds r2, r2, r3\n"
    "add r1, sp, #0x7c\n"
    "ldr r3, .L0802FDB0 @ =0x000003DE\n"
    "movs r4, #0\n"
    "str r3, [sp, #0x7c]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    ".L0802FD9A:\n"
    "ldrb r0, [r7]\n"
    "cmp r0, #0xd\n"
    "bls .L0802FDA4\n"
    "bl .L08031C7C\n"
    ".L0802FDA4:\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L0802FDB4 @ =.L0802FDB8\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L0802FDB0: .4byte 0x000003DE\n"
    ".L0802FDB4: .4byte .L0802FDB8\n"
    ".L0802FDB8: @ jump table\n"
    ".4byte .L0802FDF0 @ case 0\n"
    ".4byte .L0802FECA @ case 1\n"
    ".4byte .L0802FFE8 @ case 2\n"
    ".4byte .L080300E2 @ case 3\n"
    ".4byte .L08030260 @ case 4\n"
    ".4byte .L0803058C @ case 5\n"
    ".4byte .L080309F0 @ case 6\n"
    ".4byte .L08030AA6 @ case 7\n"
    ".4byte .L0803080C @ case 8\n"
    ".4byte .L08030BD6 @ case 9\n"
    ".4byte .L08030C2A @ case 10\n"
    ".4byte .L08030D08 @ case 11\n"
    ".4byte .L08030DD4 @ case 12\n"
    ".4byte .L08030B5A @ case 13\n"
    ".L0802FDF0:\n"
    "ldr r0, .L0802FE14 @ =gUnk_080F1230\n"
    "mov r4, sl\n"
    "str r0, [r4, #0x48]\n"
    "mov r1, sl\n"
    "adds r1, #0x4e\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x40\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #6\n"
    "bhi .L0802FEC4\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L0802FE18 @ =.L0802FE1C\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L0802FE14: .4byte gUnk_080F1230\n"
    ".L0802FE18: .4byte .L0802FE1C\n"
    ".L0802FE1C: @ jump table\n"
    ".4byte .L0802FE38 @ case 0\n"
    ".4byte .L0802FE4C @ case 1\n"
    ".4byte .L0802FE60 @ case 2\n"
    ".4byte .L0802FE74 @ case 3\n"
    ".4byte .L0802FE88 @ case 4\n"
    ".4byte .L0802FE9C @ case 5\n"
    ".4byte .L0802FEB0 @ case 6\n"
    ".L0802FE38:\n"
    "mov r0, sl\n"
    "adds r0, #0x4c\n"
    "movs r1, #3\n"
    "strb r1, [r0]\n"
    "adds r0, #1\n"
    "strb r1, [r0]\n"
    "mov r1, sl\n"
    "adds r1, #0x4f\n"
    "movs r0, #1\n"
    "b .L0802FEC2\n"
    ".L0802FE4C:\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "movs r0, #2\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #4\n"
    "strb r0, [r1]\n"
    "adds r1, #2\n"
    "movs r0, #1\n"
    "b .L0802FEC2\n"
    ".L0802FE60:\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #5\n"
    "strb r0, [r1]\n"
    "adds r1, #2\n"
    "movs r0, #1\n"
    "b .L0802FEC2\n"
    ".L0802FE74:\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #8\n"
    "strb r0, [r1]\n"
    "adds r1, #2\n"
    "movs r0, #1\n"
    "b .L0802FEC2\n"
    ".L0802FE88:\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0x18\n"
    "strb r0, [r1]\n"
    "adds r1, #2\n"
    "movs r0, #2\n"
    "b .L0802FEC2\n"
    ".L0802FE9C:\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0x50\n"
    "strb r0, [r1]\n"
    "adds r1, #2\n"
    "movs r0, #3\n"
    "b .L0802FEC2\n"
    ".L0802FEB0:\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xe0\n"
    "strb r0, [r1]\n"
    "adds r1, #2\n"
    "movs r0, #4\n"
    ".L0802FEC2:\n"
    "strb r0, [r1]\n"
    ".L0802FEC4:\n"
    "movs r0, #0x1c\n"
    "bl sub_080317F2\n"
    ".L0802FECA:\n"
    "mov r0, sl\n"
    "adds r0, #0x40\n"
    "ldrb r1, [r0]\n"
    "str r0, [sp, #0x140]\n"
    "cmp r1, #4\n"
    "bls .L0802FEF0\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r3, [r0]\n"
    "adds r3, #0xf0\n"
    "ldrh r1, [r6, #4]\n"
    "ldr r7, [sp, #0x140]\n"
    "ldrb r2, [r7]\n"
    "ldr r3, [r3]\n"
    "bl _call_via_r3\n"
    "ldr r1, [sp, #0x160]\n"
    "strb r0, [r1]\n"
    "b .L0802FFAA\n"
    ".L0802FEF0:\n"
    "mov r2, sl\n"
    "movs r3, #0xa\n"
    "ldrsh r4, [r2, r3]\n"
    "movs r5, #0xe\n"
    "ldrsh r7, [r2, r5]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #1\n"
    "beq .L0802FF18\n"
    "cmp r0, #1\n"
    "bgt .L0802FF0E\n"
    "cmp r0, #0\n"
    "beq .L0802FF1C\n"
    "b .L0802FF26\n"
    ".L0802FF0E:\n"
    "cmp r0, #2\n"
    "beq .L0802FF20\n"
    "cmp r0, #3\n"
    "beq .L0802FF24\n"
    "b .L0802FF26\n"
    ".L0802FF18:\n"
    "subs r7, #0x10\n"
    "b .L0802FF26\n"
    ".L0802FF1C:\n"
    "adds r7, #0x10\n"
    "b .L0802FF26\n"
    ".L0802FF20:\n"
    "subs r4, #0x10\n"
    "b .L0802FF26\n"
    ".L0802FF24:\n"
    "adds r4, #0x10\n"
    ".L0802FF26:\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xd0\n"
    "str r1, [sp, #0x100]\n"
    "ldrh r2, [r6, #4]\n"
    "mov r6, sp\n"
    "ldr r1, .L0802FFDC @ =0x000003FF\n"
    "mov sb, r1\n"
    "mov r3, sb\n"
    "ands r2, r3\n"
    "ldrh r3, [r6]\n"
    "ldr r5, .L0802FFE0 @ =0xFFFFFC00\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strh r1, [r6]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r1, #0x3f\n"
    "mov ip, r1\n"
    "ands r2, r1\n"
    "lsls r2, r2, #2\n"
    "str r2, [sp, #0x184]\n"
    "ldrb r2, [r6, #1]\n"
    "mov r8, r2\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r2, r8\n"
    "ands r1, r2\n"
    "ldr r2, [sp, #0x184]\n"
    "orrs r1, r2\n"
    "strb r1, [r6, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r1, sb\n"
    "ands r4, r1\n"
    "ldrh r2, [r6, #2]\n"
    "adds r1, r5, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r6, #2]\n"
    "lsls r2, r7, #0x10\n"
    "lsrs r1, r2, #0x10\n"
    "mov r4, ip\n"
    "ands r1, r4\n"
    "lsls r1, r1, #2\n"
    "ldrb r4, [r6, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r1\n"
    "strb r3, [r6, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r7, sb\n"
    "ands r2, r7\n"
    "ldrh r1, [r6, #4]\n"
    "ands r5, r1\n"
    "orrs r5, r2\n"
    "strh r5, [r6, #4]\n"
    "ldr r1, [sp, #0x140]\n"
    "ldrb r2, [r1]\n"
    "ldr r4, [sp, #0x100]\n"
    "ldr r3, [r4]\n"
    "mov r1, sp\n"
    "bl _call_via_r3\n"
    "ldr r5, [sp, #0x160]\n"
    "strb r0, [r5]\n"
    ".L0802FFAA:\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x34]\n"
    "ldr r7, .L0802FFE4 @ =0x000034C4\n"
    "adds r0, r0, r7\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L0802FFD4\n"
    "ldr r0, [r6, #0x38]\n"
    "movs r1, #2\n"
    ".L0802FFBC:\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "ldr r1, [sp, #0x160]\n"
    "ldrb r0, [r1]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L0802FFCE\n"
    "movs r1, #0x64\n"
    ".L0802FFCE:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    ".L0802FFD4:\n"
    "movs r0, #0\n"
    "bl .L08031F0A\n"
    ".align 2, 0\n"
    ".L0802FFDC: .4byte 0x000003FF\n"
    ".L0802FFE0: .4byte 0xFFFFFC00\n"
    ".L0802FFE4: .4byte 0x000034C4\n"
    ".L0802FFE8:\n"
    "mov r1, sl\n"
    "adds r1, #0x4a\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x40\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #6\n"
    "bhi .L080300DC\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L08030008 @ =.L0803000C\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L08030008: .4byte .L0803000C\n"
    ".L0803000C: @ jump table\n"
    ".4byte .L08030028 @ case 0\n"
    ".4byte .L0803003A @ case 1\n"
    ".4byte .L08030058 @ case 2\n"
    ".4byte .L08030072 @ case 3\n"
    ".4byte .L0803008E @ case 4\n"
    ".4byte .L080300A8 @ case 5\n"
    ".4byte .L080300C2 @ case 6\n"
    ".L08030028:\n"
    "mov r0, sl\n"
    "adds r0, #0x48\n"
    "movs r2, #0\n"
    "movs r1, #1\n"
    "strb r1, [r0]\n"
    "adds r0, #1\n"
    "strb r2, [r0]\n"
    "adds r0, #3\n"
    "b .L08030086\n"
    ".L0803003A:\n"
    "mov r0, sl\n"
    "adds r0, #0x48\n"
    "movs r1, #1\n"
    "strb r1, [r0]\n"
    "mov r2, sl\n"
    "adds r2, #0x49\n"
    "movs r0, #0xff\n"
    "strb r0, [r2]\n"
    "mov r0, sl\n"
    "adds r0, #0x4c\n"
    "strb r1, [r0]\n"
    "mov r1, sl\n"
    "adds r1, #0x4d\n"
    "movs r0, #3\n"
    "b .L080300DA\n"
    ".L08030058:\n"
    "mov r1, sl\n"
    "adds r1, #0x48\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xff\n"
    "strb r0, [r1]\n"
    "adds r1, #3\n"
    "movs r0, #2\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #3\n"
    "b .L080300DA\n"
    ".L08030072:\n"
    "mov r1, sl\n"
    "adds r1, #0x48\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xff\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x4c\n"
    "movs r1, #3\n"
    ".L08030086:\n"
    "strb r1, [r0]\n"
    "adds r0, #1\n"
    "strb r1, [r0]\n"
    "b .L080300DC\n"
    ".L0803008E:\n"
    "mov r1, sl\n"
    "adds r1, #0x48\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xfe\n"
    "strb r0, [r1]\n"
    "adds r1, #3\n"
    "movs r0, #3\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #5\n"
    "b .L080300DA\n"
    ".L080300A8:\n"
    "mov r1, sl\n"
    "adds r1, #0x48\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xfa\n"
    "strb r0, [r1]\n"
    "adds r1, #3\n"
    "movs r0, #6\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xd\n"
    "b .L080300DA\n"
    ".L080300C2:\n"
    "mov r1, sl\n"
    "adds r1, #0x48\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0xf6\n"
    "strb r0, [r1]\n"
    "adds r1, #3\n"
    "movs r0, #0xc\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "movs r0, #0x15\n"
    ".L080300DA:\n"
    "strb r0, [r1]\n"
    ".L080300DC:\n"
    "movs r0, #0x1a\n"
    "bl .L08031E84\n"
    ".L080300E2:\n"
    "cmp r6, #0\n"
    "beq .L080301C8\n"
    "mov r5, sl\n"
    "movs r6, #0xa\n"
    "ldrsh r4, [r5, r6]\n"
    "movs r0, #0xe\n"
    "ldrsh r7, [r5, r0]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "adds r1, r0, #0\n"
    "cmp r0, #1\n"
    "beq .L08030110\n"
    "cmp r0, #1\n"
    "bgt .L08030106\n"
    "cmp r0, #0\n"
    "beq .L08030114\n"
    "b .L0803011E\n"
    ".L08030106:\n"
    "cmp r1, #2\n"
    "beq .L08030118\n"
    "cmp r1, #3\n"
    "beq .L0803011C\n"
    "b .L0803011E\n"
    ".L08030110:\n"
    "subs r7, #0x10\n"
    "b .L0803011E\n"
    ".L08030114:\n"
    "adds r7, #0x10\n"
    "b .L0803011E\n"
    ".L08030118:\n"
    "subs r4, #0x10\n"
    "b .L0803011E\n"
    ".L0803011C:\n"
    "adds r4, #0x10\n"
    ".L0803011E:\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xc8\n"
    "str r1, [sp, #0x104]\n"
    "mov r3, sl\n"
    "ldrh r2, [r3, #4]\n"
    "mov r6, sp\n"
    "ldr r5, .L080301BC @ =0x000003FF\n"
    "mov sb, r5\n"
    "mov r1, sb\n"
    "ands r2, r1\n"
    "ldrh r3, [r6]\n"
    "ldr r5, .L080301C0 @ =0xFFFFFC00\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strh r1, [r6]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r3, #0x3f\n"
    "mov ip, r3\n"
    "ands r2, r3\n"
    "lsls r2, r2, #2\n"
    "str r2, [sp, #0x184]\n"
    "ldrb r1, [r6, #1]\n"
    "mov r8, r1\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r2, r8\n"
    "ands r1, r2\n"
    "ldr r2, [sp, #0x184]\n"
    "orrs r1, r2\n"
    "strb r1, [r6, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r1, sb\n"
    "ands r4, r1\n"
    "ldrh r2, [r6, #2]\n"
    "adds r1, r5, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r6, #2]\n"
    "lsls r2, r7, #0x10\n"
    "lsrs r1, r2, #0x10\n"
    "mov r4, ip\n"
    "ands r1, r4\n"
    "lsls r1, r1, #2\n"
    "ldrb r4, [r6, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r1\n"
    "strb r3, [r6, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r7, sb\n"
    "ands r2, r7\n"
    "ldrh r1, [r6, #4]\n"
    "ands r5, r1\n"
    "orrs r5, r2\n"
    "strh r5, [r6, #4]\n"
    "add r4, sp, #0x84\n"
    "ldr r1, [sp, #0x104]\n"
    "ldr r3, [r1]\n"
    "mov r1, sp\n"
    "adds r2, r4, #0\n"
    "bl _call_via_r3\n"
    "ldr r2, [sp, #0x160]\n"
    "strb r0, [r2]\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x34]\n"
    "ldr r5, .L080301C4 @ =0x000034C4\n"
    "adds r0, r0, r5\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L080301B4\n"
    "b .L0803034C\n"
    ".L080301B4:\n"
    "ldr r0, [r3, #0x38]\n"
    "movs r1, #0\n"
    "b .L08030334\n"
    ".align 2, 0\n"
    ".L080301BC: .4byte 0x000003FF\n"
    ".L080301C0: .4byte 0xFFFFFC00\n"
    ".L080301C4: .4byte 0x000034C4\n"
    ".L080301C8:\n"
    "mov r0, sl\n"
    "adds r0, #0x48\n"
    "strb r6, [r0]\n"
    "adds r0, #8\n"
    "movs r4, #0\n"
    "strh r6, [r0]\n"
    "adds r0, #2\n"
    "strb r4, [r0]\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xf4\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r1, .L08030218 @ =gUnk_080F1178\n"
    "mov r2, sl\n"
    "adds r2, #0x40\n"
    "ldrb r0, [r2]\n"
    "adds r0, r0, r1\n"
    "ldrb r0, [r0]\n"
    "mov r1, sl\n"
    "adds r1, #0x49\n"
    "strb r0, [r1]\n"
    "ldrb r0, [r2]\n"
    "cmp r0, #4\n"
    "bhi .L0803021C\n"
    "mov r0, sl\n"
    "adds r0, #0x4a\n"
    "strb r4, [r0]\n"
    "adds r0, #1\n"
    "strb r4, [r0]\n"
    "adds r0, #1\n"
    "movs r1, #1\n"
    "strb r1, [r0]\n"
    "adds r0, #1\n"
    "strb r4, [r0]\n"
    "adds r0, #1\n"
    "strb r4, [r0]\n"
    "b .L0803025A\n"
    ".align 2, 0\n"
    ".L08030218: .4byte gUnk_080F1178\n"
    ".L0803021C:\n"
    "cmp r0, #5\n"
    "bhi .L0803023E\n"
    "mov r0, sl\n"
    "adds r0, #0x4a\n"
    "strb r4, [r0]\n"
    "mov r1, sl\n"
    "adds r1, #0x4b\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x4e\n"
    "strb r4, [r0]\n"
    "b .L0803025A\n"
    ".L0803023E:\n"
    "cmp r0, #6\n"
    "bhi .L0803025A\n"
    "mov r1, sl\n"
    "adds r1, #0x4a\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    "adds r1, #1\n"
    "strb r0, [r1]\n"
    ".L0803025A:\n"
    "movs r0, #0x19\n"
    "bl .L08031C7E\n"
    ".L08030260:\n"
    "cmp r6, #0\n"
    "bne .L08030266\n"
    "b .L08030364\n"
    ".L08030266:\n"
    "mov r2, sl\n"
    "movs r3, #0xa\n"
    "ldrsh r4, [r2, r3]\n"
    "movs r5, #0xe\n"
    "ldrsh r7, [r2, r5]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "adds r1, r0, #0\n"
    "cmp r0, #1\n"
    "beq .L08030290\n"
    "cmp r0, #1\n"
    "bgt .L08030286\n"
    "cmp r0, #0\n"
    "beq .L08030294\n"
    "b .L0803029E\n"
    ".L08030286:\n"
    "cmp r1, #2\n"
    "beq .L08030298\n"
    "cmp r1, #3\n"
    "beq .L0803029C\n"
    "b .L0803029E\n"
    ".L08030290:\n"
    "subs r7, #0x10\n"
    "b .L0803029E\n"
    ".L08030294:\n"
    "adds r7, #0x10\n"
    "b .L0803029E\n"
    ".L08030298:\n"
    "subs r4, #0x10\n"
    "b .L0803029E\n"
    ".L0803029C:\n"
    "adds r4, #0x10\n"
    ".L0803029E:\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xcc\n"
    "str r1, [sp, #0x108]\n"
    "ldrh r2, [r6, #4]\n"
    "mov r6, sp\n"
    "ldr r1, .L08030358 @ =0x000003FF\n"
    "mov sb, r1\n"
    "mov r3, sb\n"
    "ands r2, r3\n"
    "ldrh r3, [r6]\n"
    "ldr r5, .L0803035C @ =0xFFFFFC00\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strh r1, [r6]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r1, #0x3f\n"
    "mov ip, r1\n"
    "ands r2, r1\n"
    "lsls r2, r2, #2\n"
    "str r2, [sp, #0x184]\n"
    "ldrb r2, [r6, #1]\n"
    "mov r8, r2\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r2, r8\n"
    "ands r1, r2\n"
    "ldr r2, [sp, #0x184]\n"
    "orrs r1, r2\n"
    "strb r1, [r6, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r1, sb\n"
    "ands r4, r1\n"
    "ldrh r2, [r6, #2]\n"
    "adds r1, r5, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r6, #2]\n"
    "lsls r2, r7, #0x10\n"
    "lsrs r1, r2, #0x10\n"
    "mov r4, ip\n"
    "ands r1, r4\n"
    "lsls r1, r1, #2\n"
    "ldrb r4, [r6, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r1\n"
    "strb r3, [r6, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r7, sb\n"
    "ands r2, r7\n"
    "ldrh r1, [r6, #4]\n"
    "ands r5, r1\n"
    "orrs r5, r2\n"
    "strh r5, [r6, #4]\n"
    "add r4, sp, #0x88\n"
    "ldr r1, [sp, #0x108]\n"
    "ldr r3, [r1]\n"
    "mov r1, sp\n"
    "adds r2, r4, #0\n"
    "bl _call_via_r3\n"
    "ldr r2, [sp, #0x160]\n"
    "strb r0, [r2]\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x34]\n"
    "ldr r5, .L08030360 @ =0x000034C4\n"
    "adds r0, r0, r5\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L0803034C\n"
    "ldr r0, [r3, #0x38]\n"
    "movs r1, #3\n"
    ".L08030334:\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "ldr r6, [sp, #0x160]\n"
    "ldrb r0, [r6]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L08030346\n"
    "movs r1, #0x64\n"
    ".L08030346:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    ".L0803034C:\n"
    "ldr r1, [r4]\n"
    "mov r0, sl\n"
    "bl func_080258F8\n"
    "bl .L08031F0E\n"
    ".align 2, 0\n"
    ".L08030358: .4byte 0x000003FF\n"
    ".L0803035C: .4byte 0xFFFFFC00\n"
    ".L08030360: .4byte 0x000034C4\n"
    ".L08030364:\n"
    "mov r0, sl\n"
    "adds r0, #0x40\n"
    "ldrb r1, [r0]\n"
    "str r0, [sp, #0x140]\n"
    "cmp r1, #6\n"
    "bne .L08030382\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r3, [r0]\n"
    "adds r3, #0xec\n"
    "ldrh r1, [r7, #4]\n"
    "ldr r4, [sp, #0x140]\n"
    "ldrb r2, [r4]\n"
    "ldr r3, [r3]\n"
    "b .L08030560\n"
    ".L08030382:\n"
    "cmp r1, #5\n"
    "beq .L08030388\n"
    "b .L080304AC\n"
    ".L08030388:\n"
    "movs r1, #0\n"
    "mov r6, sl\n"
    "adds r6, #0x20\n"
    "str r6, [sp, #0x138]\n"
    "add r7, sp, #0x8c\n"
    "mov r8, r7\n"
    "mov r7, sp\n"
    "mov sb, r8\n"
    ".L08030398:\n"
    "movs r0, #0\n"
    "subs r2, r1, #4\n"
    "str r2, [sp, #0x12c]\n"
    "adds r1, #1\n"
    "str r1, [sp, #0x130]\n"
    "str r2, [sp, #0x10c]\n"
    ".L080303A4:\n"
    "adds r0, #1\n"
    "mov r3, r8\n"
    "str r0, [r3]\n"
    "ldr r4, [sp, #0x10c]\n"
    "mov r5, sb\n"
    "str r4, [r5, #4]\n"
    "ldr r6, [sp, #0x138]\n"
    "ldrb r1, [r6]\n"
    "str r0, [sp, #0x134]\n"
    "cmp r1, #1\n"
    "beq .L080303D8\n"
    "cmp r1, #1\n"
    "bgt .L080303C4\n"
    "cmp r1, #0\n"
    "beq .L080303CA\n"
    "b .L080303F4\n"
    ".L080303C4:\n"
    "cmp r1, #2\n"
    "beq .L080303EA\n"
    "b .L080303F4\n"
    ".L080303CA:\n"
    "mov r0, r8\n"
    "ldr r1, [r0]\n"
    "ldr r2, [sp, #0x10c]\n"
    "mov r3, sb\n"
    "str r2, [r3]\n"
    "str r1, [r3, #4]\n"
    "b .L080303F4\n"
    ".L080303D8:\n"
    "mov r4, r8\n"
    "ldr r1, [r4]\n"
    "ldr r5, [sp, #0x12c]\n"
    "rsbs r0, r5, #0\n"
    "mov r6, sb\n"
    "str r0, [r6]\n"
    "rsbs r0, r1, #0\n"
    "str r0, [r6, #4]\n"
    "b .L080303F4\n"
    ".L080303EA:\n"
    "mov r1, r8\n"
    "ldr r0, [r1]\n"
    "rsbs r0, r0, #0\n"
    "mov r2, sb\n"
    "str r0, [r2]\n"
    ".L080303F4:\n"
    "mov r3, sl\n"
    "ldr r0, [r3]\n"
    "ldr r6, [r0]\n"
    "adds r6, #0xc4\n"
    "mov ip, r6\n"
    "ldrh r4, [r3, #4]\n"
    "movs r5, #0xa\n"
    "ldrsh r1, [r3, r5]\n"
    "mov r6, r8\n"
    "ldr r3, [r6]\n"
    "mov r5, sl\n"
    "movs r6, #0xe\n"
    "ldrsh r2, [r5, r6]\n"
    "mov r6, sb\n"
    "ldr r5, [r6, #4]\n"
    "lsls r3, r3, #4\n"
    "adds r3, r3, r1\n"
    "lsls r5, r5, #4\n"
    "adds r5, r5, r2\n"
    "ldr r1, .L080304A4 @ =0x000003FF\n"
    "ands r4, r1\n"
    "ldrh r2, [r7]\n"
    "ldr r1, .L080304A8 @ =0xFFFFFC00\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r7]\n"
    "lsls r3, r3, #0x10\n"
    "lsrs r2, r3, #0x10\n"
    "movs r4, #0x3f\n"
    "ands r2, r4\n"
    "lsls r2, r2, #2\n"
    "ldrb r4, [r7, #1]\n"
    "movs r1, #3\n"
    "ands r1, r4\n"
    "orrs r1, r2\n"
    "strb r1, [r7, #1]\n"
    "lsrs r3, r3, #0x16\n"
    "ldr r6, .L080304A4 @ =0x000003FF\n"
    "ands r3, r6\n"
    "ldrh r2, [r7, #2]\n"
    "ldr r1, .L080304A8 @ =0xFFFFFC00\n"
    "ands r1, r2\n"
    "orrs r1, r3\n"
    "strh r1, [r7, #2]\n"
    "lsls r5, r5, #0x10\n"
    "lsrs r2, r5, #0x10\n"
    "movs r1, #0x3f\n"
    "ands r2, r1\n"
    "lsls r2, r2, #2\n"
    "ldrb r3, [r7, #3]\n"
    "movs r1, #3\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strb r1, [r7, #3]\n"
    "lsrs r5, r5, #0x16\n"
    "ands r5, r6\n"
    "ldrh r2, [r7, #4]\n"
    "ldr r1, .L080304A8 @ =0xFFFFFC00\n"
    "ands r1, r2\n"
    "orrs r1, r5\n"
    "strh r1, [r7, #4]\n"
    "ldr r3, [sp, #0x140]\n"
    "ldrb r2, [r3]\n"
    "mov r4, ip\n"
    "ldr r3, [r4]\n"
    "mov r1, sp\n"
    "bl _call_via_r3\n"
    "ldr r5, [sp, #0x160]\n"
    "ldrb r1, [r5]\n"
    "rsbs r2, r1, #0\n"
    "orrs r2, r1\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r0, r0, #0x18\n"
    "rsbs r1, r0, #0\n"
    "orrs r1, r0\n"
    "orrs r1, r2\n"
    "lsrs r1, r1, #0x1f\n"
    "strb r1, [r5]\n"
    "ldr r0, [sp, #0x134]\n"
    "cmp r0, #8\n"
    "ble .L080303A4\n"
    "ldr r1, [sp, #0x130]\n"
    "cmp r1, #8\n"
    "bgt .L080304A0\n"
    "b .L08030398\n"
    ".L080304A0:\n"
    "b .L08030568\n"
    ".align 2, 0\n"
    ".L080304A4: .4byte 0x000003FF\n"
    ".L080304A8: .4byte 0xFFFFFC00\n"
    ".L080304AC:\n"
    "mov r6, sl\n"
    "movs r7, #0xa\n"
    "ldrsh r4, [r6, r7]\n"
    "movs r0, #0xe\n"
    "ldrsh r7, [r6, r0]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #1\n"
    "beq .L080304D4\n"
    "cmp r0, #1\n"
    "bgt .L080304CA\n"
    "cmp r0, #0\n"
    "beq .L080304D8\n"
    "b .L080304E2\n"
    ".L080304CA:\n"
    "cmp r0, #2\n"
    "beq .L080304DC\n"
    "cmp r0, #3\n"
    "beq .L080304E0\n"
    "b .L080304E2\n"
    ".L080304D4:\n"
    "subs r7, #0x10\n"
    "b .L080304E2\n"
    ".L080304D8:\n"
    "adds r7, #0x10\n"
    "b .L080304E2\n"
    ".L080304DC:\n"
    "subs r4, #0x10\n"
    "b .L080304E2\n"
    ".L080304E0:\n"
    "adds r4, #0x10\n"
    ".L080304E2:\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xc4\n"
    "str r1, [sp, #0x110]\n"
    "mov r3, sl\n"
    "ldrh r2, [r3, #4]\n"
    "mov r6, sp\n"
    "ldr r5, .L08030580 @ =0x000003FF\n"
    "mov sb, r5\n"
    "mov r1, sb\n"
    "ands r2, r1\n"
    "ldrh r3, [r6]\n"
    "ldr r5, .L08030584 @ =0xFFFFFC00\n"
    "adds r1, r5, #0\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strh r1, [r6]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r3, #0x3f\n"
    "mov ip, r3\n"
    "ands r2, r3\n"
    "lsls r2, r2, #2\n"
    "str r2, [sp, #0x184]\n"
    "ldrb r1, [r6, #1]\n"
    "mov r8, r1\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r2, r8\n"
    "ands r1, r2\n"
    "ldr r2, [sp, #0x184]\n"
    "orrs r1, r2\n"
    "strb r1, [r6, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r1, sb\n"
    "ands r4, r1\n"
    "ldrh r2, [r6, #2]\n"
    "adds r1, r5, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r6, #2]\n"
    "lsls r2, r7, #0x10\n"
    "lsrs r1, r2, #0x10\n"
    "mov r4, ip\n"
    "ands r1, r4\n"
    "lsls r1, r1, #2\n"
    "ldrb r4, [r6, #3]\n"
    "ands r3, r4\n"
    "orrs r3, r1\n"
    "strb r3, [r6, #3]\n"
    "lsrs r2, r2, #0x16\n"
    "mov r7, sb\n"
    "ands r2, r7\n"
    "ldrh r1, [r6, #4]\n"
    "ands r5, r1\n"
    "orrs r5, r2\n"
    "strh r5, [r6, #4]\n"
    "ldr r1, [sp, #0x140]\n"
    "ldrb r2, [r1]\n"
    "ldr r4, [sp, #0x110]\n"
    "ldr r3, [r4]\n"
    "mov r1, sp\n"
    ".L08030560:\n"
    "bl _call_via_r3\n"
    "ldr r5, [sp, #0x160]\n"
    "strb r0, [r5]\n"
    ".L08030568:\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x34]\n"
    "ldr r7, .L08030588 @ =0x000034C4\n"
    "adds r0, r0, r7\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L08030578\n"
    "b .L0802FFD4\n"
    ".L08030578:\n"
    "ldr r0, [r6, #0x38]\n"
    "movs r1, #3\n"
    "b .L0802FFBC\n"
    ".align 2, 0\n"
    ".L08030580: .4byte 0x000003FF\n"
    ".L08030584: .4byte 0xFFFFFC00\n"
    ".L08030588: .4byte 0x000034C4\n"
    ".L0803058C:\n"
    "mov r2, sl\n"
    "adds r2, #0x88\n"
    "ldr r0, [r2, #4]\n"
    "ldr r1, [r2, #0xc]\n"
    "adds r0, r0, r1\n"
    "str r0, [r2, #4]\n"
    "ldr r0, [r2, #8]\n"
    "ldr r1, [r2, #0x10]\n"
    "adds r0, r0, r1\n"
    "str r0, [r2, #8]\n"
    "ldr r0, [r2, #0x18]\n"
    "ldr r3, .L080305B4 @ =0xFFFFC7D7\n"
    "adds r0, r0, r3\n"
    "str r0, [r2, #0x18]\n"
    "ldr r1, [r2, #0x14]\n"
    "adds r1, r1, r0\n"
    "cmp r1, #0\n"
    "ble .L080305B8\n"
    "str r1, [r2, #0x14]\n"
    "b .L080305BE\n"
    ".align 2, 0\n"
    ".L080305B4: .4byte 0xFFFFC7D7\n"
    ".L080305B8:\n"
    "movs r0, #0\n"
    "str r0, [r2, #0x14]\n"
    "str r0, [r2, #0x18]\n"
    ".L080305BE:\n"
    "mov r4, sl\n"
    "ldrh r4, [r4, #4]\n"
    "str r4, [sp, #0x114]\n"
    "mov r5, sl\n"
    "movs r6, #0xa\n"
    "ldrsh r5, [r5, r6]\n"
    "mov r8, r5\n"
    "mov r7, sl\n"
    "movs r0, #0xe\n"
    "ldrsh r6, [r7, r0]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "adds r1, r0, #0\n"
    "cmp r0, #1\n"
    "beq .L080305F6\n"
    "cmp r0, #1\n"
    "bgt .L080305E8\n"
    "cmp r0, #0\n"
    "beq .L080305F2\n"
    "b .L08030606\n"
    ".L080305E8:\n"
    "cmp r1, #2\n"
    "beq .L080305FA\n"
    "cmp r1, #3\n"
    "beq .L08030602\n"
    "b .L08030606\n"
    ".L080305F2:\n"
    "adds r6, #0x30\n"
    "b .L08030606\n"
    ".L080305F6:\n"
    "subs r6, #0x30\n"
    "b .L08030606\n"
    ".L080305FA:\n"
    "movs r1, #0x30\n"
    "rsbs r1, r1, #0\n"
    "add r8, r1\n"
    "b .L08030606\n"
    ".L08030602:\n"
    "movs r2, #0x30\n"
    "add r8, r2\n"
    ".L08030606:\n"
    "mov r3, sl\n"
    "ldr r3, [r3]\n"
    "mov sb, r3\n"
    "ldr r1, [r3]\n"
    "mov r0, sp\n"
    "ldr r3, [r1, #0x34]\n"
    "mov r1, sb\n"
    "ldr r2, [sp, #0x114]\n"
    "bl _call_via_r3\n"
    "mov r1, sp\n"
    "mov r5, r8\n"
    "asrs r4, r5, #3\n"
    "asrs r3, r6, #3\n"
    "ldr r2, [sp]\n"
    "ldrh r0, [r1, #8]\n"
    "cmp r2, #0\n"
    "beq .L0803064C\n"
    "cmp r4, r0\n"
    "bhi .L0803064C\n"
    "ldrh r1, [r1, #0xa]\n"
    "cmp r3, r1\n"
    "bhi .L0803064C\n"
    "ldr r1, [sp, #4]\n"
    "muls r0, r3, r0\n"
    "adds r0, r0, r4\n"
    "cmp r1, #0\n"
    "beq .L08030642\n"
    "adds r0, r1, r0\n"
    "ldrb r0, [r0]\n"
    ".L08030642:\n"
    "lsls r0, r0, #2\n"
    "adds r0, r2, r0\n"
    "b .L0803064E\n"
    ".L08030648:\n"
    "ldr r0, [r4]\n"
    "b .L080306B0\n"
    ".L0803064C:\n"
    "movs r0, #0\n"
    ".L0803064E:\n"
    "cmp r0, #0\n"
    "bne .L08030654\n"
    "b .L080307D8\n"
    ".L08030654:\n"
    "ldr r0, [r0]\n"
    "lsls r0, r0, #0x1e\n"
    "cmp r0, #0\n"
    "blt .L0803065E\n"
    "b .L080307D8\n"
    ".L0803065E:\n"
    "mov r7, sb\n"
    "ldr r0, [r7]\n"
    "movs r1, #0xa6\n"
    "lsls r1, r1, #1\n"
    "adds r0, r0, r1\n"
    "ldr r1, [r0]\n"
    "mov r0, sb\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "mov r2, sl\n"
    "adds r2, #0x54\n"
    "str r2, [sp, #0x158]\n"
    "add r7, sp, #0x10\n"
    "mov r3, r8\n"
    "lsls r3, r3, #0x10\n"
    "str r3, [sp, #0x16c]\n"
    "lsls r6, r6, #0x10\n"
    "str r6, [sp, #0x170]\n"
    "mov r6, sp\n"
    "adds r6, #0x94\n"
    "str r6, [sp, #0x164]\n"
    "add r0, sp, #0x18\n"
    "mov r8, r0\n"
    "mov r1, sl\n"
    "adds r1, #0x60\n"
    "str r1, [sp, #0x15c]\n"
    "cmp r4, r5\n"
    "beq .L080306AC\n"
    ".L0803069A:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08030648\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0803069A\n"
    ".L080306AC:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L080306B0:\n"
    "movs r1, #0x6d\n"
    "bl func_08008B74\n"
    "movs r6, #0\n"
    "ldr r2, [sp, #0x158]\n"
    "strh r6, [r2]\n"
    "ldr r3, .L080307B0 @ =0x000003FF\n"
    "adds r4, r3, #0\n"
    "ldr r5, [sp, #0x114]\n"
    "ands r5, r4\n"
    "ldrh r1, [r7]\n"
    "ldr r3, .L080307B4 @ =0xFFFFFC00\n"
    "adds r0, r3, #0\n"
    "ands r0, r1\n"
    "orrs r0, r5\n"
    "strh r0, [r7]\n"
    "ldr r0, [sp, #0x16c]\n"
    "lsrs r1, r0, #0x10\n"
    "movs r5, #0x3f\n"
    "ands r1, r5\n"
    "lsls r1, r1, #2\n"
    "ldrb r2, [r7, #1]\n"
    "movs r0, #3\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strb r0, [r7, #1]\n"
    "ldr r2, [sp, #0x16c]\n"
    "lsrs r1, r2, #0x16\n"
    "ands r1, r4\n"
    "ldrh r2, [r7, #2]\n"
    "adds r0, r3, #0\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strh r0, [r7, #2]\n"
    "ldr r0, [sp, #0x170]\n"
    "lsrs r1, r0, #0x10\n"
    "ands r1, r5\n"
    "lsls r1, r1, #2\n"
    "ldrb r2, [r7, #3]\n"
    "movs r0, #3\n"
    "ands r0, r2\n"
    "orrs r0, r1\n"
    "strb r0, [r7, #3]\n"
    "ldr r1, [sp, #0x170]\n"
    "lsrs r0, r1, #0x16\n"
    "ands r0, r4\n"
    "ldrh r1, [r7, #4]\n"
    "ands r3, r1\n"
    "orrs r3, r0\n"
    "strh r3, [r7, #4]\n"
    "mov r2, sb\n"
    "ldr r0, [r2]\n"
    "movs r3, #0xa2\n"
    "lsls r3, r3, #1\n"
    "adds r0, r0, r3\n"
    "ldr r1, [r0]\n"
    "mov r0, sb\n"
    "bl _call_via_r1\n"
    "adds r2, r0, #0\n"
    "adds r2, #0xa\n"
    "ldr r0, [sp, #0x164]\n"
    "adds r1, r7, #0\n"
    "bl func_080A38C8\n"
    "add r0, sp, #0x94\n"
    "ldr r1, [r0, #4]\n"
    "ldr r0, [r0]\n"
    "mov r4, sl\n"
    "str r0, [r4, #0x58]\n"
    "str r1, [r4, #0x5c]\n"
    "ldr r0, .L080307B8 @ =gUnk_080F0E80\n"
    "str r0, [sp, #0x18]\n"
    "mov r5, r8\n"
    "strh r6, [r5, #4]\n"
    "add r0, sp, #0x20\n"
    "bl __12RucksackItem\n"
    "strb r6, [r5, #0xc]\n"
    "strb r6, [r5, #0xd]\n"
    "movs r0, #0x3b\n"
    "str r0, [r5, #0x10]\n"
    "strb r6, [r5, #0x14]\n"
    "ldr r1, [sp, #0x15c]\n"
    "mov r0, r8\n"
    "ldm r0!, {r2, r3, r7}\n"
    "stm r1!, {r2, r3, r7}\n"
    "ldm r0!, {r4, r5, r6}\n"
    "stm r1!, {r4, r5, r6}\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x5c]\n"
    "cmp r0, #0\n"
    "bne .L080307C4\n"
    "ldr r0, [r7, #0x34]\n"
    "ldr r1, .L080307BC @ =0x0000218B\n"
    "adds r0, r0, r1\n"
    "ldrb r0, [r0]\n"
    "movs r4, #3\n"
    "ands r4, r0\n"
    "cmp r4, #0\n"
    "bne .L080307C4\n"
    "bl rand\n"
    "asrs r0, r0, #4\n"
    "movs r1, #0xff\n"
    "ands r0, r1\n"
    "cmp r0, #1\n"
    "bgt .L080307C4\n"
    "mov r3, sb\n"
    "ldr r2, [r3]\n"
    "movs r5, #0xa0\n"
    "lsls r5, r5, #1\n"
    "adds r2, r2, r5\n"
    "add r1, sp, #0x9c\n"
    "ldr r0, .L080307C0 @ =0x00000331\n"
    "str r0, [r1]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "mov r0, sb\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "movs r7, #0\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r7, [r6]\n"
    "bl .L08031D78\n"
    ".align 2, 0\n"
    ".L080307B0: .4byte 0x000003FF\n"
    ".L080307B4: .4byte 0xFFFFFC00\n"
    ".L080307B8: .4byte gUnk_080F0E80\n"
    ".L080307BC: .4byte 0x0000218B\n"
    ".L080307C0: .4byte 0x00000331\n"
    ".L080307C4:\n"
    "movs r0, #0x1e\n"
    "ldr r1, [sp, #0x13c]\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "movs r1, #0xa0\n"
    "movs r2, #0\n"
    "bl func_0802A254\n"
    "bl .L08031F0E\n"
    ".L080307D8:\n"
    "add r4, sp, #0x10\n"
    "ldr r0, .L08030808 @ =gUnk_080F0E80\n"
    "str r0, [sp, #0x10]\n"
    "movs r5, #0\n"
    "movs r0, #0\n"
    "strh r0, [r4, #4]\n"
    "add r0, sp, #0x18\n"
    "bl __12RucksackItem\n"
    "strb r5, [r4, #0xc]\n"
    "strb r5, [r4, #0xd]\n"
    "movs r0, #0x3b\n"
    "str r0, [r4, #0x10]\n"
    "strb r5, [r4, #0x14]\n"
    "mov r0, sl\n"
    "adds r0, #0x60\n"
    "ldm r4!, {r2, r3, r5}\n"
    "stm r0!, {r2, r3, r5}\n"
    "ldm r4!, {r1, r6, r7}\n"
    "stm r0!, {r1, r6, r7}\n"
    "movs r0, #0x20\n"
    "ldr r2, [sp, #0x13c]\n"
    "strb r0, [r2]\n"
    "b .L08030F4C\n"
    ".align 2, 0\n"
    ".L08030808: .4byte gUnk_080F0E80\n"
    ".L0803080C:\n"
    "mov r3, sl\n"
    "ldr r4, [r3, #0x38]\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x5c\n"
    "bl GetTool__C9ToolStack\n"
    "adds r1, r0, #0\n"
    "adds r0, r4, #0\n"
    "bl func_0800E530\n"
    "adds r1, r0, #0\n"
    "add r0, sp, #0xa4\n"
    "strb r1, [r0]\n"
    "bl GetId__C4Tool\n"
    "cmp r0, #0x44\n"
    "bne .L08030908\n"
    "movs r0, #0\n"
    "mov r4, sp\n"
    "adds r4, #0xa5\n"
    "str r4, [sp, #0x168]\n"
    "mov r7, sp\n"
    ".L08030838:\n"
    "movs r5, #0\n"
    "mov sb, r5\n"
    "lsls r6, r0, #4\n"
    "str r6, [sp, #0x178]\n"
    "adds r0, #1\n"
    "str r0, [sp, #0x174]\n"
    ".L08030844:\n"
    "mov r0, sl\n"
    "ldr r4, [r0, #0x38]\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x5c\n"
    "bl GetTool__C9ToolStack\n"
    "adds r1, r0, #0\n"
    "adds r0, r4, #0\n"
    "bl func_0800E530\n"
    "ldr r1, [sp, #0x168]\n"
    "strb r0, [r1]\n"
    "mov r0, sp\n"
    "adds r0, #0xa5\n"
    "bl GetId__C4Tool\n"
    "bl func_08024374\n"
    "adds r2, r0, #0\n"
    "mov r3, sl\n"
    "ldr r0, [r3]\n"
    "ldr r4, [r0]\n"
    "mov r8, r4\n"
    "movs r5, #0xdc\n"
    "add r8, r5\n"
    "ldrh r5, [r3, #4]\n"
    "movs r6, #0xa\n"
    "ldrsh r1, [r3, r6]\n"
    "movs r4, #0xe\n"
    "ldrsh r6, [r3, r4]\n"
    "mov r3, sb\n"
    "lsls r4, r3, #4\n"
    "adds r4, r4, r1\n"
    "subs r4, #0x10\n"
    "ldr r1, [sp, #0x178]\n"
    "adds r6, r1, r6\n"
    "subs r6, #0x10\n"
    "ldr r3, .L08030900 @ =0x000003FF\n"
    "ands r5, r3\n"
    "ldrh r3, [r7]\n"
    "ldr r1, .L08030904 @ =0xFFFFFC00\n"
    "ands r1, r3\n"
    "orrs r1, r5\n"
    "strh r1, [r7]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r3, r4, #0x10\n"
    "movs r5, #0x3f\n"
    "ands r3, r5\n"
    "lsls r3, r3, #2\n"
    "ldrb r5, [r7, #1]\n"
    "movs r1, #3\n"
    "ands r1, r5\n"
    "orrs r1, r3\n"
    "strb r1, [r7, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "ldr r1, .L08030900 @ =0x000003FF\n"
    "ands r4, r1\n"
    "ldrh r3, [r7, #2]\n"
    "ldr r1, .L08030904 @ =0xFFFFFC00\n"
    "ands r1, r3\n"
    "orrs r1, r4\n"
    "strh r1, [r7, #2]\n"
    "lsls r6, r6, #0x10\n"
    "lsrs r3, r6, #0x10\n"
    "movs r4, #0x3f\n"
    "ands r3, r4\n"
    "lsls r3, r3, #2\n"
    "ldrb r4, [r7, #3]\n"
    "movs r1, #3\n"
    "ands r1, r4\n"
    "orrs r1, r3\n"
    "strb r1, [r7, #3]\n"
    "lsrs r6, r6, #0x16\n"
    "ldr r5, .L08030900 @ =0x000003FF\n"
    "ands r6, r5\n"
    "ldrh r3, [r7, #4]\n"
    "ldr r1, .L08030904 @ =0xFFFFFC00\n"
    "ands r1, r3\n"
    "orrs r1, r6\n"
    "strh r1, [r7, #4]\n"
    "mov r6, r8\n"
    "ldr r3, [r6]\n"
    "mov r1, sp\n"
    "bl _call_via_r3\n"
    "movs r0, #1\n"
    "add sb, r0\n"
    "mov r1, sb\n"
    "cmp r1, #2\n"
    "ble .L08030844\n"
    "ldr r0, [sp, #0x174]\n"
    "cmp r0, #2\n"
    "ble .L08030838\n"
    "b .L080309D6\n"
    ".align 2, 0\n"
    ".L08030900: .4byte 0x000003FF\n"
    ".L08030904: .4byte 0xFFFFFC00\n"
    ".L08030908:\n"
    "mov r2, sl\n"
    "ldr r4, [r2, #0x38]\n"
    "adds r0, r4, #0\n"
    "adds r0, #0x5c\n"
    "bl GetTool__C9ToolStack\n"
    "adds r1, r0, #0\n"
    "adds r0, r4, #0\n"
    "bl func_0800E530\n"
    "adds r1, r0, #0\n"
    "mov r0, sp\n"
    "adds r0, #0xa6\n"
    "strb r1, [r0]\n"
    "bl GetId__C4Tool\n"
    "bl func_08024374\n"
    "str r0, [sp, #0x118]\n"
    "movs r0, #0\n"
    "mov r7, sp\n"
    "ldr r3, .L080309E8 @ =0x000003FF\n"
    "mov sb, r3\n"
    ".L08030936:\n"
    "movs r4, #0\n"
    "mov r8, r4\n"
    "lsls r5, r0, #4\n"
    "str r5, [sp, #0x180]\n"
    "adds r0, #1\n"
    "str r0, [sp, #0x17c]\n"
    ".L08030942:\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r6, [r0]\n"
    "adds r6, #0xdc\n"
    "mov r1, sl\n"
    "ldrh r4, [r1, #4]\n"
    "movs r2, #0xa\n"
    "ldrsh r1, [r1, r2]\n"
    "mov r3, sl\n"
    "movs r2, #0xe\n"
    "ldrsh r5, [r3, r2]\n"
    "mov r2, r8\n"
    "lsls r3, r2, #4\n"
    "adds r3, r3, r1\n"
    "subs r3, #0x10\n"
    "ldr r1, [sp, #0x180]\n"
    "adds r5, r1, r5\n"
    "subs r5, #0x10\n"
    "mov r2, sb\n"
    "ands r4, r2\n"
    "ldrh r2, [r7]\n"
    "ldr r1, .L080309EC @ =0xFFFFFC00\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "strh r1, [r7]\n"
    "lsls r3, r3, #0x10\n"
    "lsrs r2, r3, #0x10\n"
    "movs r4, #0x3f\n"
    "ands r2, r4\n"
    "lsls r2, r2, #2\n"
    "ldrb r4, [r7, #1]\n"
    "movs r1, #3\n"
    "ands r1, r4\n"
    "orrs r1, r2\n"
    "strb r1, [r7, #1]\n"
    "lsrs r3, r3, #0x16\n"
    "mov r1, sb\n"
    "ands r3, r1\n"
    "ldrh r2, [r7, #2]\n"
    "ldr r1, .L080309EC @ =0xFFFFFC00\n"
    "ands r1, r2\n"
    "orrs r1, r3\n"
    "strh r1, [r7, #2]\n"
    "lsls r5, r5, #0x10\n"
    "lsrs r2, r5, #0x10\n"
    "movs r3, #0x3f\n"
    "ands r2, r3\n"
    "lsls r2, r2, #2\n"
    "ldrb r3, [r7, #3]\n"
    "movs r1, #3\n"
    "ands r1, r3\n"
    "orrs r1, r2\n"
    "strb r1, [r7, #3]\n"
    "lsrs r5, r5, #0x16\n"
    "mov r4, sb\n"
    "ands r5, r4\n"
    "ldrh r2, [r7, #4]\n"
    "ldr r1, .L080309EC @ =0xFFFFFC00\n"
    "ands r1, r2\n"
    "orrs r1, r5\n"
    "strh r1, [r7, #4]\n"
    "ldr r3, [r6]\n"
    "mov r1, sp\n"
    "ldr r2, [sp, #0x118]\n"
    "bl _call_via_r3\n"
    "movs r5, #1\n"
    "add r8, r5\n"
    "mov r6, r8\n"
    "cmp r6, #2\n"
    "ble .L08030942\n"
    "ldr r0, [sp, #0x17c]\n"
    "cmp r0, #2\n"
    "ble .L08030936\n"
    ".L080309D6:\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x5c\n"
    "movs r1, #1\n"
    "bl SubtractAmount__9ToolStackUi\n"
    "bl .L08031C7C\n"
    ".align 2, 0\n"
    ".L080309E8: .4byte 0x000003FF\n"
    ".L080309EC: .4byte 0xFFFFFC00\n"
    ".L080309F0:\n"
    "movs r2, #3\n"
    "mov r8, r2\n"
    "mov r1, sl\n"
    "adds r1, #0xb2\n"
    "ldrb r3, [r1]\n"
    "movs r2, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "adds r4, r1, #0\n"
    "cmp r0, #0x1a\n"
    "bhi .L08030A08\n"
    "movs r2, #1\n"
    ".L08030A08:\n"
    "cmp r2, #0\n"
    "beq .L08030A1E\n"
    "mov r5, sl\n"
    "ldr r0, [r5]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r5, r0, #0\n"
    "b .L08030A20\n"
    ".L08030A1E:\n"
    "movs r5, #0\n"
    ".L08030A20:\n"
    "cmp r5, #0\n"
    "beq .L08030A74\n"
    "ldr r0, [r5, #0x14]\n"
    "ldr r1, [r0, #0x48]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08030A74\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x34]\n"
    "movs r7, #0xbe\n"
    "lsls r7, r7, #3\n"
    "adds r0, r0, r7\n"
    "bl GetFreePregnancyStall__C4Barn\n"
    "adds r6, r0, #0\n"
    "cmp r6, #0\n"
    "blt .L08030A74\n"
    "ldrb r0, [r4]\n"
    "adds r4, r0, #0\n"
    "subs r4, #0x36\n"
    "cmp r4, #0xf\n"
    "bhi .L08030A74\n"
    "ldr r0, [r5, #0x14]\n"
    "ldr r1, [r0, #0x68]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x34]\n"
    "adds r0, r0, r7\n"
    "adds r1, r6, #0\n"
    "adds r2, r4, #0\n"
    "bl MoveToPregnancyStall__4BarnUiUi\n"
    "mov r0, sl\n"
    "adds r0, #0xb1\n"
    "strb r4, [r0]\n"
    "movs r2, #1\n"
    "mov r8, r2\n"
    ".L08030A74:\n"
    "mov r3, sl\n"
    "ldr r0, [r3]\n"
    "ldr r2, [r0]\n"
    "movs r4, #0xa0\n"
    "lsls r4, r4, #1\n"
    "adds r2, r2, r4\n"
    "add r1, sp, #0xa8\n"
    "movs r4, #0\n"
    "mov r5, r8\n"
    "str r5, [r1]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x38]\n"
    "adds r0, #0x5c\n"
    "movs r1, #1\n"
    "bl SubtractAmount__9ToolStackUi\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r4, [r7]\n"
    "bl .L08031F0E\n"
    ".L08030AA6:\n"
    "movs r0, #3\n"
    "mov r8, r0\n"
    "mov r1, sl\n"
    "adds r1, #0xb2\n"
    "ldrb r3, [r1]\n"
    "movs r2, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "adds r4, r1, #0\n"
    "cmp r0, #0x1a\n"
    "bhi .L08030ABE\n"
    "movs r2, #1\n"
    ".L08030ABE:\n"
    "cmp r2, #0\n"
    "beq .L08030AD4\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r5, r0, #0\n"
    "b .L08030AD6\n"
    ".L08030AD4:\n"
    "movs r5, #0\n"
    ".L08030AD6:\n"
    "cmp r5, #0\n"
    "beq .L08030B2A\n"
    "ldr r0, [r5, #0x14]\n"
    "ldr r1, [r0, #0x4c]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08030B2A\n"
    "mov r2, sl\n"
    "ldr r0, [r2, #0x34]\n"
    "movs r7, #0xbe\n"
    "lsls r7, r7, #3\n"
    "adds r0, r0, r7\n"
    "bl GetFreePregnancyStall__C4Barn\n"
    "adds r6, r0, #0\n"
    "cmp r6, #0\n"
    "blt .L08030B2A\n"
    "ldrb r0, [r4]\n"
    "adds r4, r0, #0\n"
    "subs r4, #0x36\n"
    "cmp r4, #0xf\n"
    "bhi .L08030B2A\n"
    "ldr r0, [r5, #0x14]\n"
    "ldr r1, [r0, #0x6c]\n"
    "adds r0, r5, #0\n"
    "bl _call_via_r1\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x34]\n"
    "adds r0, r0, r7\n"
    "adds r1, r6, #0\n"
    "adds r2, r4, #0\n"
    "bl MoveToPregnancyStall__4BarnUiUi\n"
    "mov r0, sl\n"
    "adds r0, #0xb1\n"
    "strb r4, [r0]\n"
    "movs r4, #1\n"
    "mov r8, r4\n"
    ".L08030B2A:\n"
    "mov r5, sl\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0]\n"
    "movs r6, #0xa0\n"
    "lsls r6, r6, #1\n"
    "adds r2, r2, r6\n"
    "add r1, sp, #0xb0\n"
    "movs r4, #0\n"
    "mov r7, r8\n"
    "str r7, [r1]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "ldr r0, [r5, #0x38]\n"
    "adds r0, #0x5c\n"
    "movs r1, #1\n"
    "bl SubtractAmount__9ToolStackUi\n"
    "ldr r0, [sp, #0x13c]\n"
    "strb r4, [r0]\n"
    "bl .L08031F0E\n"
    ".L08030B5A:\n"
    "movs r5, #3\n"
    "mov r0, sl\n"
    "adds r0, #0xb2\n"
    "ldrb r3, [r0]\n"
    "movs r1, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "cmp r0, #0x1a\n"
    "bhi .L08030B6E\n"
    "movs r1, #1\n"
    ".L08030B6E:\n"
    "cmp r1, #0\n"
    "beq .L08030B84\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "b .L08030B86\n"
    ".L08030B84:\n"
    "movs r4, #0\n"
    ".L08030B86:\n"
    "cmp r4, #0\n"
    "beq .L08030BA6\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x5c]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08030BA6\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x7c]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "movs r5, #2\n"
    ".L08030BA6:\n"
    "mov r2, sl\n"
    "ldr r0, [r2]\n"
    "ldr r2, [r0]\n"
    "movs r3, #0xa0\n"
    "lsls r3, r3, #1\n"
    "adds r2, r2, r3\n"
    "add r1, sp, #0xb8\n"
    "movs r4, #0\n"
    "str r5, [r1]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x38]\n"
    "adds r0, #0x5c\n"
    "movs r1, #1\n"
    "bl SubtractAmount__9ToolStackUi\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r4, [r6]\n"
    "bl .L08031F0E\n"
    ".L08030BD6:\n"
    "mov r0, sl\n"
    "adds r0, #0xb2\n"
    "ldrb r3, [r0]\n"
    "movs r1, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "cmp r0, #0x1a\n"
    "bhi .L08030BE8\n"
    "movs r1, #1\n"
    ".L08030BE8:\n"
    "cmp r1, #0\n"
    "beq .L08030BFE\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "b .L08030C00\n"
    ".L08030BFE:\n"
    "movs r4, #0\n"
    ".L08030C00:\n"
    "cmp r4, #0\n"
    "bne .L08030C08\n"
    "bl .L08031C7C\n"
    ".L08030C08:\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x50]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L08030C1C\n"
    "bl .L08031C7C\n"
    ".L08030C1C:\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x70]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "bl .L08031C7C\n"
    ".L08030C2A:\n"
    "mov r0, sl\n"
    "adds r0, #0xb2\n"
    "ldrb r3, [r0]\n"
    "movs r1, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "cmp r0, #0x1a\n"
    "bhi .L08030C3C\n"
    "movs r1, #1\n"
    ".L08030C3C:\n"
    "cmp r1, #0\n"
    "beq .L08030C52\n"
    "mov r2, sl\n"
    "ldr r0, [r2]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "b .L08030C54\n"
    ".L08030C52:\n"
    "movs r4, #0\n"
    ".L08030C54:\n"
    "cmp r4, #0\n"
    "beq .L08030CEA\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x54]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08030CEA\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x74]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "movs r1, #0x1c\n"
    "cmp r0, #5\n"
    "bhi .L08030CB6\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L08030C84 @ =.L08030C88\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L08030C84: .4byte .L08030C88\n"
    ".L08030C88: @ jump table\n"
    ".4byte .L08030CA0 @ case 0\n"
    ".4byte .L08030CA4 @ case 1\n"
    ".4byte .L08030CA8 @ case 2\n"
    ".4byte .L08030CAC @ case 3\n"
    ".4byte .L08030CB0 @ case 4\n"
    ".4byte .L08030CB4 @ case 5\n"
    ".L08030CA0:\n"
    "movs r1, #0x1c\n"
    "b .L08030CB6\n"
    ".L08030CA4:\n"
    "movs r1, #0x1d\n"
    "b .L08030CB6\n"
    ".L08030CA8:\n"
    "movs r1, #0x1e\n"
    "b .L08030CB6\n"
    ".L08030CAC:\n"
    "movs r1, #0x1f\n"
    "b .L08030CB6\n"
    ".L08030CB0:\n"
    "movs r1, #0x20\n"
    "b .L08030CB6\n"
    ".L08030CB4:\n"
    "movs r1, #0x21\n"
    ".L08030CB6:\n"
    "mov r3, sl\n"
    "ldr r5, [r3, #0x14]\n"
    "add r4, sp, #4\n"
    "adds r0, r4, #0\n"
    "bl __4FoodUi\n"
    "ldrb r1, [r4]\n"
    "mov r0, sp\n"
    "adds r0, #5\n"
    "ldrb r0, [r0]\n"
    "lsls r0, r0, #8\n"
    "orrs r0, r1\n"
    "mov r1, sp\n"
    "adds r1, #6\n"
    "ldrb r1, [r1]\n"
    "lsls r1, r1, #0x10\n"
    "orrs r1, r0\n"
    "mov r0, sp\n"
    "bl __12RucksackItemG4Food\n"
    "ldr r3, [r5, #0x5c]\n"
    "mov r0, sl\n"
    "mov r1, sp\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    ".L08030CEA:\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x34]\n"
    "ldr r5, .L08030D04 @ =0x00001C2C\n"
    "adds r0, r0, r5\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L08030D00\n"
    "bl .L08031F0E\n"
    ".L08030D00:\n"
    "bl .L08031D92\n"
    ".align 2, 0\n"
    ".L08030D04: .4byte 0x00001C2C\n"
    ".L08030D08:\n"
    "mov r0, sl\n"
    "adds r0, #0xb2\n"
    "ldrb r3, [r0]\n"
    "movs r1, #0\n"
    "adds r0, r3, #0\n"
    "subs r0, #0x2b\n"
    "cmp r0, #0x1a\n"
    "bhi .L08030D1A\n"
    "movs r1, #1\n"
    ".L08030D1A:\n"
    "cmp r1, #0\n"
    "beq .L08030D30\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r3, #0\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "b .L08030D32\n"
    ".L08030D30:\n"
    "movs r4, #0\n"
    ".L08030D32:\n"
    "cmp r4, #0\n"
    "beq .L08030DB2\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x58]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08030DB2\n"
    "ldr r0, [r4, #0x14]\n"
    "ldr r1, [r0, #0x78]\n"
    "adds r0, r4, #0\n"
    "bl _call_via_r1\n"
    "movs r1, #5\n"
    "cmp r0, #5\n"
    "bhi .L08030D92\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L08030D60 @ =.L08030D64\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L08030D60: .4byte .L08030D64\n"
    ".L08030D64: @ jump table\n"
    ".4byte .L08030D7C @ case 0\n"
    ".4byte .L08030D80 @ case 1\n"
    ".4byte .L08030D84 @ case 2\n"
    ".4byte .L08030D88 @ case 3\n"
    ".4byte .L08030D8C @ case 4\n"
    ".4byte .L08030D90 @ case 5\n"
    ".L08030D7C:\n"
    "movs r1, #5\n"
    "b .L08030D92\n"
    ".L08030D80:\n"
    "movs r1, #6\n"
    "b .L08030D92\n"
    ".L08030D84:\n"
    "movs r1, #7\n"
    "b .L08030D92\n"
    ".L08030D88:\n"
    "movs r1, #8\n"
    "b .L08030D92\n"
    ".L08030D8C:\n"
    "movs r1, #9\n"
    "b .L08030D92\n"
    ".L08030D90:\n"
    "movs r1, #0xa\n"
    ".L08030D92:\n"
    "mov r0, sl\n"
    "ldr r5, [r0, #0x14]\n"
    "add r4, sp, #0xc0\n"
    "adds r0, r4, #0\n"
    "bl __7ArticleUi\n"
    "ldrb r1, [r4]\n"
    "mov r0, sp\n"
    "bl __12RucksackItemG7Article\n"
    "ldr r3, [r5, #0x5c]\n"
    "mov r0, sl\n"
    "mov r1, sp\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    ".L08030DB2:\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x34]\n"
    "ldr r2, .L08030DD0 @ =0x00001C2C\n"
    "adds r0, r0, r2\n"
    "bl func_0800F170\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L08030DC8\n"
    "bl .L08031F0E\n"
    ".L08030DC8:\n"
    "movs r0, #0\n"
    "bl .L08031E84\n"
    ".align 2, 0\n"
    ".L08030DD0: .4byte 0x00001C2C\n"
    ".L08030DD4:\n"
    "mov r0, sp\n"
    "mov r1, sl\n"
    "bl GetLocation__C7AEntity\n"
    "mov r5, sp\n"
    "movs r4, #0x2b\n"
    ".L08030DE0:\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "adds r1, r4, #0\n"
    "bl _call_via_r2\n"
    "adds r1, r0, #0\n"
    "cmp r1, #0\n"
    "beq .L08030E00\n"
    "ldr r0, [r1, #0x14]\n"
    "ldr r2, [r0, #0x3c]\n"
    "adds r0, r1, #0\n"
    "adds r1, r5, #0\n"
    "bl _call_via_r2\n"
    ".L08030E00:\n"
    "adds r4, #1\n"
    "cmp r4, #0x45\n"
    "bls .L08030DE0\n"
    "bl sub_080316C2\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".globl sub_08030B9E\n"
    ".thumb_func\n"
    "sub_08030B9E:\n"
    "mov r0, sl\n"
    "adds r0, #0x3f\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #5\n"
    "beq .L08030E18\n"
    "bl .L08031F0E\n"
    ".L08030E18:\n"
    "mov r2, sl\n"
    "adds r2, #0x88\n"
    "ldr r0, [r2, #4]\n"
    "ldr r1, [r2, #0xc]\n"
    "adds r0, r0, r1\n"
    "str r0, [r2, #4]\n"
    "ldr r0, [r2, #8]\n"
    "ldr r1, [r2, #0x10]\n"
    "adds r0, r0, r1\n"
    "str r0, [r2, #8]\n"
    "ldr r0, [r2, #0x18]\n"
    "ldr r4, .L08030E44 @ =0xFFFFC7D7\n"
    "adds r0, r0, r4\n"
    "str r0, [r2, #0x18]\n"
    "ldr r1, [r2, #0x14]\n"
    "adds r1, r1, r0\n"
    "cmp r1, #0\n"
    "ble .L08030E48\n"
    "str r1, [r2, #0x14]\n"
    "bl .L08031F0E\n"
    ".align 2, 0\n"
    ".L08030E44: .4byte 0xFFFFC7D7\n"
    ".L08030E48:\n"
    "str r3, [r2, #0x14]\n"
    "str r3, [r2, #0x18]\n"
    "bl .L08031F0E\n"
    ".L08030E50:\n"
    "mov r0, sl\n"
    "adds r0, #0xc3\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L08030F46\n"
    "cmp r4, #0\n"
    "beq .L08030E70\n"
    "ldrh r0, [r4, #4]\n"
    "movs r1, #2\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "beq .L08030E70\n"
    "movs r0, #0x20\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r0, [r6]\n"
    "b .L08030F4C\n"
    ".L08030E70:\n"
    "mov r2, sl\n"
    "adds r2, #0x58\n"
    "ldrh r0, [r2]\n"
    "cmp r0, #0\n"
    "bne .L08030E7E\n"
    "bl .L08031F0E\n"
    ".L08030E7E:\n"
    "mov r1, sl\n"
    "adds r1, #0x54\n"
    "ldrh r0, [r1]\n"
    "adds r0, #1\n"
    "strh r0, [r1]\n"
    "lsls r0, r0, #0x10\n"
    "lsrs r0, r0, #0x10\n"
    "ldrh r2, [r2]\n"
    "cmp r0, r2\n"
    "beq .L08030E96\n"
    "bl .L08031F0E\n"
    ".L08030E96:\n"
    "movs r0, #0\n"
    "strh r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x40\n"
    "ldrb r0, [r0]\n"
    "movs r4, #0x1e\n"
    "cmp r0, #6\n"
    "bne .L08030EA8\n"
    "movs r4, #0x3c\n"
    ".L08030EA8:\n"
    "bl rand\n"
    "asrs r0, r0, #2\n"
    "movs r1, #0x64\n"
    "bl __modsi3\n"
    "cmp r0, r4\n"
    "ble .L08030EBC\n"
    "bl .L08031F0E\n"
    ".L08030EBC:\n"
    "movs r0, #0x1f\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r0, [r7]\n"
    "mov r0, sl\n"
    "movs r1, #0xa1\n"
    "movs r2, #0\n"
    "bl func_0802A254\n"
    "mov r0, sl\n"
    "movs r1, #2\n"
    "movs r2, #0\n"
    "bl func_08032118\n"
    "mov r1, sl\n"
    "adds r1, #0x78\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    "bl .L08031F0E\n"
    ".L08030EE2:\n"
    "mov r2, sl\n"
    "adds r2, #0x54\n"
    "ldrh r0, [r2]\n"
    "adds r0, #1\n"
    "strh r0, [r2]\n"
    "mov r1, sl\n"
    "adds r1, #0x5a\n"
    "lsls r0, r0, #0x10\n"
    "lsrs r0, r0, #0x10\n"
    "ldrh r1, [r1]\n"
    "cmp r0, r1\n"
    "bne .L08030F0E\n"
    "movs r0, #0\n"
    "strh r0, [r2]\n"
    "movs r0, #0x1e\n"
    "ldr r1, [sp, #0x13c]\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "movs r1, #0xa0\n"
    "movs r2, #0\n"
    "bl func_0802A254\n"
    ".L08030F0E:\n"
    "cmp r4, #0\n"
    "bne .L08030F16\n"
    "bl .L08031F0E\n"
    ".L08030F16:\n"
    "ldrh r0, [r4, #4]\n"
    "movs r1, #2\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "bne .L08030F24\n"
    "bl .L08031F0E\n"
    ".L08030F24:\n"
    "mov r2, sl\n"
    "ldr r1, [r2, #0x5c]\n"
    "mov r0, sl\n"
    "adds r0, #0x40\n"
    "ldrb r2, [r0]\n"
    "mov r4, sl\n"
    "ldr r3, [r4, #0x34]\n"
    "mov r0, sp\n"
    "bl func_080A3984\n"
    "mov r1, sl\n"
    "adds r1, #0x60\n"
    "mov r0, sp\n"
    "ldm r0!, {r5, r6, r7}\n"
    "stm r1!, {r5, r6, r7}\n"
    "ldm r0!, {r2, r3, r4}\n"
    "stm r1!, {r2, r3, r4}\n"
    ".L08030F46:\n"
    "movs r0, #0x20\n"
    "ldr r5, [sp, #0x13c]\n"
    "strb r0, [r5]\n"
    ".L08030F4C:\n"
    "mov r0, sl\n"
    "movs r1, #0xa2\n"
    "movs r2, #1\n"
    "bl func_0802A254\n"
    "bl .L08031F0E\n"
    ".L08030F5A:\n"
    "movs r1, #0\n"
    "mov r6, sl\n"
    "ldrh r0, [r6, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08030F66\n"
    "movs r1, #1\n"
    ".L08030F66:\n"
    "cmp r1, #0\n"
    "bne .L08030F6E\n"
    "bl .L08031F0E\n"
    ".L08030F6E:\n"
    "mov r0, sl\n"
    "bl func_0802A56C\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x34]\n"
    "ldr r1, .L08030FBC @ =0x000034C4\n"
    "adds r0, r0, r1\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L08030FA0\n"
    "ldr r0, [r7, #0x38]\n"
    "movs r1, #5\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "mov r0, sl\n"
    "adds r0, #0x78\n"
    "ldrb r0, [r0]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L08030F9A\n"
    "movs r1, #0x64\n"
    ".L08030F9A:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    ".L08030FA0:\n"
    "mov r0, sl\n"
    "adds r0, #0x60\n"
    "ldrb r0, [r0, #0xc]\n"
    "cmp r0, #0\n"
    "bne .L08030FB8\n"
    "mov r0, sl\n"
    "adds r0, #0x68\n"
    "bl IsEmpty__C12RucksackItem\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L08030FC0\n"
    ".L08030FB8:\n"
    "movs r0, #1\n"
    "b .L08030FC2\n"
    ".align 2, 0\n"
    ".L08030FBC: .4byte 0x000034C4\n"
    ".L08030FC0:\n"
    "movs r0, #0\n"
    ".L08030FC2:\n"
    "cmp r0, #0\n"
    "bne .L08030FCA\n"
    "bl sub_08031B9E\n"
    ".L08030FCA:\n"
    "mov r0, sl\n"
    "adds r0, #0x6c\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L08030FE0\n"
    "mov r2, sl\n"
    "ldr r0, [r2, #0x14]\n"
    "adds r0, #0x80\n"
    "ldr r1, [r0]\n"
    "bl .L08031EA6\n"
    ".L08030FE0:\n"
    "mov r0, sl\n"
    "adds r0, #0x6d\n"
    "ldrb r4, [r0]\n"
    "cmp r4, #0\n"
    "bne .L08030FEC\n"
    "b .L08031120\n"
    ".L08030FEC:\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x70]\n"
    "subs r0, #0x35\n"
    "cmp r0, #5\n"
    "bhi .L0803101C\n"
    "lsls r0, r0, #2\n"
    "ldr r1, .L08031000 @ =.L08031004\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L08031000: .4byte .L08031004\n"
    ".L08031004: @ jump table\n"
    ".4byte .L0803101C @ case 0\n"
    ".4byte .L08031030 @ case 1\n"
    ".4byte .L0803103E @ case 2\n"
    ".4byte .L08031050 @ case 3\n"
    ".4byte .L08031060 @ case 4\n"
    ".4byte .L0803106E @ case 5\n"
    ".L0803101C:\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x38]\n"
    "adds r0, #0x54\n"
    "ldr r1, .L0803102C @ =0x00000103\n"
    "bl func_0800F4F0\n"
    "b .L0803107A\n"
    ".align 2, 0\n"
    ".L0803102C: .4byte 0x00000103\n"
    ".L08031030:\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x38]\n"
    "adds r0, #0x54\n"
    "movs r1, #7\n"
    "bl func_0800F4F0\n"
    "b .L0803107A\n"
    ".L0803103E:\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x38]\n"
    "adds r0, #0x54\n"
    "ldr r1, .L0803104C @ =0x00000141\n"
    "bl func_0800F4F0\n"
    "b .L0803107A\n"
    ".align 2, 0\n"
    ".L0803104C: .4byte 0x00000141\n"
    ".L08031050:\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x38]\n"
    "adds r0, #0x54\n"
    "movs r1, #0x85\n"
    "lsls r1, r1, #1\n"
    "bl func_0800F4F0\n"
    "b .L0803107A\n"
    ".L08031060:\n"
    "mov r1, sl\n"
    "ldr r0, [r1, #0x38]\n"
    "adds r0, #0x54\n"
    "movs r1, #0x69\n"
    "bl func_0800F4F0\n"
    "b .L0803107A\n"
    ".L0803106E:\n"
    "mov r2, sl\n"
    "ldr r0, [r2, #0x38]\n"
    "adds r0, #0x54\n"
    "movs r1, #0xff\n"
    "bl func_0800F4F0\n"
    ".L0803107A:\n"
    "mov r0, sl\n"
    "bl func_0802A31C\n"
    "movs r4, #0\n"
    "movs r0, #0x21\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r0, [r3]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r3, [r0]\n"
    "cmp r3, #1\n"
    "beq .L080310CE\n"
    "cmp r3, #1\n"
    "bgt .L0803109C\n"
    "cmp r3, #0\n"
    "beq .L080310E0\n"
    "b .L080310F2\n"
    ".L0803109C:\n"
    "cmp r3, #2\n"
    "beq .L080310A6\n"
    "cmp r3, #3\n"
    "beq .L080310BC\n"
    "b .L080310F2\n"
    ".L080310A6:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "ldr r1, .L080310B8 @ =0xFFF60000\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r1, [r0, #4]\n"
    "str r4, [r0, #8]\n"
    "b .L080310F0\n"
    ".align 2, 0\n"
    ".L080310B8: .4byte 0xFFF60000\n"
    ".L080310BC:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #0xc\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r1, [r0, #4]\n"
    "str r4, [r0, #8]\n"
    "b .L080310F0\n"
    ".L080310CE:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "ldr r1, .L080310DC @ =0xFFF60000\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r4, [r0, #4]\n"
    "b .L080310EE\n"
    ".align 2, 0\n"
    ".L080310DC: .4byte 0xFFF60000\n"
    ".L080310E0:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #0xc\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r3, [r0, #4]\n"
    ".L080310EE:\n"
    "str r1, [r0, #8]\n"
    ".L080310F0:\n"
    "str r2, [r0, #0x14]\n"
    ".L080310F2:\n"
    "mov r4, sl\n"
    "ldr r0, [r4]\n"
    "ldr r1, [r0]\n"
    "movs r5, #0xa6\n"
    "lsls r5, r5, #1\n"
    "adds r1, r1, r5\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L080311DE\n"
    ".L0803110C:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0803119C\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L0803110C\n"
    "b .L080311DE\n"
    ".L08031120:\n"
    "mov r0, sl\n"
    "adds r0, #0x68\n"
    "bl IsEmpty__C12RucksackItem\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L080311EC\n"
    "mov r6, sl\n"
    "ldr r0, [r6, #0x38]\n"
    "adds r0, #0x54\n"
    "ldr r1, [r6, #0x68]\n"
    "str r1, [sp]\n"
    "bl func_0800F3F8\n"
    "mov r0, sl\n"
    "bl func_0802A31C\n"
    "movs r0, #0x21\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r0, [r7]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #1\n"
    "beq .L0803118E\n"
    "cmp r0, #1\n"
    "bgt .L0803115C\n"
    "cmp r0, #0\n"
    "beq .L080311A0\n"
    "b .L080311B2\n"
    ".L0803115C:\n"
    "cmp r0, #2\n"
    "beq .L08031166\n"
    "cmp r0, #3\n"
    "beq .L0803117C\n"
    "b .L080311B2\n"
    ".L08031166:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "ldr r1, .L08031178 @ =0xFFF60000\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r1, [r0, #4]\n"
    "str r4, [r0, #8]\n"
    "b .L080311B0\n"
    ".align 2, 0\n"
    ".L08031178: .4byte 0xFFF60000\n"
    ".L0803117C:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #0xc\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r1, [r0, #4]\n"
    "str r4, [r0, #8]\n"
    "b .L080311B0\n"
    ".L0803118E:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "ldr r1, .L08031198 @ =0xFFF60000\n"
    "b .L080311A8\n"
    ".align 2, 0\n"
    ".L08031198: .4byte 0xFFF60000\n"
    ".L0803119C:\n"
    "ldr r0, [r4]\n"
    "b .L080311E2\n"
    ".L080311A0:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa0\n"
    "lsls r1, r1, #0xc\n"
    ".L080311A8:\n"
    "movs r2, #0xc0\n"
    "lsls r2, r2, #0xc\n"
    "str r4, [r0, #4]\n"
    "str r1, [r0, #8]\n"
    ".L080311B0:\n"
    "str r2, [r0, #0x14]\n"
    ".L080311B2:\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0xa6\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L080311DE\n"
    ".L080311CC:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0803119C\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L080311CC\n"
    ".L080311DE:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L080311E2:\n"
    "movs r1, #0x6a\n"
    "bl func_08008B74\n"
    "bl .L08031F0E\n"
    ".L080311EC:\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r4, [r3]\n"
    "bl .L08031F0E\n"
    ".L080311F4:\n"
    "movs r1, #0\n"
    "mov r5, sl\n"
    "ldrh r0, [r5, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031200\n"
    "movs r1, #1\n"
    ".L08031200:\n"
    "cmp r1, #0\n"
    "bne .L08031208\n"
    "bl .L08031F0E\n"
    ".L08031208:\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r2, [r0]\n"
    "movs r7, #0xa0\n"
    "lsls r7, r7, #1\n"
    "adds r2, r2, r7\n"
    "add r1, sp, #0xc4\n"
    "movs r3, #0xf4\n"
    "lsls r3, r3, #2\n"
    "movs r4, #0\n"
    "str r3, [r1]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r2]\n"
    "movs r2, #0\n"
    "bl _call_via_r3\n"
    "ldr r0, [sp, #0x13c]\n"
    "strb r4, [r0]\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa8\n"
    "lsls r1, r1, #0xd\n"
    "str r4, [r0, #4]\n"
    "str r4, [r0, #8]\n"
    "str r1, [r0, #0x14]\n"
    "bl .L08031F0E\n"
    ".L0803123E:\n"
    "mov r1, sl\n"
    "ldr r1, [r1]\n"
    "str r1, [sp, #0x11c]\n"
    "movs r2, #0\n"
    "str r2, [sp, #0x120]\n"
    "mov r3, sl\n"
    "adds r3, #0x4a\n"
    "str r3, [sp, #0x14c]\n"
    "mov r4, sl\n"
    "adds r4, #0x48\n"
    "str r4, [sp, #0x144]\n"
    "mov r5, sl\n"
    "adds r5, #0x49\n"
    "str r5, [sp, #0x148]\n"
    ".L0803125A:\n"
    "ldr r6, [sp, #0x14c]\n"
    "ldr r7, [sp, #0x120]\n"
    "adds r0, r6, r7\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L08031268\n"
    "b .L0803144E\n"
    ".L08031268:\n"
    "ldr r1, [sp, #0x144]\n"
    "ldrb r0, [r1]\n"
    "adds r3, r0, #1\n"
    "add r1, sp, #0xcc\n"
    "str r3, [r1]\n"
    "adds r2, r7, #0\n"
    "subs r2, #2\n"
    "str r2, [r1, #4]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "adds r4, r1, #0\n"
    "cmp r0, #1\n"
    "beq .L0803129C\n"
    "cmp r0, #1\n"
    "bgt .L0803128E\n"
    "cmp r0, #0\n"
    "beq .L08031294\n"
    "b .L080312AA\n"
    ".L0803128E:\n"
    "cmp r0, #2\n"
    "beq .L080312A6\n"
    "b .L080312AA\n"
    ".L08031294:\n"
    "ldr r0, [r4]\n"
    "str r2, [r4]\n"
    "str r0, [r4, #4]\n"
    "b .L080312AA\n"
    ".L0803129C:\n"
    "rsbs r0, r2, #0\n"
    "str r0, [r4]\n"
    "rsbs r0, r3, #0\n"
    "str r0, [r4, #4]\n"
    "b .L080312AA\n"
    ".L080312A6:\n"
    "rsbs r0, r3, #0\n"
    "str r0, [r4]\n"
    ".L080312AA:\n"
    "mov r3, sl\n"
    "ldrh r2, [r3, #4]\n"
    "movs r5, #0xa\n"
    "ldrsh r1, [r3, r5]\n"
    "ldr r4, [r4]\n"
    "movs r6, #0xe\n"
    "ldrsh r3, [r3, r6]\n"
    "add r0, sp, #0xcc\n"
    "ldr r6, [r0, #4]\n"
    "mov sb, sp\n"
    "lsls r4, r4, #4\n"
    "adds r4, r4, r1\n"
    "lsls r6, r6, #4\n"
    "adds r6, r6, r3\n"
    "ldr r7, .L0803138C @ =0x000003FF\n"
    "mov ip, r7\n"
    "adds r1, r2, #0\n"
    "mov r0, ip\n"
    "ands r1, r0\n"
    "mov r5, sb\n"
    "ldrh r3, [r5]\n"
    "ldr r7, .L08031390 @ =0xFFFFFC00\n"
    "mov r8, r7\n"
    "mov r0, r8\n"
    "ands r0, r3\n"
    "orrs r0, r1\n"
    "strh r0, [r5]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r1, r4, #0x10\n"
    "movs r7, #0x3f\n"
    "ands r1, r7\n"
    "lsls r1, r1, #2\n"
    "ldrb r5, [r5, #1]\n"
    "movs r3, #3\n"
    "adds r0, r3, #0\n"
    "ands r0, r5\n"
    "orrs r0, r1\n"
    "mov r1, sb\n"
    "strb r0, [r1, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r5, ip\n"
    "ands r4, r5\n"
    "ldrh r1, [r1, #2]\n"
    "mov r0, r8\n"
    "ands r0, r1\n"
    "orrs r0, r4\n"
    "mov r1, sb\n"
    "strh r0, [r1, #2]\n"
    "lsls r6, r6, #0x10\n"
    "lsrs r0, r6, #0x10\n"
    "ands r0, r7\n"
    "lsls r0, r0, #2\n"
    "ldrb r1, [r1, #3]\n"
    "ands r3, r1\n"
    "orrs r3, r0\n"
    "mov r4, sb\n"
    "strb r3, [r4, #3]\n"
    "lsrs r6, r6, #0x16\n"
    "ands r6, r5\n"
    "ldrh r0, [r4, #4]\n"
    "mov r5, r8\n"
    "ands r5, r0\n"
    "orrs r5, r6\n"
    "strh r5, [r4, #4]\n"
    "add r4, sp, #8\n"
    "ldr r6, [sp, #0x11c]\n"
    "ldr r1, [r6]\n"
    "adds r0, r4, #0\n"
    "ldr r3, [r1, #0x34]\n"
    "adds r1, r6, #0\n"
    "bl _call_via_r3\n"
    "ldr r0, [sp]\n"
    "lsls r0, r0, #6\n"
    "asrs r0, r0, #0x10\n"
    "cmp r0, #0\n"
    "bge .L08031346\n"
    "adds r0, #7\n"
    ".L08031346:\n"
    "asrs r5, r0, #3\n"
    "mov r0, sp\n"
    "ldrb r2, [r0, #3]\n"
    "lsrs r2, r2, #2\n"
    "ldrh r0, [r0, #4]\n"
    "ldr r1, .L0803138C @ =0x000003FF\n"
    "ands r0, r1\n"
    "lsls r0, r0, #6\n"
    "orrs r0, r2\n"
    "lsls r0, r0, #0x10\n"
    "asrs r0, r0, #0x10\n"
    "cmp r0, #0\n"
    "bge .L08031362\n"
    "adds r0, #7\n"
    ".L08031362:\n"
    "asrs r3, r0, #3\n"
    "ldr r2, [sp, #8]\n"
    "ldrh r0, [r4, #8]\n"
    "cmp r2, #0\n"
    "beq .L08031394\n"
    "cmp r5, r0\n"
    "bhi .L08031394\n"
    "ldrh r7, [r4, #0xa]\n"
    "cmp r3, r7\n"
    "bhi .L08031394\n"
    "ldr r1, [r4, #4]\n"
    "muls r0, r3, r0\n"
    "adds r0, r0, r5\n"
    "cmp r1, #0\n"
    "beq .L08031384\n"
    "adds r0, r1, r0\n"
    "ldrb r0, [r0]\n"
    ".L08031384:\n"
    "lsls r0, r0, #2\n"
    "adds r0, r2, r0\n"
    "b .L08031396\n"
    ".align 2, 0\n"
    ".L0803138C: .4byte 0x000003FF\n"
    ".L08031390: .4byte 0xFFFFFC00\n"
    ".L08031394:\n"
    "movs r0, #0\n"
    ".L08031396:\n"
    "cmp r0, #0\n"
    "beq .L0803144E\n"
    "ldr r1, [r0]\n"
    "lsls r0, r1, #0x1f\n"
    "cmp r0, #0\n"
    "bne .L080313A8\n"
    "lsls r0, r1, #0x1e\n"
    "cmp r0, #0\n"
    "bge .L080313B4\n"
    ".L080313A8:\n"
    "ldr r0, [sp, #0x14c]\n"
    "ldr r2, [sp, #0x120]\n"
    "adds r1, r0, r2\n"
    "movs r0, #0\n"
    "strb r0, [r1]\n"
    "b .L0803144E\n"
    ".L080313B4:\n"
    "ldr r3, [sp, #0x11c]\n"
    "ldr r0, [r3]\n"
    "adds r0, #0xc0\n"
    "ldr r2, [r0]\n"
    "adds r0, r3, #0\n"
    "mov r1, sp\n"
    "bl _call_via_r2\n"
    "adds r4, r0, #0\n"
    "cmp r4, #4\n"
    "bne .L080313DC\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x34]\n"
    "adds r0, #0x14\n"
    "bl GetUnkFlag12__C4Farm\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L080313DC\n"
    "movs r4, #1\n"
    ".L080313DC:\n"
    "cmp r4, #4\n"
    "bhi .L08031436\n"
    "lsls r0, r4, #2\n"
    "ldr r1, .L080313EC @ =.L080313F0\n"
    "adds r0, r0, r1\n"
    "ldr r0, [r0]\n"
    "mov pc, r0\n"
    ".align 2, 0\n"
    ".L080313EC: .4byte .L080313F0\n"
    ".L080313F0: @ jump table\n"
    ".4byte .L08031436 @ case 0\n"
    ".4byte .L08031436 @ case 1\n"
    ".4byte .L08031404 @ case 2\n"
    ".4byte .L08031436 @ case 3\n"
    ".4byte .L08031424 @ case 4\n"
    ".L08031404:\n"
    "bl rand\n"
    "adds r1, r0, #0\n"
    "mov r2, sl\n"
    "adds r2, #0x50\n"
    "cmp r1, #0\n"
    "bge .L08031414\n"
    "adds r0, #0xf\n"
    ".L08031414:\n"
    "asrs r0, r0, #4\n"
    "lsls r0, r0, #4\n"
    "subs r0, r1, r0\n"
    "adds r0, #5\n"
    "ldrh r6, [r2]\n"
    "adds r0, r0, r6\n"
    "strh r0, [r2]\n"
    "b .L08031436\n"
    ".L08031424:\n"
    "mov r7, sl\n"
    "ldr r0, [r7, #0x34]\n"
    "adds r0, #0x14\n"
    "bl method_08009F80__4Farm\n"
    "mov r1, sl\n"
    "adds r1, #0x52\n"
    "movs r0, #1\n"
    "strb r0, [r1]\n"
    ".L08031436:\n"
    "movs r3, #0\n"
    "mov r2, sl\n"
    "adds r2, #0x78\n"
    "ldrb r1, [r2]\n"
    "cmp r4, #0\n"
    "beq .L08031446\n"
    "movs r0, #1\n"
    "orrs r1, r0\n"
    ".L08031446:\n"
    "cmp r1, #0\n"
    "beq .L0803144C\n"
    "movs r3, #1\n"
    ".L0803144C:\n"
    "strb r3, [r2]\n"
    ".L0803144E:\n"
    "ldr r0, [sp, #0x120]\n"
    "adds r0, #1\n"
    "str r0, [sp, #0x120]\n"
    "cmp r0, #4\n"
    "bhi .L0803145A\n"
    "b .L0803125A\n"
    ".L0803145A:\n"
    "ldr r1, [sp, #0x144]\n"
    "ldrb r0, [r1]\n"
    "adds r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r0, r0, #0x18\n"
    "ldr r2, [sp, #0x148]\n"
    "ldrb r2, [r2]\n"
    "cmp r0, r2\n"
    "beq .L08031472\n"
    "bl .L08031F0E\n"
    ".L08031472:\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x34]\n"
    "ldr r4, .L080314B8 @ =0x000034C4\n"
    "adds r0, r0, r4\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L0803149E\n"
    "ldr r0, [r3, #0x38]\n"
    "movs r1, #0\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "mov r0, sl\n"
    "adds r0, #0x78\n"
    "ldrb r0, [r0]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L08031498\n"
    "movs r1, #0x64\n"
    ".L08031498:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    ".L0803149E:\n"
    "mov r0, sl\n"
    "adds r0, #0x52\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L080314BC\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x14]\n"
    "adds r0, #0x80\n"
    "ldr r1, [r0]\n"
    "mov r0, sl\n"
    "bl _call_via_r1\n"
    "b .L080314D4\n"
    ".align 2, 0\n"
    ".L080314B8: .4byte 0x000034C4\n"
    ".L080314BC:\n"
    "mov r1, sl\n"
    "adds r1, #0x50\n"
    "ldrh r0, [r1]\n"
    "cmp r0, #0\n"
    "beq .L080314D0\n"
    "adds r1, r0, #0\n"
    "mov r0, sl\n"
    "bl func_080274B0\n"
    "b .L080314D4\n"
    ".L080314D0:\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r0, [r6]\n"
    ".L080314D4:\n"
    "ldr r7, [sp, #0x11c]\n"
    "ldr r0, [r7]\n"
    "adds r0, #0xf8\n"
    "ldr r1, [r0]\n"
    "adds r0, r7, #0\n"
    "bl _call_via_r1\n"
    "bl .L08031F0E\n"
    ".L080314E6:\n"
    "mov r3, sl\n"
    "adds r3, #0x4e\n"
    "mov r0, sl\n"
    "adds r0, #0x4f\n"
    "ldrb r2, [r3]\n"
    "ldrb r0, [r0]\n"
    "cmp r2, r0\n"
    "beq .L0803150A\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031502\n"
    "movs r1, #1\n"
    ".L08031502:\n"
    "cmp r1, #0\n"
    "beq .L0803150A\n"
    "adds r0, r2, #1\n"
    "strb r0, [r3]\n"
    ".L0803150A:\n"
    "mov r5, sl\n"
    "ldr r6, [r5, #0x48]\n"
    "adds r5, r6, #0\n"
    "adds r5, #0xe1\n"
    "mov r4, sl\n"
    "adds r4, #0x4c\n"
    "adds r0, r6, #0\n"
    "adds r1, r5, #0\n"
    "adds r2, r4, #0\n"
    "bl func_080DBE30\n"
    "str r4, [sp, #0x154]\n"
    "cmp r0, r5\n"
    "beq .L08031618\n"
    "subs r5, r0, r6\n"
    "adds r0, r5, #0\n"
    "movs r1, #0xf\n"
    "bl __umodsi3\n"
    "subs r6, r0, #7\n"
    "add r4, sp, #0xd4\n"
    "str r6, [r4]\n"
    "adds r0, r5, #0\n"
    "movs r1, #0xf\n"
    "bl __udivsi3\n"
    "subs r1, r0, #7\n"
    "str r1, [r4, #4]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #1\n"
    "beq .L08031564\n"
    "cmp r0, #1\n"
    "bgt .L08031556\n"
    "cmp r0, #0\n"
    "beq .L0803155C\n"
    "b .L08031572\n"
    ".L08031556:\n"
    "cmp r0, #2\n"
    "beq .L0803156E\n"
    "b .L08031572\n"
    ".L0803155C:\n"
    "ldr r0, [r4]\n"
    "str r1, [r4]\n"
    "str r0, [r4, #4]\n"
    "b .L08031572\n"
    ".L08031564:\n"
    "rsbs r0, r1, #0\n"
    "str r0, [r4]\n"
    "rsbs r0, r6, #0\n"
    "str r0, [r4, #4]\n"
    "b .L08031572\n"
    ".L0803156E:\n"
    "rsbs r0, r6, #0\n"
    "str r0, [r4]\n"
    ".L08031572:\n"
    "mov r6, sl\n"
    "ldrh r2, [r6, #4]\n"
    "movs r7, #0xa\n"
    "ldrsh r1, [r6, r7]\n"
    "ldr r3, [r4]\n"
    "movs r0, #0xe\n"
    "ldrsh r5, [r6, r0]\n"
    "add r0, sp, #0xd4\n"
    "ldr r4, [r0, #4]\n"
    "mov r6, sp\n"
    "lsls r3, r3, #4\n"
    "adds r3, r3, r1\n"
    "lsls r4, r4, #4\n"
    "adds r4, r4, r5\n"
    "ldr r1, .L0803166C @ =0x000003FF\n"
    "mov sb, r1\n"
    "mov r5, sb\n"
    "ands r2, r5\n"
    "ldrh r1, [r6]\n"
    "ldr r5, .L08031670 @ =0xFFFFFC00\n"
    "adds r0, r5, #0\n"
    "ands r0, r1\n"
    "orrs r0, r2\n"
    "strh r0, [r6]\n"
    "lsls r3, r3, #0x10\n"
    "lsrs r1, r3, #0x10\n"
    "movs r7, #0x3f\n"
    "mov ip, r7\n"
    "mov r0, ip\n"
    "ands r1, r0\n"
    "lsls r1, r1, #2\n"
    "ldrb r2, [r6, #1]\n"
    "mov r8, r2\n"
    "movs r2, #3\n"
    "adds r0, r2, #0\n"
    "mov r7, r8\n"
    "ands r0, r7\n"
    "orrs r0, r1\n"
    "strb r0, [r6, #1]\n"
    "lsrs r3, r3, #0x16\n"
    "mov r0, sb\n"
    "ands r3, r0\n"
    "ldrh r1, [r6, #2]\n"
    "adds r0, r5, #0\n"
    "ands r0, r1\n"
    "orrs r0, r3\n"
    "strh r0, [r6, #2]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r0, r4, #0x10\n"
    "mov r1, ip\n"
    "ands r0, r1\n"
    "lsls r0, r0, #2\n"
    "ldrb r1, [r6, #3]\n"
    "ands r2, r1\n"
    "orrs r2, r0\n"
    "strb r2, [r6, #3]\n"
    "lsrs r4, r4, #0x16\n"
    "mov r2, sb\n"
    "ands r4, r2\n"
    "ldrh r0, [r6, #4]\n"
    "ands r5, r0\n"
    "orrs r5, r4\n"
    "strh r5, [r6, #4]\n"
    "mov r3, sl\n"
    "ldr r0, [r3]\n"
    "ldr r1, [r0]\n"
    "adds r1, #0xd4\n"
    "ldr r2, [r1]\n"
    "mov r1, sp\n"
    "bl _call_via_r2\n"
    "mov r3, sl\n"
    "adds r3, #0x78\n"
    "ldrb r1, [r3]\n"
    "rsbs r2, r1, #0\n"
    "orrs r2, r1\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r0, r0, #0x18\n"
    "rsbs r1, r0, #0\n"
    "orrs r1, r0\n"
    "orrs r1, r2\n"
    "lsrs r1, r1, #0x1f\n"
    "strb r1, [r3]\n"
    ".L08031618:\n"
    "mov r0, sl\n"
    "adds r0, #0x4d\n"
    "ldr r4, [sp, #0x154]\n"
    "ldrb r1, [r4]\n"
    "ldrb r0, [r0]\n"
    "cmp r0, r1\n"
    "bhi .L08031678\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x34]\n"
    "ldr r6, .L08031674 @ =0x000034C4\n"
    "adds r0, r0, r6\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bne .L08031652\n"
    "ldr r0, [r5, #0x38]\n"
    "movs r1, #1\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "mov r0, sl\n"
    "adds r0, #0x78\n"
    "ldrb r0, [r0]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L0803164C\n"
    "movs r1, #0x64\n"
    ".L0803164C:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    ".L08031652:\n"
    "movs r1, #0\n"
    "mov r7, sl\n"
    "ldrh r0, [r7, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0803165E\n"
    "movs r1, #1\n"
    ".L0803165E:\n"
    "cmp r1, #0\n"
    "beq .L08031664\n"
    "b .L08031C7C\n"
    ".L08031664:\n"
    "movs r0, #0x1d\n"
    "bl .L08031F0A\n"
    ".align 2, 0\n"
    ".L0803166C: .4byte 0x000003FF\n"
    ".L08031670: .4byte 0xFFFFFC00\n"
    ".L08031674: .4byte 0x000034C4\n"
    ".L08031678:\n"
    "adds r0, r1, #1\n"
    "ldr r3, [sp, #0x154]\n"
    "strb r0, [r3]\n"
    "bl .L08031F0E\n"
    ".L08031682:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0803168E\n"
    "movs r1, #1\n"
    ".L0803168E:\n"
    "cmp r1, #0\n"
    "bne .L08031696\n"
    "bl .L08031F0E\n"
    ".L08031696:\n"
    "b .L08031A5C\n"
    ".L08031698:\n"
    "movs r1, #0\n"
    "mov r6, sl\n"
    "ldrh r0, [r6, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L080316A4\n"
    "movs r1, #1\n"
    ".L080316A4:\n"
    "cmp r1, #0\n"
    "bne .L080316AC\n"
    "bl .L08031F0E\n"
    ".L080316AC:\n"
    "movs r0, #0\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r0, [r7]\n"
    "mov r0, sl\n"
    "bl func_0802A818\n"
    "adds r1, r0, #0\n"
    "mov r2, sl\n"
    "ldr r0, [r2, #0x38]\n"
    "bl func_0800ED1C\n"
    "bl .L08031F0E\n"
    ".L080316C6:\n"
    "mov r3, sl\n"
    "ldr r0, [r3, #0x38]\n"
    "bl func_0800E92C\n"
    "cmp r0, #0\n"
    "bne .L08031708\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x34]\n"
    "ldr r5, .L08031704 @ =0x000034C4\n"
    "adds r0, r0, r5\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L080316E2\n"
    "b .L08031D92\n"
    ".L080316E2:\n"
    "ldr r0, [r4, #0x38]\n"
    "movs r1, #4\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "mov r0, sl\n"
    "adds r0, #0x78\n"
    "ldrb r0, [r0]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L080316FA\n"
    "movs r1, #0x64\n"
    ".L080316FA:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    "b .L08031D92\n"
    ".align 2, 0\n"
    ".L08031704: .4byte 0x000034C4\n"
    ".L08031708:\n"
    "mov r0, sl\n"
    "adds r0, #0x48\n"
    "mov r3, sl\n"
    "adds r3, #0x4a\n"
    "ldrb r0, [r0]\n"
    "lsls r0, r0, #0x18\n"
    "asrs r0, r0, #0x18\n"
    "ldrb r7, [r3]\n"
    "adds r6, r0, r7\n"
    "add r1, sp, #0xdc\n"
    "str r6, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x49\n"
    "mov r2, sl\n"
    "adds r2, #0x4b\n"
    "ldrb r0, [r0]\n"
    "lsls r0, r0, #0x18\n"
    "asrs r0, r0, #0x18\n"
    "ldrb r4, [r2]\n"
    "adds r5, r0, r4\n"
    "str r5, [r1, #4]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "str r3, [sp, #0x14c]\n"
    "str r2, [sp, #0x150]\n"
    "cmp r0, #1\n"
    "beq .L08031758\n"
    "cmp r0, #1\n"
    "bgt .L0803174A\n"
    "cmp r0, #0\n"
    "beq .L08031750\n"
    "b .L08031766\n"
    ".L0803174A:\n"
    "cmp r0, #2\n"
    "beq .L08031762\n"
    "b .L08031766\n"
    ".L08031750:\n"
    "ldr r0, [r1]\n"
    "str r5, [r1]\n"
    "str r0, [r1, #4]\n"
    "b .L08031766\n"
    ".L08031758:\n"
    "rsbs r0, r5, #0\n"
    "str r0, [r1]\n"
    "rsbs r0, r6, #0\n"
    "str r0, [r1, #4]\n"
    "b .L08031766\n"
    ".L08031762:\n"
    "rsbs r0, r6, #0\n"
    "str r0, [r1]\n"
    ".L08031766:\n"
    "mov r5, sl\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0]\n"
    "adds r2, #0xd8\n"
    "str r2, [sp, #0x124]\n"
    "ldrh r3, [r5, #4]\n"
    "movs r6, #0xa\n"
    "ldrsh r2, [r5, r6]\n"
    "ldr r4, [r1]\n"
    "movs r7, #0xe\n"
    "ldrsh r6, [r5, r7]\n"
    "add r1, sp, #0xdc\n"
    "ldr r5, [r1, #4]\n"
    "mov r8, sp\n"
    "lsls r4, r4, #4\n"
    "adds r4, r4, r2\n"
    "lsls r5, r5, #4\n"
    "adds r5, r5, r6\n"
    "str r5, [sp, #0x188]\n"
    "ldr r1, .L08031874 @ =0x000003FF\n"
    "adds r7, r1, #0\n"
    "ands r3, r7\n"
    "mov r5, r8\n"
    "ldrh r2, [r5]\n"
    "ldr r6, .L08031878 @ =0xFFFFFC00\n"
    "adds r1, r6, #0\n"
    "ands r1, r2\n"
    "orrs r1, r3\n"
    "strh r1, [r5]\n"
    "lsls r4, r4, #0x10\n"
    "lsrs r2, r4, #0x10\n"
    "movs r1, #0x3f\n"
    "mov ip, r1\n"
    "ands r2, r1\n"
    "lsls r2, r2, #2\n"
    "ldrb r3, [r5, #1]\n"
    "mov sb, r3\n"
    "movs r3, #3\n"
    "adds r1, r3, #0\n"
    "mov r5, sb\n"
    "ands r1, r5\n"
    "orrs r1, r2\n"
    "mov r2, r8\n"
    "strb r1, [r2, #1]\n"
    "lsrs r4, r4, #0x16\n"
    "ands r4, r7\n"
    "ldrh r2, [r2, #2]\n"
    "adds r1, r6, #0\n"
    "ands r1, r2\n"
    "orrs r1, r4\n"
    "mov r4, r8\n"
    "strh r1, [r4, #2]\n"
    "ldr r1, [sp, #0x188]\n"
    "lsls r5, r1, #0x10\n"
    "lsrs r1, r5, #0x10\n"
    "mov r2, ip\n"
    "ands r1, r2\n"
    "lsls r1, r1, #2\n"
    "ldrb r2, [r4, #3]\n"
    "ands r3, r2\n"
    "orrs r3, r1\n"
    "strb r3, [r4, #3]\n"
    "lsrs r5, r5, #0x16\n"
    "ands r5, r7\n"
    "ldrh r1, [r4, #4]\n"
    "ands r6, r1\n"
    "orrs r6, r5\n"
    "strh r6, [r4, #4]\n"
    "ldr r3, [sp, #0x124]\n"
    "ldr r2, [r3]\n"
    "mov r1, sp\n"
    "bl _call_via_r2\n"
    "mov r4, sl\n"
    "adds r4, #0x78\n"
    "ldrb r1, [r4]\n"
    "rsbs r2, r1, #0\n"
    "orrs r2, r1\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r0, r0, #0x18\n"
    "rsbs r1, r0, #0\n"
    "orrs r1, r0\n"
    "orrs r1, r2\n"
    "lsrs r1, r1, #0x1f\n"
    "strb r1, [r4]\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x38]\n"
    "movs r1, #1\n"
    "bl func_0800ED34\n"
    "ldr r1, [sp, #0x150]\n"
    "ldrb r0, [r1]\n"
    "adds r0, #1\n"
    "strb r0, [r1]\n"
    "movs r2, #0xff\n"
    "mov r1, sl\n"
    "adds r1, #0x4d\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r0, r0, #0x18\n"
    "ldrb r1, [r1]\n"
    "cmp r0, r1\n"
    "beq .L08031834\n"
    "b .L08031F0E\n"
    ".L08031834:\n"
    "ldr r6, [sp, #0x14c]\n"
    "ldrb r0, [r6]\n"
    "adds r0, #1\n"
    "strb r0, [r6]\n"
    "mov r1, sl\n"
    "adds r1, #0x4c\n"
    "ands r0, r2\n"
    "ldrb r1, [r1]\n"
    "cmp r0, r1\n"
    "bne .L08031880\n"
    "ldr r0, [r5, #0x34]\n"
    "ldr r7, .L0803187C @ =0x000034C4\n"
    "adds r0, r0, r7\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "beq .L08031856\n"
    "b .L08031C7C\n"
    ".L08031856:\n"
    "ldr r0, [r5, #0x38]\n"
    "movs r1, #4\n"
    "bl func_0800EB0C\n"
    "adds r2, r0, #0\n"
    "ldrb r0, [r4]\n"
    "movs r1, #0x32\n"
    "cmp r0, #0\n"
    "beq .L0803186A\n"
    "movs r1, #0x64\n"
    ".L0803186A:\n"
    "adds r0, r2, #0\n"
    "bl func_0800EF68\n"
    "b .L08031C7C\n"
    ".align 2, 0\n"
    ".L08031874: .4byte 0x000003FF\n"
    ".L08031878: .4byte 0xFFFFFC00\n"
    ".L0803187C: .4byte 0x000034C4\n"
    ".L08031880:\n"
    "movs r0, #0\n"
    "ldr r2, [sp, #0x150]\n"
    "b .L08031F0C\n"
    ".L08031886:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031898\n"
    "b .L08031F0E\n"
    ".L08031898:\n"
    "movs r0, #5\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r0, [r3]\n"
    "b .L08031D78\n"
    ".L080318A0:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L080318AC\n"
    "movs r1, #1\n"
    ".L080318AC:\n"
    "cmp r1, #0\n"
    "bne .L080318B2\n"
    "b .L08031F0E\n"
    ".L080318B2:\n"
    "mov r6, sl\n"
    "ldr r5, [r6]\n"
    "add r4, sp, #8\n"
    "adds r0, r4, #0\n"
    "mov r1, sl\n"
    "bl GetLocation__C12AActorEntity\n"
    "mov r0, sp\n"
    "adds r1, r4, #0\n"
    "movs r2, #6\n"
    "bl memcpy\n"
    "mov r2, sl\n"
    "adds r2, #0x79\n"
    "ldrb r1, [r2]\n"
    "movs r0, #1\n"
    "ands r0, r1\n"
    "adds r4, r2, #0\n"
    "cmp r0, #0\n"
    "beq .L080318F0\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r5, #0\n"
    "movs r1, #0x2b\n"
    "bl _call_via_r2\n"
    "cmp r0, #0\n"
    "beq .L080318F0\n"
    "mov r1, sp\n"
    "bl func_080211D8\n"
    ".L080318F0:\n"
    "ldrb r1, [r4]\n"
    "movs r0, #2\n"
    "ands r0, r1\n"
    "cmp r0, #0\n"
    "beq .L08031910\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r5, #0\n"
    "movs r1, #0x2c\n"
    "bl _call_via_r2\n"
    "cmp r0, #0\n"
    "beq .L08031910\n"
    "mov r1, sp\n"
    "bl func_08021F84\n"
    ".L08031910:\n"
    "movs r4, #1\n"
    ".L08031912:\n"
    "ldr r0, [r5]\n"
    "ldr r2, [r0, #0x40]\n"
    "adds r0, r5, #0\n"
    "adds r1, r4, #0\n"
    "bl _call_via_r2\n"
    "cmp r0, #0\n"
    "beq .L08031928\n"
    "mov r1, sp\n"
    "bl func_080357DC\n"
    ".L08031928:\n"
    "adds r4, #1\n"
    "cmp r4, #0x23\n"
    "ble .L08031912\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".globl sub_080316C2\n"
    ".thumb_func\n"
    "sub_080316C2:\n"
    "movs r0, #0\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r0, [r7]\n"
    "b .L08031F0E\n"
    ".L08031936:\n"
    "movs r1, #0\n"
    "mov r2, sl\n"
    "ldrh r0, [r2, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031942\n"
    "movs r1, #1\n"
    ".L08031942:\n"
    "cmp r1, #0\n"
    "bne .L08031948\n"
    "b .L08031F0E\n"
    ".L08031948:\n"
    "movs r0, #4\n"
    "b .L08031E84\n"
    ".L0803194C:\n"
    "ldr r0, [r4]\n"
    "b .L0803199E\n"
    ".L08031950:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L0803195C\n"
    "movs r1, #1\n"
    ".L0803195C:\n"
    "cmp r1, #0\n"
    "bne .L08031962\n"
    "b .L08031F0E\n"
    ".L08031962:\n"
    "mov r0, sl\n"
    "bl func_0802A31C\n"
    "movs r0, #0x14\n"
    "ldr r5, [sp, #0x13c]\n"
    "strb r0, [r5]\n"
    "mov r6, sl\n"
    "ldr r0, [r6]\n"
    "ldr r1, [r0]\n"
    "movs r7, #0xa6\n"
    "lsls r7, r7, #1\n"
    "adds r1, r1, r7\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L0803199A\n"
    ".L08031988:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L0803194C\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L08031988\n"
    ".L0803199A:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L0803199E:\n"
    "movs r1, #0x6b\n"
    "bl func_08008B74\n"
    "b .L08031F0E\n"
    ".L080319A6:\n"
    "movs r1, #0\n"
    "mov r2, sl\n"
    "ldrh r0, [r2, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L080319B2\n"
    "movs r1, #1\n"
    ".L080319B2:\n"
    "cmp r1, #0\n"
    "bne .L080319B8\n"
    "b .L08031F0E\n"
    ".L080319B8:\n"
    "movs r0, #4\n"
    "b .L08031E84\n"
    ".L080319BC:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L080319C8\n"
    "movs r1, #1\n"
    ".L080319C8:\n"
    "cmp r1, #0\n"
    "bne .L080319CE\n"
    "b .L08031F0E\n"
    ".L080319CE:\n"
    "movs r0, #6\n"
    "ldr r5, [sp, #0x13c]\n"
    "strb r0, [r5]\n"
    "mov r0, sl\n"
    "movs r1, #8\n"
    "movs r2, #1\n"
    "bl func_08032118\n"
    "b .L08031F0E\n"
    ".L080319E0:\n"
    "movs r1, #0\n"
    "mov r6, sl\n"
    "ldrh r0, [r6, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L080319EC\n"
    "movs r1, #1\n"
    ".L080319EC:\n"
    "cmp r1, #0\n"
    "beq .L08031A24\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "movs r1, #0x2c\n"
    "bl _call_via_r2\n"
    "ldr r1, [r0, #8]\n"
    "str r1, [r7, #8]\n"
    "ldr r1, [r0, #0xc]\n"
    "str r1, [r7, #0xc]\n"
    "movs r1, #0\n"
    "str r1, [r7, #0x18]\n"
    "str r1, [r7, #0x1c]\n"
    "adds r0, #0x20\n"
    "ldrb r1, [r0]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, r1\n"
    "beq .L08031A20\n"
    "mov r0, sl\n"
    "bl SetAnimFacing__12AActorEntityUi\n"
    ".L08031A20:\n"
    "movs r0, #7\n"
    "b .L08031C7E\n"
    ".L08031A24:\n"
    "mov r0, sl\n"
    "adds r0, #0xb8\n"
    "ldr r0, [r0]\n"
    "mov r2, sl\n"
    "str r0, [r2, #0x18]\n"
    "mov r0, sl\n"
    "adds r0, #0xbc\n"
    "ldr r0, [r0]\n"
    "str r0, [r2, #0x1c]\n"
    "b .L08031F0E\n"
    ".L08031A38:\n"
    "movs r1, #0\n"
    "mov r3, sl\n"
    "ldrh r0, [r3, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031A44\n"
    "movs r1, #1\n"
    ".L08031A44:\n"
    "cmp r1, #0\n"
    "bne .L08031A4A\n"
    "b .L08031F0E\n"
    ".L08031A4A:\n"
    "mov r4, sl\n"
    "ldr r0, [r4]\n"
    "ldr r1, [r0]\n"
    "ldr r2, [r1, #0x40]\n"
    "movs r1, #0x2c\n"
    "bl _call_via_r2\n"
    "bl func_08021CD0\n"
    ".L08031A5C:\n"
    "movs r0, #0\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".globl sub_080317F2\n"
    ".thumb_func\n"
    "sub_080317F2:\n"
    "ldr r5, [sp, #0x13c]\n"
    "strb r0, [r5]\n"
    "b .L08031F0E\n"
    ".L08031A64:\n"
    "movs r1, #0\n"
    "mov r6, sl\n"
    "ldrh r0, [r6, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031A70\n"
    "movs r1, #1\n"
    ".L08031A70:\n"
    "cmp r1, #0\n"
    "bne .L08031A76\n"
    "b .L08031F0E\n"
    ".L08031A76:\n"
    "movs r0, #0\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r0, [r7]\n"
    "mov r1, sl\n"
    "adds r1, #0x88\n"
    "movs r2, #0xa8\n"
    "lsls r2, r2, #0xd\n"
    "str r0, [r1, #4]\n"
    "str r0, [r1, #8]\n"
    "str r2, [r1, #0x14]\n"
    "mov r0, sl\n"
    "bl func_0802ADE8\n"
    "b .L08031F0E\n"
    ".L08031A92:\n"
    "movs r1, #0\n"
    "mov r2, sl\n"
    "ldrh r0, [r2, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031A9E\n"
    "movs r1, #1\n"
    ".L08031A9E:\n"
    "cmp r1, #0\n"
    "bne .L08031AA4\n"
    "b .L08031F0E\n"
    ".L08031AA4:\n"
    "movs r0, #0\n"
    "b .L08031E84\n"
    ".L08031AA8:\n"
    "movs r1, #0\n"
    "mov r4, sl\n"
    "ldrh r0, [r4, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031AB4\n"
    "movs r1, #1\n"
    ".L08031AB4:\n"
    "cmp r1, #0\n"
    "bne .L08031ABA\n"
    "b .L08031F0E\n"
    ".L08031ABA:\n"
    "mov r5, sl\n"
    "ldr r0, [r5, #0x14]\n"
    "b .L08031EA4\n"
    ".L08031AC0:\n"
    "movs r1, #0\n"
    "mov r6, sl\n"
    "ldrh r0, [r6, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031ACC\n"
    "movs r1, #1\n"
    ".L08031ACC:\n"
    "cmp r1, #0\n"
    "bne .L08031AD2\n"
    "b .L08031F0E\n"
    ".L08031AD2:\n"
    "movs r4, #0\n"
    "movs r0, #0x2b\n"
    "ldr r7, [sp, #0x13c]\n"
    "strb r0, [r7]\n"
    "mov r1, sl\n"
    "ldr r0, [r1]\n"
    "ldr r3, [r0]\n"
    "movs r2, #0xa0\n"
    "lsls r2, r2, #1\n"
    "adds r3, r3, r2\n"
    "add r1, sp, #0xe4\n"
    "ldr r2, .L08031AF8 @ =0x000002B6\n"
    "str r2, [r1]\n"
    "str r4, [r1, #4]\n"
    "ldr r3, [r3]\n"
    "movs r2, #2\n"
    "bl _call_via_r3\n"
    "b .L08031F0E\n"
    ".align 2, 0\n"
    ".L08031AF8: .4byte 0x000002B6\n"
    ".L08031AFC:\n"
    "movs r1, #0\n"
    "mov r3, sl\n"
    "ldrh r0, [r3, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031B08\n"
    "movs r1, #1\n"
    ".L08031B08:\n"
    "cmp r1, #0\n"
    "beq .L08031B54\n"
    "movs r0, #0\n"
    "movs r1, #7\n"
    "ldr r4, [sp, #0x13c]\n"
    "strb r1, [r4]\n"
    "mov r1, sl\n"
    "adds r1, #0x3e\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "blt .L08031BEE\n"
    "cmp r0, #1\n"
    "ble .L08031B40\n"
    "cmp r0, #3\n"
    "bgt .L08031BEE\n"
    "mov r5, sl\n"
    "ldr r1, [r5, #8]\n"
    "mov r0, sl\n"
    "adds r0, #0x84\n"
    "movs r6, #0\n"
    "ldrsh r0, [r0, r6]\n"
    "lsls r0, r0, #0x10\n"
    "subs r0, r0, r1\n"
    "str r0, [r5, #0x18]\n"
    "b .L08031BEE\n"
    ".L08031B40:\n"
    "mov r7, sl\n"
    "ldr r1, [r7, #0xc]\n"
    "mov r0, sl\n"
    "adds r0, #0x84\n"
    "movs r2, #0\n"
    "ldrsh r0, [r0, r2]\n"
    "lsls r0, r0, #0x10\n"
    "subs r0, r0, r1\n"
    "str r0, [r7, #0x1c]\n"
    "b .L08031BEE\n"
    ".L08031B54:\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "bge .L08031B60\n"
    "b .L08031F0E\n"
    ".L08031B60:\n"
    "cmp r0, #1\n"
    "ble .L08031B76\n"
    "cmp r0, #3\n"
    "ble .L08031B6A\n"
    "b .L08031F0E\n"
    ".L08031B6A:\n"
    "mov r0, sl\n"
    "adds r0, #0x80\n"
    "ldr r0, [r0]\n"
    "mov r3, sl\n"
    "str r0, [r3, #0x18]\n"
    "b .L08031F0E\n"
    ".L08031B76:\n"
    "mov r0, sl\n"
    "adds r0, #0x80\n"
    "ldr r0, [r0]\n"
    "mov r4, sl\n"
    "str r0, [r4, #0x1c]\n"
    "b .L08031F0E\n"
    ".L08031B82:\n"
    "movs r1, #0\n"
    "mov r5, sl\n"
    "ldrh r0, [r5, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031B8E\n"
    "movs r1, #1\n"
    ".L08031B8E:\n"
    "cmp r1, #0\n"
    "beq .L08031BF6\n"
    "movs r0, #0\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r0, [r6]\n"
    "mov r1, sl\n"
    "adds r1, #0x3e\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "blt .L08031BD6\n"
    "cmp r0, #1\n"
    "ble .L08031BC4\n"
    "cmp r0, #3\n"
    "bgt .L08031BD6\n"
    "mov r7, sl\n"
    "ldr r1, [r7, #8]\n"
    "mov r0, sl\n"
    "adds r0, #0x84\n"
    "movs r2, #0\n"
    "ldrsh r0, [r0, r2]\n"
    "lsls r0, r0, #0x10\n"
    "subs r0, r0, r1\n"
    "str r0, [r7, #0x18]\n"
    "b .L08031BD6\n"
    ".L08031BC4:\n"
    "mov r3, sl\n"
    "ldr r1, [r3, #0xc]\n"
    "mov r0, sl\n"
    "adds r0, #0x84\n"
    "movs r4, #0\n"
    "ldrsh r0, [r0, r4]\n"
    "lsls r0, r0, #0x10\n"
    "subs r0, r0, r1\n"
    "str r0, [r3, #0x1c]\n"
    ".L08031BD6:\n"
    "mov r3, sl\n"
    "adds r3, #0x88\n"
    "movs r1, #0\n"
    "ldrb r0, [r3]\n"
    "cmp r0, #1\n"
    "bne .L08031BE4\n"
    "movs r1, #1\n"
    ".L08031BE4:\n"
    "cmp r1, #0\n"
    "beq .L08031BEE\n"
    "movs r2, #0xa8\n"
    "lsls r2, r2, #0xd\n"
    "str r2, [r3, #0x14]\n"
    ".L08031BEE:\n"
    "mov r0, sl\n"
    "bl func_0802AB14\n"
    "b .L08031F0E\n"
    ".L08031BF6:\n"
    "mov r5, sl\n"
    "ldrh r3, [r5, #0x24]\n"
    "cmp r3, #0x10\n"
    "bhi .L08031C24\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "cmp r0, #0\n"
    "blt .L08031C24\n"
    "cmp r0, #1\n"
    "ble .L08031C1A\n"
    "cmp r0, #3\n"
    "bgt .L08031C24\n"
    "mov r0, sl\n"
    "adds r0, #0x80\n"
    "ldr r0, [r0]\n"
    "str r0, [r5, #0x18]\n"
    "b .L08031C24\n"
    ".L08031C1A:\n"
    "mov r0, sl\n"
    "adds r0, #0x80\n"
    "ldr r0, [r0]\n"
    "mov r6, sl\n"
    "str r0, [r6, #0x1c]\n"
    ".L08031C24:\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r2, #0\n"
    "ldrb r1, [r0]\n"
    "adds r4, r0, #0\n"
    "cmp r1, #1\n"
    "bne .L08031C34\n"
    "movs r2, #1\n"
    ".L08031C34:\n"
    "cmp r2, #0\n"
    "bne .L08031C3A\n"
    "b .L08031F0E\n"
    ".L08031C3A:\n"
    "ldr r2, [r4, #0x14]\n"
    "adds r0, r2, #0\n"
    "cmp r3, #0xc\n"
    "beq .L08031C56\n"
    "cmp r3, #0xc\n"
    "bhi .L08031C4C\n"
    "cmp r3, #4\n"
    "beq .L08031C50\n"
    "b .L08031C5A\n"
    ".L08031C4C:\n"
    "cmp r3, #0x10\n"
    "bne .L08031C5A\n"
    ".L08031C50:\n"
    "movs r2, #0xe8\n"
    "lsls r2, r2, #0xd\n"
    "b .L08031C5A\n"
    ".L08031C56:\n"
    "movs r2, #0x84\n"
    "lsls r2, r2, #0xe\n"
    ".L08031C5A:\n"
    "cmp r2, r0\n"
    "bne .L08031C60\n"
    "b .L08031F0E\n"
    ".L08031C60:\n"
    "str r2, [r4, #0x14]\n"
    "b .L08031F0E\n"
    ".L08031C64:\n"
    "movs r1, #0\n"
    "mov r7, sl\n"
    "ldrh r0, [r7, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031C70\n"
    "movs r1, #1\n"
    ".L08031C70:\n"
    "cmp r1, #0\n"
    "bne .L08031C76\n"
    "b .L08031F0E\n"
    ".L08031C76:\n"
    "mov r0, sl\n"
    "bl func_0802A31C\n"
    ".L08031C7C:\n"
    "movs r0, #0\n"
    ".L08031C7E:\n"
    "ldr r1, [sp, #0x13c]\n"
    "strb r0, [r1]\n"
    "b .L08031F0E\n"
    ".L08031C84:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r2, r0, #0x18\n"
    "cmp r2, #0\n"
    "beq .L08031C98\n"
    "b .L08031F0E\n"
    ".L08031C98:\n"
    "movs r0, #0x30\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r0, [r3]\n"
    "movs r0, #0x1e\n"
    "strb r0, [r1]\n"
    "mov r0, sl\n"
    "adds r0, #0x88\n"
    "movs r1, #0xa8\n"
    "lsls r1, r1, #0xd\n"
    "str r2, [r0, #4]\n"
    "str r2, [r0, #8]\n"
    "str r1, [r0, #0x14]\n"
    "b .L08031F0E\n"
    ".L08031CB2:\n"
    "ldr r0, [r4]\n"
    "b .L08031D04\n"
    ".L08031CB6:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031CC8\n"
    "b .L08031F0E\n"
    ".L08031CC8:\n"
    "movs r0, #0xf\n"
    "ldr r4, [sp, #0x13c]\n"
    "strb r0, [r4]\n"
    "mov r0, sl\n"
    "bl func_0802A56C\n"
    "mov r5, sl\n"
    "ldr r0, [r5]\n"
    "ldr r1, [r0]\n"
    "movs r6, #0xa6\n"
    "lsls r6, r6, #1\n"
    "adds r1, r1, r6\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L08031D00\n"
    ".L08031CEE:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031CB2\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L08031CEE\n"
    ".L08031D00:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L08031D04:\n"
    "movs r1, #0x65\n"
    "bl func_08008B74\n"
    "b .L08031F0E\n"
    ".L08031D0C:\n"
    "movs r1, #0\n"
    "mov r7, sl\n"
    "ldrh r0, [r7, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031D18\n"
    "movs r1, #1\n"
    ".L08031D18:\n"
    "cmp r1, #0\n"
    "bne .L08031D1E\n"
    "b .L08031F0E\n"
    ".L08031D1E:\n"
    "movs r0, #0x32\n"
    "ldr r1, [sp, #0x13c]\n"
    "strb r0, [r1]\n"
    "b .L08031E26\n"
    ".L08031D26:\n"
    "ldr r0, [r4]\n"
    "b .L08031D72\n"
    ".L08031D2A:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031D3C\n"
    "b .L08031F0E\n"
    ".L08031D3C:\n"
    "movs r0, #0x33\n"
    "ldr r2, [sp, #0x13c]\n"
    "strb r0, [r2]\n"
    "mov r3, sl\n"
    "ldr r0, [r3]\n"
    "ldr r1, [r0]\n"
    "movs r4, #0xa6\n"
    "lsls r4, r4, #1\n"
    "adds r1, r1, r4\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r4, [r0]\n"
    "ldr r5, [r0, #4]\n"
    "cmp r4, r5\n"
    "beq .L08031D6E\n"
    ".L08031D5C:\n"
    "ldr r0, [r4]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031D26\n"
    "adds r4, #4\n"
    "cmp r4, r5\n"
    "bne .L08031D5C\n"
    ".L08031D6E:\n"
    "subs r0, r5, #4\n"
    "ldr r0, [r0]\n"
    ".L08031D72:\n"
    "movs r1, #0x6b\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".globl sub_08031B08\n"
    ".thumb_func\n"
    "sub_08031B08:\n"
    "bl func_08008B74\n"
    ".L08031D78:\n"
    "mov r0, sl\n"
    "bl func_0802A56C\n"
    "b .L08031F0E\n"
    ".L08031D80:\n"
    "movs r1, #0\n"
    "mov r5, sl\n"
    "ldrh r0, [r5, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031D8C\n"
    "movs r1, #1\n"
    ".L08031D8C:\n"
    "cmp r1, #0\n"
    "bne .L08031D92\n"
    "b .L08031F0E\n"
    ".L08031D92:\n"
    "movs r0, #0\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r0, [r6]\n"
    "b .L08031F0E\n"
    ".L08031D9A:\n"
    "movs r1, #0\n"
    "mov r7, sl\n"
    "ldrh r0, [r7, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031DA6\n"
    "movs r1, #1\n"
    ".L08031DA6:\n"
    "cmp r1, #0\n"
    "bne .L08031DAC\n"
    "b .L08031F0E\n"
    ".L08031DAC:\n"
    "movs r0, #0x38\n"
    "ldr r1, [sp, #0x13c]\n"
    "strb r0, [r1]\n"
    "b .L08031E26\n"
    ".L08031DB4:\n"
    "ldr r0, [r5]\n"
    "b .L08031DFE\n"
    ".L08031DB8:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031DCA\n"
    "b .L08031F0E\n"
    ".L08031DCA:\n"
    "mov r2, sl\n"
    "ldr r0, [r2]\n"
    "ldr r1, [r0]\n"
    "movs r3, #0xa6\n"
    "lsls r3, r3, #1\n"
    "adds r1, r1, r3\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r5, [r0]\n"
    "ldr r6, [r0, #4]\n"
    "mov r4, sl\n"
    "adds r4, #0x88\n"
    "cmp r5, r6\n"
    "beq .L08031DFA\n"
    ".L08031DE8:\n"
    "ldr r0, [r5]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031DB4\n"
    "adds r5, #4\n"
    "cmp r5, r6\n"
    "bne .L08031DE8\n"
    ".L08031DFA:\n"
    "subs r0, r6, #4\n"
    "ldr r0, [r0]\n"
    ".L08031DFE:\n"
    "movs r1, #0x65\n"
    "bl func_08008B74\n"
    "movs r0, #0\n"
    "strb r0, [r4]\n"
    "movs r0, #0xf\n"
    ".syntax divided\n");
asm(".syntax unified\n"
    ".globl sub_08031B9E\n"
    ".thumb_func\n"
    "sub_08031B9E:\n"
    "ldr r4, [sp, #0x13c]\n"
    "strb r0, [r4]\n"
    "b .L08031F0E\n"
    ".L08031E10:\n"
    "movs r1, #0\n"
    "mov r5, sl\n"
    "ldrh r0, [r5, #0x24]\n"
    "cmp r0, #0\n"
    "bne .L08031E1C\n"
    "movs r1, #1\n"
    ".L08031E1C:\n"
    "cmp r1, #0\n"
    "beq .L08031F0E\n"
    "movs r0, #0x39\n"
    "ldr r6, [sp, #0x13c]\n"
    "strb r0, [r6]\n"
    ".L08031E26:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "movs r0, #0x1e\n"
    "strb r0, [r1]\n"
    "b .L08031F0E\n"
    ".L08031E30:\n"
    "ldr r0, [r5]\n"
    "b .L08031E78\n"
    ".L08031E34:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L08031F0E\n"
    "mov r7, sl\n"
    "ldr r0, [r7]\n"
    "ldr r1, [r0]\n"
    "movs r2, #0xa6\n"
    "lsls r2, r2, #1\n"
    "adds r1, r1, r2\n"
    "ldr r1, [r1]\n"
    "bl _call_via_r1\n"
    "ldr r5, [r0]\n"
    "ldr r6, [r0, #4]\n"
    "mov r4, sl\n"
    "adds r4, #0x88\n"
    "cmp r5, r6\n"
    "beq .L08031E74\n"
    ".L08031E62:\n"
    "ldr r0, [r5]\n"
    "bl func_08008CD8\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031E30\n"
    "adds r5, #4\n"
    "cmp r5, r6\n"
    "bne .L08031E62\n"
    ".L08031E74:\n"
    "subs r0, r6, #4\n"
    "ldr r0, [r0]\n"
    ".L08031E78:\n"
    "movs r1, #0x66\n"
    "bl func_08008B74\n"
    "movs r0, #0\n"
    "strb r0, [r4]\n"
    "movs r0, #0x10\n"
    ".L08031E84:\n"
    "ldr r3, [sp, #0x13c]\n"
    "strb r0, [r3]\n"
    "b .L08031F0E\n"
    ".L08031E8A:\n"
    "mov r1, sl\n"
    "adds r1, #0x3d\n"
    "ldrb r0, [r1]\n"
    "subs r0, #1\n"
    "strb r0, [r1]\n"
    "lsls r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "bne .L08031F0E\n"
    "mov r0, sl\n"
    "bl func_0802ADE8\n"
    "mov r4, sl\n"
    "ldr r0, [r4, #0x14]\n"
    ".L08031EA4:\n"
    "ldr r1, [r0, #0x70]\n"
    ".L08031EA6:\n"
    "mov r0, sl\n"
    "bl _call_via_r1\n"
    "b .L08031F0E\n"
    ".L08031EAE:\n"
    "mov r0, sl\n"
    "bl func_0802AC38\n"
    "lsls r0, r0, #0x18\n"
    "lsrs r0, r0, #0x18\n"
    "cmp r0, #0\n"
    "beq .L08031F0A\n"
    "mov r0, sl\n"
    "adds r0, #0x20\n"
    "ldrb r0, [r0]\n"
    "adds r1, r0, #0\n"
    "cmp r0, #1\n"
    "beq .L08031EE8\n"
    "cmp r0, #1\n"
    "bgt .L08031ED2\n"
    "cmp r0, #0\n"
    "beq .L08031EDC\n"
    "b .L08031F0E\n"
    ".L08031ED2:\n"
    "cmp r1, #2\n"
    "beq .L08031F00\n"
    "cmp r1, #3\n"
    "beq .L08031EF2\n"
    "b .L08031F0E\n"
    ".L08031EDC:\n"
    "ldr r0, .L08031EE4 @ =0xFFFF0000\n"
    "mov r5, sl\n"
    "str r0, [r5, #0x1c]\n"
    "b .L08031F0E\n"
    ".align 2, 0\n"
    ".L08031EE4: .4byte 0xFFFF0000\n"
    ".L08031EE8:\n"
    "movs r0, #0x80\n"
    "lsls r0, r0, #9\n"
    "mov r6, sl\n"
    "str r0, [r6, #0x1c]\n"
    "b .L08031F0E\n"
    ".L08031EF2:\n"
    "ldr r0, .L08031EFC @ =0xFFFF0000\n"
    "mov r7, sl\n"
    "str r0, [r7, #0x18]\n"
    "b .L08031F0E\n"
    ".align 2, 0\n"
    ".L08031EFC: .4byte 0xFFFF0000\n"
    ".L08031F00:\n"
    "movs r0, #0x80\n"
    "lsls r0, r0, #9\n"
    "mov r1, sl\n"
    "str r0, [r1, #0x18]\n"
    "b .L08031F0E\n"
    ".L08031F0A:\n"
    "ldr r2, [sp, #0x13c]\n"
    ".L08031F0C:\n"
    "strb r0, [r2]\n"
    ".L08031F0E:\n"
    "add sp, #0x18c\n"
    "pop {r3, r4, r5}\n"
    "mov r8, r3\n"
    "mov sb, r4\n"
    "mov sl, r5\n"
    "pop {r4, r5, r6, r7}\n"
    "pop {r0}\n"
    "bx r0\n"
    ".align 2, 0\n"
    ".L08031F20:\n"
    ".byte 0x02, 0x49, 0x40, 0x18, 0x01, 0x21, 0x01, 0x70, 0x70, 0x47, 0x00, 0x00, 0x81, 0x02, 0x00, 0x00\n"
    ".byte 0x30, 0xB5, 0x05, 0x1C, 0x0C, 0x1C, 0x28, 0x68, 0x00, 0x68, 0x01, 0x68, 0x89, 0x6E, 0xA1, 0xF0\n"
    ".byte 0xF9, 0xF9, 0x01, 0x1C, 0x28, 0x1C, 0xB4, 0x30, 0x22, 0x1C, 0x2C, 0xF0, 0x59, 0xFC, 0x28, 0x1C\n"
    ".byte 0xC8, 0x30, 0x00, 0x22, 0x01, 0x21, 0x01, 0x70, 0x02, 0x30, 0x02, 0x70, 0x01, 0x30, 0x01, 0x70\n"
    ".byte 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00, 0x30, 0xB5, 0x05, 0x1C, 0x0C, 0x1C, 0x28, 0x68\n"
    ".byte 0x00, 0x68, 0x01, 0x68, 0x49, 0x6E, 0xA1, 0xF0, 0xDD, 0xF9, 0x01, 0x1C, 0x28, 0x1C, 0xB4, 0x30\n"
    ".byte 0x22, 0x1C, 0x2C, 0xF0, 0x3D, 0xFC, 0x28, 0x1C, 0xC8, 0x30, 0x00, 0x22, 0x01, 0x21, 0x01, 0x70\n"
    ".byte 0x02, 0x30, 0x02, 0x70, 0x01, 0x30, 0x01, 0x70, 0x30, 0xBC, 0x01, 0xBC, 0x00, 0x47, 0x00, 0x00\n"
    ".byte 0x00, 0xB5, 0x02, 0x1C, 0xB2, 0x30, 0x03, 0x78, 0x00, 0x21, 0x18, 0x1C, 0x2B, 0x38, 0x1A, 0x28\n"
    ".byte 0x00, 0xD8, 0x01, 0x21, 0x00, 0x29, 0x01, 0xD1, 0x00, 0x20, 0x05, 0xE0, 0x10, 0x68, 0x01, 0x68\n"
    ".byte 0x0A, 0x6C, 0x19, 0x1C, 0xA1, 0xF0, 0xB8, 0xF9, 0x02, 0xBC, 0x08, 0x47, 0x00, 0xB5, 0x00, 0x20\n"
    ".byte 0x2B, 0x39, 0x1A, 0x29, 0x00, 0xD8, 0x01, 0x20, 0x02, 0xBC, 0x08, 0x47, 0x00, 0xB5, 0x01, 0x2A\n"
    ".byte 0x0C, 0xD0, 0x01, 0x2A, 0x02, 0xDC, 0x00, 0x2A, 0x03, 0xD0, 0x11, 0xE0, 0x02, 0x2A, 0x0C, 0xD0\n"
    ".byte 0x0E, 0xE0, 0x0A, 0x68, 0x48, 0x68, 0x08, 0x60, 0x4A, 0x60, 0x09, 0xE0, 0x0A, 0x68, 0x48, 0x68\n"
    ".byte 0x40, 0x42, 0x08, 0x60, 0x50, 0x42, 0x48, 0x60, 0x02, 0xE0, 0x08, 0x68, 0x40, 0x42, 0x08, 0x60\n"
    ".byte 0x01, 0xBC, 0x00, 0x47, 0x88, 0x30, 0x70, 0x47, 0xC2, 0x30, 0x00, 0x78, 0x70, 0x47, 0x00, 0x00\n"
    ".byte 0xC2, 0x30, 0x01, 0x70, 0x70, 0x47, 0x00, 0x00, 0x60, 0x30, 0x70, 0x47, 0xC1, 0x30, 0x00, 0x78\n"
    ".byte 0x70, 0x47, 0x00, 0x00, 0xB0, 0x30, 0x00, 0x78, 0x70, 0x47, 0x00, 0x00, 0xAC, 0x30, 0x00, 0x68\n"
    ".byte 0x70, 0x47, 0x00, 0x00, 0xA8, 0x30, 0x00, 0x68, 0x70, 0x47, 0x00, 0x00, 0xB1, 0x30, 0x00, 0x78\n"
    ".byte 0x70, 0x47, 0x00, 0x00, 0x7A, 0x30, 0x00, 0x78, 0x70, 0x47, 0x00, 0x00\n"
    ".syntax divided\n");
// 0x0803205C（object 0x11FFC，24 字节）
EC SECTION(".text") u32 func_08031DF0(void * self)
{
    u32 result = 0;
    u8 v = *(u8 *)((char *)self + 0x3C);

    if (v == 7 || v == 0x2D)
        result = 1;

    return result;
}

// 0x08032074..0x08032090（object 0x12014，28 字节）：两个无名小函数，冻结
asm(".syntax unified\n"
    ".align 2, 0\n"
    ".L08032074:\n"
    ".byte 0xC0, 0x30, 0x00, 0x78, 0x70, 0x47, 0x00, 0x00\n"
    ".L0803207C:\n"
    ".byte 0xCB, 0x1F, 0x03, 0x80, 0x13, 0x1C, 0x09, 0x3B, 0x43, 0x80, 0x07, 0x31\n"
    ".byte 0x81, 0x80, 0x05, 0x32, 0xC2, 0x80, 0x70, 0x47\n"
    ".syntax divided\n");

// 0x08031E24 (0x4C) —— 逐字节 MATCH（除函数尾部 2 字节 00 00 对齐填充）
//
// 证据文件：../hits/hit_08031E24.cc
//
// 汇编骨架：
//   s = self->unk_00->unk_0C(self, arg);      // 8 字节结构体返回，_call_via_r3
//   t = s.ptr ? s.unk_04 : 0;  n = t;         // ★ 先 temp 再赋给 n 是关键
//   for (i=0; i<n; i++) sum += p[i].unk_02;


struct UnkRet
{
    /* +00 */ void * ptr;
    /* +04 */ u16 unk_04;
    /* +06 */ u16 unk_06;
};

struct UnkElem
{
    /* +00 */ u16 unk_00;
    /* +02 */ u16 unk_02;
};

struct UnkVisitor
{
    STRUCT_PAD(0x00, 0x0C);
    /* +0C */ UnkRet (*unk_0C)(void * self, u32 arg);
};

struct Unk_08031E24
{
    /* +00 */ UnkVisitor * unk_00;
};

EC SECTION(".text") u32 func_08031E24(Unk_08031E24 * self, u32 arg)
{
    UnkRet s;
    s = self->unk_00->unk_0C(self, arg);

    UnkRet & r = s;

    u32 sum = 0;
    u32 i = 0;
    u32 t = r.ptr ? r.unk_04 : 0;
    u32 n = t;
    UnkElem * p = (UnkElem *)r.ptr;

    while (i < n)
    {
        sum += p[i].unk_02;
        i++;
    }

    return sum;
}


// ---------------------------------------------------------------------------
// 0x08021C74..0x08023DF4（object 0x1E80..0x4000，8576 字节）
//
// 0x08021EE0..0x0802409C 之间的无名/半命名函数群：含 Horse 版本的状态机（func_08021C74/08021F3C/08021F88/08021FAC）、func_08021DDC/080220D4（动画刷新）、func_08021F84 起的若干辅助函数。这一段里多数函数会调用**更高地址**的同对象函数（前向 bl），在 C++ 里会留下重定位占位、无法逐字节匹配，所以整体冻结。


// ---------------------------------------------------------------------------
// 0x08023DF4..0x08025DF4（object 0x4000..0x6000，8192 字节）
//
// 0x0802409C..0x0802609C：实体更新/绘制例程群，包含 func_08023DB4、func_08023E50、func_08024A64、func_08024DFC 等。多数含前向调用，整体冻结。


// ---------------------------------------------------------------------------
// 0x08025DF4..0x08027DF4（object 0x6000..0x8000，8192 字节）
//
// 0x0802609C..0x0802809C：继续无名代码（大块的 1,200~1,300 字节例程，如 func_080260E0/08026830/08026D14/0802720C/0802771C），冻结。


// ---------------------------------------------------------------------------
// 0x08027DF4..0x08029DF4（object 0x8000..0xA000，8192 字节）
//
// 0x0802809C..0x0802A09C：含 func_08027990(2632)、func_080283D8、func_080288E4、func_08028E68 等，冻结。


// ---------------------------------------------------------------------------
// 0x08029DF4..0x0802BDF4（object 0xA000..0xC000，8192 字节）
//
// 0x0802A09C..0x0802C09C：含 func_0802A194/0802A588/0802A7E0/0802AA84/0802AC2C/0802AEA4/0802B054/0802B260/0802B46C 等实体辅助例程，冻结。


// ---------------------------------------------------------------------------
// 0x0802BDF4..0x0802DDF4（object 0xC000..0xE000，8192 字节）
//
// 0x0802C09C..0x0802E09C：含 func_0802BBFC/0802BFE4/0802C2E0(1408)/0802C984/0802CDCC/0802D158/0802D59C 等，冻结。


// ---------------------------------------------------------------------------
// 0x0802DDF4..0x0802FDF4（object 0xE000..0x10000，8192 字节）
//
// 0x0802E09C..0x0803009C：含 func_0802DE90(2820)、func_0802E994、func_0802EE80(2832)，冻结。


// ---------------------------------------------------------------------------
// 0x0802FDF4..0x08031E70（object 0x10000..0x1207C，8316 字节）
//
// 0x0803009C..0x08032070：结尾的 sub_0802F990(4622)、sub_08030B9E(2852)、sub_080316C2、sub_080317F2、sub_08031B08、sub_08031B9E 等无符号大例程，冻结。

