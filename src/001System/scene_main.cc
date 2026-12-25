#define SMART_PTR_AUTO_PTR_REF

#include "scene.hh"

// 反编译自 asm/scene.s（0x0800082C..0x08000914，232 字节）
// 场景主循环。
//
// 形参按值传 SmartPtr<AScene>：调用方传的是一块临时对象的地址（r0），
// 函数结尾要析构它 —— 这就是 ROM 末尾那段 delete 的来源。
//
// `SmartPtr<X> y = f();` 这种从右值 copy-init 的写法，必须靠
// SMART_PTR_AUTO_PTR_REF 打开的 auto_ptr_ref 转换才编得过；
// 而且它产生的 2 字临时对象正是 ROM 栈帧里那两个只写不读的 8 字节快照。
void SceneMain(SmartPtr<AScene> scene_ptr)
{
    if (scene_ptr.Get() == nullptr)
        return;

    while (scene_ptr.Get() != nullptr)
    {
        SmartPtr<AUnk_0800080C> cmd = scene_ptr->Run();
        scene_ptr = nullptr;

        if (cmd.Get() == nullptr)
            break;

        SmartPtr<AScene> next = cmd->vfunc_0C();

        scene_ptr = next.Move();
    }
}
