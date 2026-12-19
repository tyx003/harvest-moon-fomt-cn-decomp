#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { void *vtable; i32 f4; } E52EC_Entry;

void func_0800787C(void *object);

void *func_080E4A38(E52EC_Entry *t) {
    E52EC_Entry *p = t;

    func_0800787C(t);
    t->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    func_0800787C(++p);
    p->f4 = 0;
    return t;
}
