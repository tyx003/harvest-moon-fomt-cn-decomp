#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 func_0800F368(void *);
i32 func_0800F1E4(void *);
void func_0800F1EC(void *buf, void *ptr);
i32 func_0800F238(void *);
void func_0800E0DC(void *out, u32 val);
void func_0800E128(void *out, u32 val);
void func_0800E0D0(void *out);

u8 func_08026058(void *object) {
    u8 buf[8];
    u8 *out;
    void *ptr = (u8 *)*(u32 *)((u8 *)object + 0x34) + 0x1C2C;

    if ((u8)func_0800F170(ptr) || func_0800F368(ptr))
        goto def;
    switch (func_0800F1E4(ptr)) {
    case 0:
        out = &buf[4];
        func_0800F1EC(buf, ptr);
        {
            u8 *p=buf;u32 a,b;a=p[0];++p;b=p[0]<<8;b|=a;{u8 *q=&buf[2];a=*q;}func_0800E0DC(out,(a<<16)|b);
        }
        goto end;
    case 1:
        out = &buf[5];
        func_0800E128(out, func_0800F238(ptr));
        goto end;
    default:
    def:
        out = &buf[6];
        func_0800E0D0(out);
    end:
        return *out;
    }
}
