#define SavedActorActions_UpdateActionWhenMotionComplete func_0802023C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))

void func_08021390(void *out, void *p);

i32 func_08032104();
i32 func_08020260();
i32 func_080321C0(i32, i32);

void SavedActorActions_UpdateActionWhenMotionComplete(i32 arg0, i32 arg1) {
    if ((func_08032104() << 0x18) != 0) {
        func_08020260(arg0);
    }
    func_080321C0(arg0, arg1);
}

i32 func_080D30C8(void *, i32);

i32 func_0801FDF4(void *p);
