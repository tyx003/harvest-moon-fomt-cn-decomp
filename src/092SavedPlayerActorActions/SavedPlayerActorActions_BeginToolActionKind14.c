/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_BeginToolActionKind14 func_0802C5F4
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i8 func_0800E530(void *a, i32 b);
void SoundManager_PlaySongById(i32 a, i32 b);
i32 SoundManager_Unresolved_08008CD8(i32 a);
i32 func_0800DB10(i8 *a);
i32 func_0800DBF0(i32 a);
i32 func_080258A4(void *a);
void func_0802A2A4(void *a);
void *func_080D30C8(void **a, i32 b);
void func_080D30D0(void *a, i32 b, i32 c, i32 d);

void SavedPlayerActorActions_BeginToolActionKind14(void *arg0) {
    u8 v;
    u8 *p;
    
    u32 *q;
    u32 *cur;
    u32 *end;
    u32 *sel;

    ((u8 *)arg0)[0x3C] = 0x0A;
    ((u8 *)arg0)[0x3D] = 0x14;
    func_0802A2A4(arg0);
    q = func_080D30C8(*(void **)arg0, *(u32 *)((u8 *)*(u32 *)*(void **)arg0 + 0x14C));
    cur = (void *)(q[0]);
    end = (void *)(q[1]);
    while (cur != end) {
        if ((u8)SoundManager_Unresolved_08008CD8(*cur) == 0) {
            sel = (void *)(*cur);
            goto found;
        }
        cur++;
    }
    sel = (void *)(*(end - 1));
found:
    SoundManager_PlaySongById((i32)sel, 0xBC);
    p = *(u8 **)((u8 *)arg0 + 0x38);
    v = func_0800E530(p, func_0800DBF0((i32)p + 0x5C));
    if (func_0800DB10(&v) == 0x4D) {
        u32 *t = (void *)(*(u32 *)((u8 *)arg0 + 0x14));
        func_080D30D0(arg0, -2, func_080258A4(arg0), *(u32 *)((u8 *)t + 0x64));
    } else {
        u32 *t = (void *)(*(u32 *)((u8 *)arg0 + 0x14));
        func_080D30D0(arg0, 0, func_080258A4(arg0), *(u32 *)((u8 *)t + 0x64));
    }
}
