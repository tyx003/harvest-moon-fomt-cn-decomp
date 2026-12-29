#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct AnimCount {u8 pad[32];u16 count;};
void func_080509F0(void *);
void func_0805E5A4(void *,u32);
void func_080D3848(void *,i32,u32);
void func_080509B8(void *p,u32 n) {
 if(n >= ((struct AnimCount *)((u8*)p+0x504))->count) func_080509F0(p);
 else { *((u8*)p+0x500)=1; func_0805E5A4((u8*)p+0x534,n); }
}
typedef struct {u8 pad[0x1f0]; u8 flag:1; u8 rest:7;} C2Flags;
void func_080509A4(C2Flags *p);
typedef struct {u32 w[2];} Rec8;
void *func_080509FC(void *p);
typedef struct {u8 kind;u8 rest[3];} Kind;
Kind func_08050A3C(void);
