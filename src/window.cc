// 立绘 / 窗口类（逐步反编译中）
// 任务 001: 0x0804F530-0x08050C60
//
// 这是 C++ 句柄类：this 指向 4 字节句柄，[this] 才是实现对象。
// 目前只反编译了 0x08050BDC = Window::SetSprite(int)

struct WindowImpl;

// 0x08050864 的实现目前还在填充段里（符号名 func_08050AD8）
extern "C" void func_08050AD8(WindowImpl* self, int id);

struct Window
{
    WindowImpl* impl;

    void SetSprite(int id);
};

void Window::SetSprite(int id)
{
    func_08050AD8(impl, id);
}
