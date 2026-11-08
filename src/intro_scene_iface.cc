#define SMART_PTR_AUTO_PTR_REF

#include "prelude.h"
#include "scene.hh"

// ===========================================================================
// intro_scene 的场景类（接口三件套）
//
//   0x08003718  IntroScene_Create      36 B   工厂：设虚表 + 构造上下文
//   0x0800373C  IntroScene_Destructor  48 B   虚表槽 +8；释放 ctx，再调基类析构
//   0x0800376C  IntroScene_Run         58 B   虚表槽 +0xC；返回 SmartPtr（+2 B 对齐填充）
//
// 对象布局：{ void *vtable; void *ctx; }，8 字节；ctx 是 new(0x6D34) 的 27,444 字节上下文。
//
// ⚠ 虚表 0x080E4E58 是 ROM 里的数据，不能由编译器生成 —— 所以这里三个函数都是
//   **普通函数**，虚表指针靠手工 `self->vtable = 0x080E4E58;` 写入。
//   写 virtual 成员会让 agbcc 发出 `__vt_` 符号，字节立刻就不对了。
//   符号名用 asm() 标签保留 func_08003xxx，供 src/main.cc 的 AgbMain 继续调用。
//
// 虚表 0x080E4E58：
//   [0] 0x00000000
//   [1] 0x00000000
//   [2] 0x0800373D   → IntroScene_Destructor（槽位 +8）
//   [3] 0x0800376D   → IntroScene_Run       （槽位 +0xC）
// ===========================================================================

// 场景对象。vtable 必须在 +0（Run 里释放 AUnk_0800080C 时读的是 +0；
// 而 ctx 自己的 vptr 在 +4 —— 见 IntroScene_Destructor 的注释）。
struct IntroScene
{
    /* +00 */ u32 vtable;
    /* +04 */ void * ctx;
};

// 依赖的外部符号（都还在 asm 里，按实际签名声明）
EC void * __builtin_new(u32 size);                  // 0x080005D4  operator new
EC void * func_08000914(void * mem);                // 0x08000914  ctx 构造函数，返回 ctx
EC void func_080007EC(void * self, u32 flags);      // 0x080007EC  AScene 的 deleting destructor
EC SmartPtr<AUnk_0800080C> func_08000D64(void * ctx); // 0x08000D64  每帧步进（返回 BLKmode）

EC void * IntroScene_Create(void * mem) asm("func_08003718");
EC void IntroScene_Destructor(IntroScene * self, u32 flags) asm("func_0800373C");
EC SmartPtr<AUnk_0800080C> IntroScene_Run(IntroScene * self) asm("func_0800376C");

// ---------------------------------------------------------------------------
// 0x08003718  IntroScene_Create
//
//   push {r4, lr}
//   self = mem; self->vtable = 0x080E4E58;
//   self->ctx = func_08000914(__builtin_new(0x6D34));
//   return self;
//
// 注意顺序：先写虚表，再 new + 构造，最后才把 ctx 落到 +4（ROM 就是这个顺序）。
// ---------------------------------------------------------------------------
void * IntroScene_Create(void * mem)
{
    IntroScene * self = (IntroScene *)mem;

    self->vtable = 0x080E4E58;
    self->ctx = func_08000914(__builtin_new(0x6D34));

    return self;
}

// ---------------------------------------------------------------------------
// 0x0800373C  IntroScene_Destructor（虚表槽 +8，flags 由 C++ ABI 传入）
//
//   self->vtable = 0x080E4E58;
//   if (self->ctx) ((void (*)(void *, u32))ctx->vptr[2])(ctx, 3);   // delete 语义
//   func_080007EC(self, flags);                                     // 基类 deleting dtor
//
// ctx 的类型是 `{ u32 unk_0; vptr; ... }` —— 它的虚表指针在 **+4** 而不是 +0
// （func_08000914 里就是 `str r0, [r5, #4]`，r0 = 0x080E4E4C），
// 所以这里必须按 `*(u32 *)((u8 *)ctx + 4)` 取虚表；照 `delete ctx` 那样写
// （`*(u32 *)ctx`）会读错槽位。
//
// 尾部的 `movs r1, #3` + `bl _call_via_r2` 是 agbcc 对「经函数指针的间接调用」
// 的标准形态，和 src/main.cc 里手工取虚表调用的写法一致。
// ---------------------------------------------------------------------------
void IntroScene_Destructor(IntroScene * self, u32 flags)
{
    self->vtable = 0x080E4E58;

    if (self->ctx != 0)
    {
        // ctx 的虚表在 +4，槽位 +8 = 释放函数（delete 标志 3）
        ((void (*)(void *, u32)) * (void **)(*(u32 *)((u8 *)self->ctx + 4) + 8))(self->ctx, 3);
    }

    func_080007EC(self, flags);
}

// ---------------------------------------------------------------------------
// 0x0800376C  IntroScene_Run（虚表槽 +0xC）
//
//   return func_08000D64(self->ctx);
//
// 返回 SmartPtr<AUnk_0800080C>（有非平凡析构 ⇒ BLKmode 隐式返回槽，r0=ret / r1=this）。
// `return f();` 的右值要走 SGI auto_ptr_ref 转换（SMART_PTR_AUTO_PTR_REF），
// 于是栈上会出现：
//   sp+0  临时 SmartPtr（func_08000D64 的返回槽）
//   sp+4  auto_ptr_ref{ owner = &tmp; ptr = tmp }  ← 8 字节，只写不读
// 接着 auto_ptr_ref 构造器把 tmp 归零、把指针交给返回槽；
// 最后 tmp 的析构器照例检查一次空指针（此时必然是 0，所以那段释放是死代码，
// 但 ROM 里确实存在，不能省）。与 src/scene_main.cc 的机制完全相同。
// ---------------------------------------------------------------------------
SmartPtr<AUnk_0800080C> IntroScene_Run(IntroScene * self)
{
    return func_08000D64(self->ctx);
}
