// 立绘 / 窗口类 —— 公有 API thunk 组 A (0x08050AE8-0x08050B18)
// 每个函数 12 字节: push {lr}; ldr r0,[r0]; bl <impl>; pop {r0}; bx r0

struct WindowImpl;

extern "C" void func_08050128(WindowImpl* self);   // 0x08050128 WindowReset
extern "C" void func_08050170(WindowImpl* self);   // 0x08050170 WindowOpen
extern "C" void func_08050188(WindowImpl* self);   // 0x08050188 WindowSuspend
extern "C" void func_0805019C(WindowImpl* self);   // 0x0805019C WindowResume

struct Window
{
    WindowImpl* impl;

    void ApiReset();
    void ApiOpen();
    void ApiSuspend();
    void ApiResume();
};

void Window::ApiReset()   { func_08050128(impl); }
void Window::ApiOpen()    { func_08050170(impl); }
void Window::ApiSuspend() { func_08050188(impl); }
void Window::ApiResume()  { func_0805019C(impl); }
