// 按美版 src/sub_080ADC60.cpp 移植；符号按 CN ROM 真值改写：
//   sub_080005E8 (operator new 桩) -> func_080005D4
//   InitArchiveIndex             -> func_0805E410
//   D_0852D9E0 (档名字符串)       -> D_082B3AE0
//   D_080E5A74 (Base vtable)      -> D_080E4E68
#include "prelude.h"
#undef EC

extern "C" char D_082B3AE0[];
extern "C" char D_080E4E68[];
extern "C" void *func_080005D4(unsigned long);

struct Y {
    u32 w[8];
    static void *operator new(unsigned long s) { return func_080005D4(s); }
};
struct Res { u16 *ptr; u32 extra; };
struct Base {
    virtual void z() = 0;
    virtual Res first(u32) = 0;
    virtual Y second(u16) = 0;
};
struct X : Base {
    void z();
    Res first(u32);
    Y second(u16);
    char pad[0x2c];
    ~X() { *(void **)this = D_080E4E68; }
};

extern "C" X func_0805E410(const char *);

static inline Y compute2(Base &b, u32 n) { return b.second(*b.first(n).ptr); }
static inline Y compute(u32 n) {
    X t = func_0805E410(D_082B3AE0);
    return compute2(t, n);
}

extern "C" Y **func_080AD668(Y **out, u32 n) {
    *out = new Y(compute(n));
    return out;
}
