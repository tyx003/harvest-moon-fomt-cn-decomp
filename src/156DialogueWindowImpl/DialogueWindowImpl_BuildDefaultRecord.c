#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080509F0(void *);
void func_0805E5EC(void *,u32);
void func_080D323C(void *,i32,u32);
void func_080509B8(void *p,u32 n);
typedef struct {u8 pad[0x1f0]; u8 flag:1; u8 rest:7;} C2Flags;
void func_080509A4(C2Flags *p);
typedef struct {u8 b[8];} Rec8;
static inline void put(u8 *p,u8 v){*p=v;}
void *func_080509FC(void *p) {
 Rec8 r; u8 end;
 end=0;
 func_080D323C(&r,0,(u8*)&end-(u8*)&r);
 put(&r.b[2],1);put(&r.b[3],21);put(&r.b[7],1);
 *(Rec8*)p=r;return p;
}
typedef union {struct {u32 kind:8;u32 rest:24;} b;u32 word;} KindWord;
u32 func_08050A3C(u32 a,u32 b,KindWord c);
