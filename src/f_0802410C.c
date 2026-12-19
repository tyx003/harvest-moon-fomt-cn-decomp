#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0809B2E8(void*); i32 func_0809B2F4(void*); i32 func_0809B914(void*); i32 func_0809B938(void*);
extern u8 D_080F0694[];
i32 func_08023DF0(void *p, i32 i);
void func_0801FE58(void*,i32); void func_08032118(void*,i32,i32); void func_08031F44(void*,i32); i32 func_0809B9BC(void*);
i32 func_0802410C(void *arg0){
    i32 temp_r5;
    i32 n;
    func_08032118(arg0, 1, 0);
    func_0801FE58(arg0, 0xA3);
    temp_r5 = func_0809B9BC(F(arg0,void*,0x34));
    n = func_08023DF0(arg0, F(arg0,u8,0x38));
    if (F(arg0,u16,0x22) != n) {
        func_08031F44(arg0, n);
    }
    return temp_r5;
}
i32 func_0809AC68(void *);
u32 func_08021EE8(void *arg0);
