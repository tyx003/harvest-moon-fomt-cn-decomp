#include "prelude.h"

extern void *D_0300040C;
extern void func_0803F4EC(void *);
extern void func_080D76F4(void *);

void func_080129D4(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    func_0803F4EC((u8 *)D_0300040C + 8);
    func_080D76F4(p);
}
