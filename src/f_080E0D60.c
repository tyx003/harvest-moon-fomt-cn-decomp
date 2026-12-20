#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
extern u8 D_080E6B38[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))

void func_0800718C(void *, i32);                  /* extern */
void func_080073E8(void *, i32);                  /* extern */
void func_080079F0(void *, i32);                  /* extern */
void func_08007C30(void *, i32);                  /* extern */
void func_080086C4(void *, i32);              /* extern */
void func_08050A98(i32, i32);                     /* extern */

static inline void destroyNestedRange(void *first) { void *p; void *base; if(first != NULL) { p=first+16; if(first != p) { base=first; do { p-=8; func_080073E8(p, M2C_FIELD(p,i32 *,4)); func_0800718C(p,2); } while(base!=p); } } }
/* Destroys the object's embedded resource handles and owned controller. */
void func_080E0D60(void *self, i32 flags) {
    i32 *slotPointer;
    i32 ownedController;
    void *rangeBegin;
    void *unusedResult;
    void *firstResourceSlot;
    void *resourceSlot10;
    void *resourceSlot11;
    void *resourceSlot12;
    void *resourceSlot13;
    void *resourceSlot14;
    void *resourceSlot15;
    void *resourceSlot16;
    void *resourceSlot17;
    void *resourceSlot18;
    void *resourceSlot19;
    void *resourceSlot2;
    void *resourceSlot3;
    void *resourceSlot4;
    void *resourceSlot5;
    void *resourceSlot6;
    void *resourceSlot7;
    void *resourceSlot8;
    void *resourceSlot9;
    void *entry;
    void *rangeEnd;

    M2C_FIELD(self, i32 *, 0x11C0) = (i32)(D_080E6B38);
    rangeBegin = self + 0x658;
    if (rangeBegin != NULL) {
        rangeEnd = self + 0x6B8;
        if (rangeBegin != rangeEnd) {
            do {
                rangeEnd -= 0x18;
                destroyNestedRange(rangeEnd+8);
                func_08007C30(rangeEnd, M2C_FIELD(rangeEnd, i32 *, 4));
                func_080079F0(rangeEnd, 2);
            } while ((self + 0x658) != rangeEnd);
        }
    }
    firstResourceSlot = self + 0x650;
    func_08007C30(firstResourceSlot, M2C_FIELD(firstResourceSlot, i32 *, 4));
    func_080079F0(firstResourceSlot, 2);
    resourceSlot2 = self + 0x648;
    func_080073E8(resourceSlot2, M2C_FIELD(resourceSlot2, i32 *, 4));
    func_0800718C(resourceSlot2, 2);
    resourceSlot3 = self + 0x640;
    func_08007C30(resourceSlot3, M2C_FIELD(resourceSlot3, i32 *, 4));
    func_080079F0(resourceSlot3, 2);
    resourceSlot4 = self + 0x638;
    func_080073E8(resourceSlot4, M2C_FIELD(resourceSlot4, i32 *, 4));
    func_0800718C(resourceSlot4, 2);
    resourceSlot5 = self + 0x630;
    func_08007C30(resourceSlot5, M2C_FIELD(resourceSlot5, i32 *, 4));
    func_080079F0(resourceSlot5, 2);
    resourceSlot6 = self + 0x628;
    func_08007C30(resourceSlot6, M2C_FIELD(resourceSlot6, i32 *, 4));
    func_080079F0(resourceSlot6, 2);
    resourceSlot7 = self + 0x620;
    func_080073E8(resourceSlot7, M2C_FIELD(resourceSlot7, i32 *, 4));
    func_0800718C(resourceSlot7, 2);
    resourceSlot8 = self + 0x618;
    func_080073E8(resourceSlot8, M2C_FIELD(resourceSlot8, i32 *, 4));
    func_0800718C(resourceSlot8, 2);
    resourceSlot9 = self + 0x610;
    func_08007C30(resourceSlot9, M2C_FIELD(resourceSlot9, i32 *, 4));
    func_080079F0(resourceSlot9, 2);
    resourceSlot10 = self + 0x608;
    func_080073E8(resourceSlot10, M2C_FIELD(resourceSlot10, i32 *, 4));
    func_0800718C(resourceSlot10, 2);
    resourceSlot11 = self + 0x600;
    func_08007C30(resourceSlot11, M2C_FIELD(resourceSlot11, i32 *, 4));
    func_080079F0(resourceSlot11, 2);
    resourceSlot12 = self + 0x5F8;
    func_080073E8(resourceSlot12, M2C_FIELD(resourceSlot12, i32 *, 4));
    func_0800718C(resourceSlot12, 2);
    resourceSlot13 = self + 0x5F0;
    func_08007C30(resourceSlot13, M2C_FIELD(resourceSlot13, i32 *, 4));
    func_080079F0(resourceSlot13, 2);
    resourceSlot14 = self + 0x5E8;
    func_080073E8(resourceSlot14, M2C_FIELD(resourceSlot14, i32 *, 4));
    func_0800718C(resourceSlot14, 2);
    resourceSlot15 = self + 0x5E0;
    func_08007C30(resourceSlot15, M2C_FIELD(resourceSlot15, i32 *, 4));
    func_080079F0(resourceSlot15, 2);
    resourceSlot16 = self + 0x5D8;
    func_080073E8(resourceSlot16, M2C_FIELD(resourceSlot16, i32 *, 4));
    func_0800718C(resourceSlot16, 2);
    resourceSlot17 = self + 0x5D0;
    func_08007C30(resourceSlot17, M2C_FIELD(resourceSlot17, i32 *, 4));
    func_080079F0(resourceSlot17, 2);
    resourceSlot18 = self + 0x5C8;
    func_080073E8(resourceSlot18, M2C_FIELD(resourceSlot18, i32 *, 4));
    func_0800718C(resourceSlot18, 2);
    resourceSlot19 = self + 0x5C0;
    func_08007C30(resourceSlot19, M2C_FIELD(resourceSlot19, i32 *, 4));
    func_080079F0(resourceSlot19, 2);
    M2C_FIELD(self, i32 *, 0x1A0) = (i32)(D_080E4E68);
    M2C_FIELD(self, i32 *, 0x170) = (i32)(D_080E4E68);
    M2C_FIELD(self, i32 *, 0x140) = (i32)(D_080E4E68);
    M2C_FIELD(self, i32 *, 0x110) = (i32)(D_080E4E68);
    M2C_FIELD(self, i32 *, 0xE0) = (i32)(D_080E4E68);
    slotPointer = (self + 0xE0) - 0x30;
    *slotPointer = (i32)(D_080E4E68);
    *(slotPointer - 0xC) = (i32)(D_080E4E68);
    M2C_FIELD(self, i32 *, 0x50) = (i32)(D_080E4E68);
    M2C_FIELD(self, i32 *, 0x20) = (i32)(D_080E4E68);
    ownedController = M2C_FIELD(self, i32 *, 0x10);
    if (ownedController != 0) {
        func_08050A98(ownedController, 3);
    }
    func_080086C4(self, flags);
}
