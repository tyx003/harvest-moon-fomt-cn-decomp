#include "prelude.h"

// RoamingNpcActor_Construct
#define RoamingNpcActor_Construct func_08036D9C


EC void * func_08031E70(void * self, void * game_object, void * location, u32 a2,
                      u32 a3);

// 0x08036D9C: constructor of a direct AActorEntity subclass.
EC void * RoamingNpcActor_Construct(void * self, void * game_object, void * actor, u32 arg,
                        u32 unk_3C)
{
    func_08031E70(self, game_object, actor, 2, arg);

    *(void **)((char *)self + 0x14) = (void *)0x080E6768;
    *(void **)((char *)self + 0x30) = actor;

    u16 * p = (u16 *)((char *)self + 0x34);
    p[0] = 0;
    p[1] = 0;
    p[2] = 0;
    p[3] = 0;
    *(u16 *)((char *)self + 0x3C) = unk_3C;
    *(u16 *)((char *)self + 0x3E) = 0;
    u8 * q = (u8 *)p + 12;
    *q = 1;

    return self;
}

// RoamingNpcActor_Destroy
#define RoamingNpcActor_Destroy func_08036DDC


#include "entity_actor.hh"
#include "unknown_types.hh"

// 0x08036DDC: deleting destructor (derived vtable, location write-back, base
// vtable, release the +0x10 smart pointer, then optional operator delete).
EC void RoamingNpcActor_Destroy(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E6768;

    AActorEntity * e = (AActorEntity *)self;
    Actor * actor = (Actor *)*(void **)((char *)self + 0x30);
    actor->location = e->GetLocation();

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}

// RoamingNpcActor_MotionAndPlayback
#define RoamingNpcActor_SetRoamingSpeed func_08036E2C
#define RoamingNpcActor_IsVisualAnimationComplete func_08036E6C


// CN 0x08036E2C（128 字节）——一个切片里两个函数：
//   0x08036E2C  62 字节  按方向（+0x20 的 u8）把速度拆成 (dx, dy) 存到 +0x18/+0x1C
//   （2 字节 .align 填充 00 00）
//   0x08036E6C  62 字节  一个"能不能通行"的谓词，返回 bool
//   （2 字节 .align 填充 00 00）
//
// 技巧记录：
//   * 0x20 的 u8 必须先落到局部量 `dir`，switch 才会生成
//     `adds r2, r0, #0` 这份副本（比较树后半段用 r2 而不是 r0）。
//   * `i32 dx = 0; i32 dy = 0;` 一定要写在 `u8 dir = ...` 之前，
//     否则两条 `movs r4/r5, #0` 会排到 ldrb 之后。
//   * 0x08036E6C 的 `return true` 写在 if 块**之后**（而不是提前 return），
//     gcc 才会把 `movs r0, #1` 排到函数尾部共用。

struct Unk_08036E2C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * unk_10;
    STRUCT_PAD(0x14, 0x18);
    /* +18 */ i32 unk_18;
    /* +1C */ i32 unk_1C;
    /* +20 */ u8 unk_20;
};

EC bool func_0805E5D8(void * obj);

EC void RoamingNpcActor_SetRoamingSpeed(Unk_08036E2C * self, i32 v)
{
    i32 dx = 0;
    i32 dy = 0;
    u8 dir = self->unk_20;

    switch (dir)
    {
    case 0:
        dy = v;
        break;

    case 1:
        dy = -v;
        break;

    case 2:
        dx = -v;
        break;

    case 3:
        dx = v;
        break;
    }

    self->unk_18 = dx;
    self->unk_1C = dy;
}

EC bool RoamingNpcActor_IsVisualAnimationComplete(Unk_08036E2C * self)
{
    u8 * p = (u8 *)self->unk_10;

    if (p != 0)
    {
        bool result = false;
        u8 * q = p + 48;

        bool cond = *(u16 *)(q + 14) != 0 && *(i16 *)(q + 16) != 0;

        if (!cond || (u8)func_0805E5D8(q) != 0)
            result = true;

        return result;
    }

    return true;
}

// RoamingNpcActor_ApplyRoamingMovement
#define RoamingNpcActor_ApplyRoamingMovement func_08036EAC


// CN 0x08036EAC（300 字节）——把「位置 + 尺寸」（16.16 定点）算成另一角，再按
// 传入对象给出的四个边界做一次夹紧，最后写回 +0x08/+0x0C。
//
// 结构：
//   x1 = self->+08; y1 = self->+0C; x2 = x1 + self->+18; y2 = y1 + self->+1C;
//   sx = x1 >> 16; sy = y1 >> 16; dy = (y2 >> 16) - sy; dx = (x2 >> 16) - sx;
//   dy > 0 且 dy > G0(arg) → y2 = (sy + G0(arg)) << 16
//   dy < 0 且 dy < G1(arg) → y2 = (sy + G1(arg)) << 16
//   dx < 0 且 dx < G2(arg) → x2 = (sx + G2(arg)) << 16
//   dx > 0 且 dx > G3(arg) → x2 = (sx + G3(arg)) << 16
//
// 技巧：
//   * G0..G3 是「读一次 → 超过阈值就先调用刷新函数 → 再读一次」的内联 getter；
//     写成 `i32 a = p->x; if (a > p->lim) { f(p); return p->x; } return a;`
//     才会出现 `ldr r1,[r4,#n]; ldr r0,[r4,#28]; cmp/cmn; ...; bl`。
//   * 阈值 0x080AB308 / 0x080AB380 两处的判断是 `a < -lim`（生成 `cmn`），
//     写成 `a + lim < 0` 会变成 `adds; cmp`，差 2 字节。
//   * dy 必须先于 dx 计算（源码里 dy 的声明在前），否则前 0x34 字节的调度不同。

struct Unk_08036EAC
{
    STRUCT_PAD(0x00, 0x08);
    /* +08 */ i32 unk_08;
    /* +0C */ i32 unk_0C;
    STRUCT_PAD(0x10, 0x18);
    /* +18 */ i32 unk_18;
    /* +1C */ i32 unk_1C;
};

struct Arg_08036EAC
{
    /* +00 */ i32 unk_00;
    /* +04 */ i32 unk_04;
    /* +08 */ i32 unk_08;
    /* +0C */ i32 unk_0C;
    STRUCT_PAD(0x10, 0x28);
    /* +28 */ i32 unk_28;
};

EC void func_080AB294(Arg_08036EAC * p);
EC void func_080AB308(Arg_08036EAC * p);
EC void func_080AB380(Arg_08036EAC * p);
EC void func_080AB3FC(Arg_08036EAC * p);

static inline i32 G0(Arg_08036EAC * p)
{
    i32 a = p->unk_00;
    if (a > p->unk_28)
    {
        func_080AB294(p);
        return p->unk_00;
    }
    return a;
}

static inline i32 G1(Arg_08036EAC * p)
{
    i32 a = p->unk_04;
    if (a < -p->unk_28)
    {
        func_080AB308(p);
        return p->unk_04;
    }
    return a;
}

static inline i32 G2(Arg_08036EAC * p)
{
    i32 a = p->unk_08;
    if (a < -p->unk_28)
    {
        func_080AB380(p);
        return p->unk_08;
    }
    return a;
}

static inline i32 G3(Arg_08036EAC * p)
{
    i32 a = p->unk_0C;
    if (a > p->unk_28)
    {
        func_080AB3FC(p);
        return p->unk_0C;
    }
    return a;
}

EC void RoamingNpcActor_ApplyRoamingMovement(Unk_08036EAC * self, Arg_08036EAC * arg)
{
    i32 x1 = self->unk_08;
    i32 y1 = self->unk_0C;
    i32 x2 = x1 + self->unk_18;
    i32 y2 = y1 + self->unk_1C;

    i32 sx = x1 >> 16;
    i32 sy = y1 >> 16;

    i32 dy = (y2 >> 16) - sy;
    i32 dx = (x2 >> 16) - sx;

    if (dy > 0)
    {
        if (dy > G0(arg))
            y2 = (sy + G0(arg)) << 16;
    }

    if (dy < 0)
    {
        if (dy < G1(arg))
            y2 = (sy + G1(arg)) << 16;
    }

    if (dx < 0)
    {
        if (dx < G2(arg))
            x2 = (sx + G2(arg)) << 16;
    }

    if (dx > 0)
    {
        if (dx > G3(arg))
            x2 = (sx + G3(arg)) << 16;
    }

    self->unk_08 = x2;
    self->unk_0C = y2;
}

// RoamingNpcActor_MovementBounds
#define RoamingNpcActor_SetAvoidanceBox func_08036FD8
#define RoamingNpcActor_ClearAvoidanceBox func_08036FE4

#include "unknown_types.hh"

// CN 0x08036FD8（40 字节）——一个切片里两个函数：
//   0x08036FD8  10 字节  把一个 8 字节对拷进 self->+0x34/+0x38
//   （2 字节 .align 填充 00 00）
//   0x08036FE4  28 字节  把清零的 Box 写进 self->+0x34
// 两段都只是「8 字节整体赋值」，所以是 ldr/ldr/str/str 而不是 4 个 strh。

struct Pair_08036FD8
{
    /* +00 */ u32 unk_00;
    /* +04 */ u32 unk_04;
};

EC void RoamingNpcActor_SetAvoidanceBox(void * self, Pair_08036FD8 const * src)
{
    *(Pair_08036FD8 *)((u8 *)self + 52) = *src;
}

EC void RoamingNpcActor_ClearAvoidanceBox(void * self)
{
    // Box(0, 0) 会先在本函数栈上建一个 8 字节临时量（4 个 strh 0），
    // 再整体拷到目标位置；写成 Box(0,0,0,0) 结果一样。
    *(Box *)((u8 *)self + 52) = Box(0, 0);
}

// RoamingNpcActor_Update
#define RoamingNpcActor_Update func_08037000

typedef struct { i32 a, b, c; } Triple;
typedef struct { i32 x, y; } Point;
typedef struct {
    i32 down, up, left, right, flags;
    Triple map;
    Point rect;
    i32 limit, extraX, extraY;
} Bounds;
typedef struct Cam {
    void **root;
    u16 id, pad;
    i32 x, y;
    void *owned;
    void **vt;
    i32 dx, dy;
    i32 z;
    u16 timer, reload;
    u8 gap[12];
    i16 rect[4];
    u16 h, count;
} Cam;
#define sub_080D395C(a,f) ((i32 (*)(void *))(f))(a)
#define sub_080D3960(a,b,f) ((void *(*)(void *,i32))(f))(a,b)
#define sub_080D3964(a,b,c,f) ((void (*)(void *,void *,i32))(f))(a,b,c)
extern "C" void sub_080ABAC0(void *,void *,i32);
extern "C" void sub_080AB978(void *); extern "C" void sub_080AB9F4(void *);
extern "C" void sub_080AB900(void *); extern "C" void sub_080AB88C(void *);
extern "C" void sub_0803712C(void *,void *);
static inline i32 left(Bounds *bounds) { i32 value, result; value=bounds->left; if(value < -bounds->limit){sub_080AB978(bounds);result=bounds->left;}else result=value;return result;}
static inline i32 right(Bounds *bounds) { i32 value, result; value=bounds->right; if(value > bounds->limit){sub_080AB9F4(bounds);result=bounds->right;}else result=value;return result;}
static inline i32 up(Bounds *bounds) { i32 value, result; value=bounds->up; if(value < -bounds->limit){sub_080AB900(bounds);result=bounds->up;}else result=value;return result;}
static inline i32 down(Bounds *bounds) { i32 value, result; value=bounds->down; if(value > bounds->limit){sub_080AB88C(bounds);result=bounds->down;}else result=value;return result;}
static inline void initBounds(Bounds *bounds, Triple *map, Point *rect, i32 limit, i32 zero) {bounds->down=limit+1;bounds->up=-limit-1;bounds->left=-limit-1;bounds->right=limit+1;bounds->map=*map;bounds->rect=*rect;bounds->limit=limit;bounds->extraX=zero;bounds->extraY=zero;}

/* Update camera movement against map and object bounds, then tick its timer. */
extern "C" void RoamingNpcActor_Update(Cam *camera) {
    void **root; Cam *other; u32 id; i32 dx,dy; u32 count; i16 *rect;
    root=camera->root; id=camera->id;
    if(sub_080D395C(root,(*(void ***)root)[5])==id){
        Triple map=((Triple (*)(void *,i32))(*(void ***)root)[13])(root,id); Bounds bounds; Point position,copy;
        ((void (*)(Point *,Cam *))camera->vt[3])(&position,camera); copy=position;
        initBounds(&bounds,&map,&copy,32,0);
        other=(Cam *)sub_080D3960(camera->root,0,(*(void ***)camera->root)[16]);
        if(other != 0 && other->id==id){Point otherRect=((Point (*)(Cam *))other->vt[3])(other);sub_080ABAC0(&bounds,&otherRect,0);}
        other=(Cam *)sub_080D3960(camera->root,74,(*(void ***)camera->root)[16]);
        if(other && other->id==id){Point otherRect=((Point (*)(Cam *))other->vt[3])(other);sub_080ABAC0(&bounds,&otherRect,0);}
        rect=camera->rect;
        if(rect[2]-rect[0]>0 && rect[3]-rect[1]>0)sub_080ABAC0(&bounds,rect,0);
        count=camera->count;
        if(count){dx=camera->dx;dy=camera->dy;
            if((dx<0 && left(&bounds)>=0)||(dx>0 && right(&bounds)<=0)||(dy<0 && up(&bounds)>=0)||(dy>0 && down(&bounds)<=0))count=0;else count--;
        }else count=sub_080D395C(camera,camera->vt[16]);
        camera->count=count;sub_0803712C(camera,&bounds);
    }
    if(camera->timer)camera->timer--;else camera->timer=camera->reload;
    if(camera->owned)sub_080D395C(camera->owned,(*(void ***)((u8 *)camera->owned+4))[3]);
}

// RoamingNpcActor_GetField3C
#define RoamingNpcActor_GetField3C func_080371C4


// 0x080371C4 (4 bytes)
// getter: u16 field at self+0x3C.
EC u16 RoamingNpcActor_GetField3C(void * self)
{
    return *(u16 *)((char *)self + 60);
}

// RoamingNpcActor_ResetMotionCountdown
#define RoamingNpcActor_ResetMotionCountdown func_080371C8


// 0x080371C8 (40 bytes: 38 + 2 alignment)
EC void vfunc_10__7AEntity(void * self);

EC void RoamingNpcActor_ResetMotionCountdown(void * self)
{
    if (*(u8 *)((char *)self + 64) == 0)
        (*(void (**)(void *))(*(u32 *)((char *)self + 20) + 60))(self);

    *(u16 *)((char *)self + 62) = 0;

    vfunc_10__7AEntity(self);
}

// RoamingNpcActor_ClearFlag40AfterBaseHook
#define RoamingNpcActor_ClearFlag40AfterBaseHook func_080371F0


// 0x080371F0 (20 bytes)
EC void vfunc_14__7AEntity(void * self);

EC void RoamingNpcActor_ClearFlag40AfterBaseHook(void * self)
{
    vfunc_14__7AEntity(self);

    *(u8 *)((char *)self + 64) = 0;
}

// RoamingNpcActor_GetBox
#define RoamingNpcActor_GetBox func_08037204


// CN 0x08037204（34 字节 + 2 字节对齐填充）——「从源对象算出命中框」。
//
// 返回一个 8 字节的矩形（x1, y1, x2, y2 各 i16）。agbcc 对 8 字节结构体返回值
// 走隐藏指针（r0 = 返回槽），所以正文直接往 [r0+0..6] 写；也正因为 r0/r1 在
// 尾声都算活，尾声是 `pop {r4}; pop {r2}; bx r2`（不是常见的 pop {r0}/{r1}）。
// 同型函数在 ROM 里还有 0x08037C64 / 0x080380E0，那两处源码已确认是返回 Box。
//
// 源矩形中心在 +0x0A / +0x0E（有符号 16 位），偏移量全是常数，所以：
//   movs r3,#10; ldrsh r2,[r1,r3]; movs r4,#14; ldrsh r3,[r1,r4]
// 注意 i16 字段必须先用 i32 承接，否则 gcc 会退化成 ldrh + lsls/asrs。

struct Unk_08037204
{
    STRUCT_PAD(0x00, 0x0A);
    /* +0A */ i16 unk_0A;
    STRUCT_PAD(0x0C, 0x0E);
    /* +0E */ i16 unk_0E;
};

struct Box_08037204
{
    Box_08037204() {}

    // 赋值写在函数体里（不是成员初始化表），gcc 才会边算边写回返回槽。
    Box_08037204(Unk_08037204 const & src)
    {
        i32 x = src.unk_0A;
        i32 y = src.unk_0E;

        x1 = x - 7;
        y1 = y - 9;
        x2 = x + 7;
        y2 = y + 5;
    }

    /* +00 */ i16 x1, y1;
    /* +04 */ i16 x2, y2;
};

EC Box_08037204 RoamingNpcActor_GetBox(Unk_08037204 const & src)
{
    return Box_08037204(src);
}

