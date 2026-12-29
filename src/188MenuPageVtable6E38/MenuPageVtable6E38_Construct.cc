/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#include <new>
#include <vector.h>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
#define FIELD(p,o) (*(u32 *)((u8 *)(p)+(o)))
struct Size { Size() {} Size(u32 x, u32 y) : w(x), h(y) {} i16 w, h; };
extern void *func_080CFA7C(u32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(u32);
}
struct Elem { i32 a, b, c, d; ~Elem() {} };
struct Icon { u16 y; i32 x; u32 tiles; u32 pal; ~Icon() {} };
struct Label { u16 y; u8 *src; u32 dst; u32 size; ~Label() {} };
template<class T> struct Alloc {
 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)func_080CFAE4(p);}
};
static inline void* bytesAllocate(u32 n){void*p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
template<class T> inline T* Alloc<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate(n*sizeof(T)) : 0;}
template<class T> inline Alloc<T>& __stl_alloc_rebind(Alloc<T>&a,const T*){return a;}
template<class T> inline Alloc<T> __stl_alloc_create(const Alloc<T>&a,const T*){return a;}
typedef vector<Elem,Alloc<Elem> > Vec;
typedef vector<Icon,Alloc<Icon> > IconVec;
typedef vector<Label,Alloc<Label> > LabelVec;
extern "C" {
Vec *SceneContext_GetTransferQueue(i32);
void DmaTransfer_BuildCopyDescriptor(Elem *, void *, u32, u32);
void func_0804E718(Size, void *, i32, i32, u32);
void func_0804E81C(u32, u16, i32, i32, u16, i32);
void func_0804EB50(i32, u32, u32, i32, i32);
void func_08075A80(void *, i16);
void func_0807685C(void *, i32, i32, i32, void *);
u32 func_080D0692(u32, u32);
struct ToolLevel;
ToolLevel *func_0800E528(void *, i32);
u16 func_0800EF48(const ToolLevel *);
i32 func_0800EF4C(const ToolLevel *);
bool func_0800EF54(const ToolLevel *);
void *func_0805E410(void *, const void *);
struct Part { const void *address; u16 size; };
struct Bundle { Part a, b, c, d; };
struct Archive;
struct ArchiveTable { void *destructors[3]; Part (*GetEntry)(const Archive *, u32); Bundle (*GetBundle)(const Archive *, u32); };
struct Archive { ArchiveTable *table; };
struct Flags { u8 f:2; u32 get() { return f; } } __attribute__((packed));
static inline Bundle Load(Archive *archive, u32 item) { ArchiveTable *table = archive->table; Part entry = table->GetEntry(archive, item); return table->GetBundle(archive, *(const u16 *)entry.address); }

static inline void Gfx(Icon *ic, const Bundle *b) { ic->tiles = (u32)b->b.address; ic->pal = (u32)b->c.address; }
#define W1(x) do { x } while (0);
#define W2(x) W1(W1(x))
#define W3(x) W1(W2(x))
#define W4(x) W2(W2(x))
#define W6(x) W2(W4(x))
#define W8(x) W4(W4(x))
#define WB7 W2
static inline u8 *Acc(u8 *base, unsigned int offset) { return base + offset; }
static inline void Draw22(u8 *self, u32 off, u32 text) { func_0804E718(Size(2, 2), self + off, 0, 0, text); }
static inline void Draw62(u8 *self, u32 off, u32 text) { func_0804E718(Size(6, 2), self + off, 0, 0, text); }
static inline void Draw82(u8 *self, u32 off, u32 text) { func_0804E718(Size(8, 2), self + off, 0, 0, text); }
static inline void Make(Elem *x, void *buf, i32 addr, u32 bytes) { DmaTransfer_BuildCopyDescriptor(x, buf, addr, bytes); }
#define UPLOADP(buf, t, k, bytes) { Elem xfer; Vec *v; t = k; { Vec *result = SceneContext_GetTransferQueue(FIELD(self, 0x0)); i32 size = bytes; v = result; Make(&xfer, buf, MEM_VRAM + t * 0x20, size); } { Elem *p = &xfer; v->push_back(*p); } }
#define UPLOADT(buf, t, k, bytes) { Elem xfer; Vec *v; void *src; t = k; v = SceneContext_GetTransferQueue(FIELD(self, 0x0)); src = buf; Make(&xfer, src, MEM_VRAM + t * 0x20, bytes); { Elem *p = &xfer; v->push_back(*p); } }
#define UPLOADL(buf, p1, bytes) { Elem xfer; Vec *v; void *src; v = SceneContext_GetTransferQueue(FIELD(self, 0x0)); src = buf; Make(&xfer, src, MEM_PALETTE + p1 * 0x20, bytes); { Elem *p = &xfer; v->push_back(*p); } }
static inline u32 Map(u8 *w) { return FIELD(w, 0x18); }
#define TILES(r, c, id, w, h, pal) func_0804E81C(Map(win) + ((r) << 6) + (c), id, w, h, pal, 0x20)
#define CELL(r) (Map(win) + ((r) << 6))
#define W0(x) x
#define BAR(expr, empty) BARW(expr, empty, W1)
#define BARW(expr, empty, W) { u32 i; u32 amount; W(amount = expr;) i = 0; \
        for (; i < amount / 8; i++) { TILES(row, (i + 5) * 2, empty + 8, 1, 1, p2); } \
        if (i <= 14) { \
            TILES(row, (i + 5) * 2, amount % 8 + empty, 1, 1, p2); \
            for (i++; i <= 14; i++) { TILES(row, (i + 5) * 2, empty, 1, 1, p2); } \
        } }
#define PERCENT(expr) { u32 cell = CELL(row) + 0x32; func_0804EB50(expr, cell, 0x120, 0, 0x20); TILES(row, 0x34, t54, 2, 2, 0); }
#define LEVELS(n) \
        if (level <= (n) - 1 && !func_0800EF54(tool)) { TILES(row, 0x2A, t44, 8, 2, 0); } \
        else if (func_0800EF54(tool)) { TILES(row, 0x2A, t38, 6, 2, 0); }

void *func_080681D4(u8 *self, i32 arg1, i32 arg2) {
    u8 *win;
    i32 t38, t44, t54, t58, t59, t5A, t5B, t9C, tA5, tAE, tB7;
    i32 p1, p2;
    i32 row;
    i32 count;
    i32 pd0;
    i32 pd1;
    i32 pd2;
    i32 pd3;
    i32 pd4;
    i32 pd5;
    i32 pd6;
    i32 pd7;
    i32 pd8;
    i32 pd9;
    i32 pd10;
    i32 pd11;
    i32 pd12;
    i32 pd13;
    i32 pd14;
    i32 pd15;
    i32 pd16;
    i32 pd17;
    i32 pd18;
    i32 pd19;
    i32 pd20;
    i32 pd21;
    i32 pd22;
    i32 pd23;
    i32 pd24;
    i32 pd25;
    i32 pd26;
    i32 pd27;
    i32 pd28;
    i32 pd29;
    i32 pd30;
    i32 pd31;
    i32 pd32;
    i32 pd33;
    i32 pd34;
    i32 pd35;
    i32 pd36;
    i32 pd37;
    i32 pd38;
    i32 pd39;
    i32 index;

    func_0807685C(self, arg1, arg2, 0x20, (void *)0x080FB1F8);
    FIELD(self, 0x5B4) = 0x080E6E38;
    func_0805E410(self + 0x9C4, (void *)0x083ED9FC);
    win = (u8 *)FIELD(self, 0x4);

    Draw62(self, 0x640, 0x080FB20C);
    UPLOADP(Acc(self, 0x640), t38, 0x38, 0x180);
    Draw82(self, 0x7C4, 0x080FB214);
    UPLOADP(Acc(self, 0x7C4), t44, 0x44, 0x200);
    Draw22(self, 0x5BC, 0x080FB220);
    UPLOADP(Acc(self, 0x5BC), t54, 0x54, 0x80);
    p1 = 1;
    UPLOADT((void *)0x084D89D8, t58, 0x58, 0x20);
    UPLOADL((void *)0x084D8A58, p1, 0x20);
    UPLOADT((void *)0x084D8C78, t59, 0x59, 0x20);
    UPLOADT((void *)0x084D8B78, t5A, 0x5A, 0x20);
    UPLOADT((void *)0x084D8BF8, t5B, 0x5B, 0x20);
    p2 = 2;
    UPLOADT((void *)0x084D7178, t9C, 0x80, 0x120);
    UPLOADL((void *)0x084D7298, p2, 0x20);
    UPLOADT((void *)0x084D74F8, tA5, 0x89, 0x120);
    UPLOADT((void *)0x084D72B8, tAE, 0x92, 0x120);
    UPLOADT((void *)0x084D73D8, tB7, 0x9B, 0x120);

    {
        bool six = false;
        if (((Flags *)(FIELD(self, 0x58C) + 0x2185))->get() == 2) six = true;
        i32 n;
        row = six ? 3 : 4;
        n = six ? 6 : 5;
        count = n;
    }
    for (index = 0; index < count; index++) {
        ToolLevel *tool = func_0800E528((void *)(FIELD(self, 0x58C) + 0x1BD8), index);
        u32 exp = func_0800EF48(tool);
        i32 level = func_0800EF4C(tool);
        i32 item = -1;
        switch (index) {
        case 1: switch (level) { case 0: item = 0x193; break; case 1: item = 0x194; break; case 2: item = 0x195; break; case 3: item = 0x196; break; case 4: item = 0x197; break; case 5: item = 0x19A; break; } break;
        case 2: switch (level) { case 0: item = 0xD; break; case 1: item = 0xE; break; case 2: item = 0xF; break; case 3: item = 0x10; break; case 4: item = 0x11; break; case 5: item = 0x14; break; } break;
        case 4: switch (level) { case 0: item = 0x1CE; break; case 1: item = 0x1CF; break; case 2: item = 0x1D0; break; case 3: item = 0x1D1; break; case 4: item = 0x1D2; break; case 5: item = 0x1D5; break; } break;
        case 0: switch (level) { case 0: item = 0xEA; break; case 1: item = 0xEB; break; case 2: item = 0xEC; break; case 3: item = 0xED; break; case 4: item = 0xEE; break; case 5: item = 0xF1; break; } break;
        case 3: switch (level) { case 0: item = 0xDF; break; case 1: item = 0xE0; break; case 2: item = 0xE1; break; case 3: item = 0xE2; break; case 4: item = 0xE3; break; case 5: item = 0xE6; break; } break;
        case 5: switch (level) { case 0: item = 0x94; break; case 1: item = 0x95; break; case 2: item = 0x96; break; case 3: item = 0x97; break; case 4: item = 0x98; break; case 5: item = 0x9B; break; } break;
        }
        if (item != -1) {
            Bundle bundle = Load((Archive *)(self + 0x9C4), item);
            Icon icon;
            icon.x = 16;
            icon.y = row * 8;
            Gfx(&icon, &bundle);
            { IconVec *iv = (IconVec *)(self + 0x594); Icon *p = &icon; iv->push_back(*p); }
        }
        if (exp == 65535) {
            u32 i;
            for (i = 0; i <= 14; i++) { TILES(row, (i + 5) * 2, tB7 + 8, 1, 1, p2); }
            LEVELS(4)
        } else if (exp > 35999) {
            BARW(func_080D0692((exp - 36000) * 120, 29535), tB7, WB7);
            LEVELS(3)
            else if (level == 3 && !func_0800EF54(tool)) PERCENT(func_080D0692((exp - 36000) * 100, 29535))
        } else if (exp > 17999) {
            BAR(func_080D0692(exp - 18000, 150), tAE);
            LEVELS(2)
            else if (level == 2 && !func_0800EF54(tool)) PERCENT(func_080D0692(exp - 18000, 180))
        } else if (exp > 5999) {
            BAR(func_080D0692(exp - 6000, 100), tA5);
            LEVELS(1)
            else if (level == 1 && !func_0800EF54(tool)) PERCENT(func_080D0692(exp - 6000, 120))
        } else {
            BAR(func_080D0692(exp, 50), t9C);
            if (level == 0 && !func_0800EF54(tool)) PERCENT(func_080D0692(exp, 60))
        }
        if (exp > 5999) {
            i32 next = row + 1;
            TILES(next, 10, t58, 1, 1, p1);
            if (exp > 17999) {
                TILES(next, 12, t59, 1, 1, p1);
                if (exp > 35999) {
                    TILES(next, 14, t5A, 1, 1, p1);
                    if (exp == 65535) TILES(next, 16, t5B, 1, 1, p1);
                }
            }
        }
        if (index + 1 < count) row += 3; else row += 2;
    }
    func_08075A80(win, (i16)(row * 8));
    return self;
}
}
