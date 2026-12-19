#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08000608(void *);
void func_080079F0(void *, i32);
void func_08007C30(void *, i32);
void *func_080CFAE4(void *);

typedef struct { void *begin, *end; i32 pad0, pad1, pad2; } Slot;
typedef struct { void *a, *b; } Entry;

void func_0800836C(void **arg0, i32 flags) {
    if (*arg0) {
        Slot *v = (Slot *)*arg0;
        Slot *slot = v + 8;
        while (v != slot) {
            Entry *end;
            Entry *e;
            slot--;
            end = (Entry *)slot->end;
            e = (Entry *)slot->begin;
            while (e != end) {
                func_08007C30(e, (i32)e->b);
                func_080079F0(e, 2);
                e++;
            }
            if (slot->begin) func_080CFAE4(slot->begin);
        }
        func_08000608(v);
    }
    if (flags & 1) func_08000608(arg0);
}
