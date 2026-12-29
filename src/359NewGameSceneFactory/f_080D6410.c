/* HMcn semantic names: generated ABI aliases */
#define GameState_Construct func_08010338
#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E5038[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(i32);
u32 GameState_Construct(void *, u8 *, u8 *, u32, u8 *);
void func_0803F478(void *, i32);
u8 *func_080D38E8(u8 *);
void *func_080D3884(u8 *);
void func_080D30CC(void *, i32, void *);

typedef struct { u16 a:5; u16 b:6; u16 c:5; } Unk374;
typedef struct Transfer { void **from; void *value; } Transfer;

static inline void *take(Transfer *t) {
    void *v = t->value;
    *t->from = NULL;
    return v;
}

u8 **func_080D6410(u8 **out, u8 *arg1) {
    u8 *obj;
    u8 *raw;
    u8 *p;
    i32 i;
    u32 v;
    u8 *a1;
    u8 *a2;
    u8 *a3;
    u32 n;
    void *tmp;
    u8 **dst = out;
    void **pref = &tmp;
    Transfer t;
    void *val;
    void **vt;
    i32 z;

    raw = func_080005D4(0x554);
    a1 = arg1 + 4;
    a2 = arg1 + 0x14;
    a3 = arg1 + 0x28;
    obj = raw;
    n = *(u8 *)(arg1 + 0x24);
    *(u32 *)obj = (i32)(D_080E5038);
    v = GameState_Construct(func_080005D4(0x34F4), a1, a2, n, a3);
    *(u32 *)(obj + 4) = v;
    func_0803F478(obj + 8, v);
    {
        u8 *tt = obj + 0x364;
        z = 0;
        *tt = 1;
    }
    *(u32 *)(obj + 0x368) = 0xAB;
    {
        u8 *q = obj + 0x36C;
        *q = z;
        *(u32 *)(q + 4) = 0x1D;
    }
    ((Unk374 *)(obj + 0x374))->a = 6;
    ((Unk374 *)(obj + 0x374))->b = 0;
    *(u32 *)(obj + 0x378) = z;
    *(u32 *)(obj + 0x38C) = z;
    *(u32 *)(obj + 0x4D0) = z;
    p = obj + 0x4DC;
    i = 5;
    do {
        func_080D38E8(p);
        p += 0xC;
        i--;
    } while (i != -1);
    p = obj + 0x524;
    i = 3;
    do {
        func_080D3884(p);
        p += 0xC;
        i--;
    } while (i != -1);
    *(u32 *)(MEM_IWRAM + 0x40C) = (u32)obj;
    *pref = obj;
    val = tmp;
    t.from = &tmp;
    t.value = val;
    *dst = (u8 *)take(&t);
    if (tmp != NULL) {
        vt = *(void ***)tmp;
        func_080D30CC(tmp, 3, vt[2]);
    }
    return out;
}
