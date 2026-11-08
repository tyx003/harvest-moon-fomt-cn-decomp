// 立绘 / 窗口类 —— 公有 API thunk 组 B (0x08050BE8-0x08050C24)
// 每个函数 12 字节: push {lr}; ldr r0,[r0]; bl <impl>; pop {r0}; bx r0

struct WindowImpl;

extern "C" void func_080508C8(WindowImpl* self);   // 0x080508C8
extern "C" void func_080508DC(WindowImpl* self);   // 0x080508DC
extern "C" void func_080509A4(WindowImpl* self);   // 0x080509A4
extern "C" void func_080509B8(WindowImpl* self);   // 0x080509B8
extern "C" void func_080509F0(WindowImpl* self);   // 0x080509F0

struct Window
{
    WindowImpl* impl;

    void ApiSetSpriteLite();
    void ApiApplySprite();
    void ApiStep1();
    void ApiStep2();
    void ApiStep3();
};

void Window::ApiSetSpriteLite() { func_080508C8(impl); }
void Window::ApiApplySprite()   { func_080508DC(impl); }
void Window::ApiStep1()         { func_080509A4(impl); }
void Window::ApiStep2()         { func_080509B8(impl); }
void Window::ApiStep3()         { func_080509F0(impl); }
