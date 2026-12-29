#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a:10,b:6,c:10,d:6,e:10;} Bits104;
typedef struct {u16 a[4];} Copy9;
typedef struct {u8 low:7, high:1;} ByteBits104;
void *func_080D314C(void *, const void *, u32);
void func_0809AB5C(Copy9 *, Copy9 *);
void func_0809BAD0(void *, void *);

void func_0809BB0C(u8 *obj) {
    Copy9 out;
    Bits104 x;
    u32 local2;
    Bits104 *p;
    u32 flag;
    u8 *q;

    p = &x;
    { u32 v = 0x234; p->a = v; }
    flag = 0;
    p->b = 0;
    p->c = 0;
    p->d = 0;
    p->e = 0;
    q = (u8 *)&out;
    func_080D314C(&out, p, 6);
    q[6] = flag;
    func_0809AB5C((Copy9 *)obj, &out);
    func_0809BAD0(obj, &local2);
    ((ByteBits104 *)(obj + 8))->low = 0x64;
}
