/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_LoadSlot func_080040B8
#define SoundManager_PlaySongById func_08008B74
#define SaveData_InitAndLoadRecord func_08011630
// 0x080040B8 —— 名牌登记载入（cn_fill_011 第 10 函数，C++），中文版
// 来源：美版 src/sub_080040B4.cpp（美版 0x080040B4，316B 同长）
// 映射：sub_0800053C->func_08000528, sub_08000508->func_080004F4,
//   sub_080005E8->__builtin_new, sub_0800061C->func_08000608,
//   sub_080003F0->func_080003DC, sub_08000484->func_08000470,
//   sub_08011664->func_08011630, sub_080D44CC->func_080D3C38,
//   sub_080D41C4->func_080D3930, MusicPlaySongById->func_08008B74,
//   sub_08050DDC->func_08050B54, D_080E5A98->gUnk_080E4E8C,
//   D_080E8924->gUnk_080E7D14
#include "prelude.h"

extern "C" {
extern u8 gUnk_080E4E8C[];
extern u8 gUnk_080E7D14[];
EC u16 func_08000528(u16);
EC void func_080004F4(u16);
EC void * __builtin_new(u32);
EC void func_08000608(void *);
EC i32 func_080003DC(void *, u8);
EC void func_08000470(void *, u8);
EC void * SaveData_InitAndLoadRecord(void *, void *, i32, i32 *);
EC void func_080D3C38(void *, i32);
EC void func_080D3930(void *, void *);
EC void SoundManager_PlaySongById(void *, i32);
EC void func_08050B54(void *, void *, i32, i32);
}

struct Lock {
    u16 v;
    Lock(u16 m) { v = func_08000528(m) & m; }
    ~Lock() { if (v) func_080004F4(v); }
};

struct Node {
    virtual ~Node();
};

struct Ref {
    void *p;
    Ref(void *q) : p(q) {}
    ~Ref() { if (p) func_080D3C38(p, 3); }
    void *release() { void *q = p; p = 0; return q; }
};

extern "C" i32 DiaryMenu_LoadSlot(u8 *obj) {
    u8 b = obj[0x85];
    u8 *res = obj + 0x90;
    i32 x = func_080003DC(res, b);
    i32 err = 0;
    i32 tries = 3;
    do {
        Lock lock(0x1000);
        Ref r(SaveData_InitAndLoadRecord(__builtin_new(0x34F4), obj + 0x90, x, &err));
        if (err == 0) {
            Node *old = *(Node **)(obj + 8);
            if (old != 0) {
                func_080D3C38(old, 2);
                if (*(Node **)(obj + 8) != 0)
                    func_080D3930(*(Node **)(obj + 8), r.p);
            } else {
                void **mem = (void **)__builtin_new(8);
                mem[0] = gUnk_080E4E8C;
                mem[1] = r.release();
                Node **slot = (Node **)(obj + 0xC);
                Node *node = (Node *)mem;
                Node *cur = *slot;
                if (node != cur && cur != 0)
                    delete cur;
                *slot = node;
            }
            SoundManager_PlaySongById(obj + 0x18, 0xC5);
            func_08000470(obj + 0x90, b);
            return 1;
        }
        func_08000608(r.release());
    } while (--tries != 0);
    func_08050B54(obj + 0x10, gUnk_080E7D14, 0, 0);
    *(i32 *)(obj + 0x8C) = 3;
    SoundManager_PlaySongById(obj + 0x18, 0xC7);
    return 0;
}
