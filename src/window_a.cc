// 立绘 / 窗口类 —— 公有 API thunk 组 A (0x08050AE8-0x08050B18)
// 每个函数 12 字节: push {lr}; ldr r0,[r0]; bl <impl>; pop {r0}; bx r0

struct WindowImpl;

extern "C" void func_0805039C(WindowImpl* self);   // 0x08050128 WindowReset
extern "C" void func_080503E4(WindowImpl* self);   // 0x08050170 WindowOpen
extern "C" void func_080503FC(WindowImpl* self);   // 0x08050188 WindowSuspend
extern "C" void func_08050410(WindowImpl* self);   // 0x0805019C WindowResume

struct Window
{
    WindowImpl* impl;

    void ApiReset();
    void ApiOpen();
    void ApiSuspend();
    void ApiResume();
};

void Window::ApiReset()   { func_0805039C(impl); }
void Window::ApiOpen()    { func_080503E4(impl); }
void Window::ApiSuspend() { func_080503FC(impl); }
void Window::ApiResume()  { func_08050410(impl); }
