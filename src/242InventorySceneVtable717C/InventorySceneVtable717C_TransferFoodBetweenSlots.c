#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed)) { u8 id; i8 sb, fb; } Food;
typedef struct { Food food; u8 amount; } __attribute__((aligned(4))) FoodStack;
typedef struct { u8 bits; Food inner; } __attribute__((aligned(4))) RucksackItem;

Food func_0800F1EC(void *);
Food func_0800F084(RucksackItem *);
FoodStack *func_0800B7EC(void *, i32);
RucksackItem *func_0800FCBC(void *, i32);
u8 func_0800DEBC(FoodStack *);
Food func_0800DE98(FoodStack *);
i32 func_0800DC94(Food *);
u16 func_0800DCC0(Food *);
void func_0800DEE4(FoodStack *, u32);
u32 func_0800DED0(FoodStack *);
void func_0800DE60(FoodStack *, Food, u32);
void func_0800EFCC(RucksackItem *);
void func_0800EFE4(RucksackItem *, Food);
void func_0800F370(void *);
void func_0800F390(void *, Food);
i32 func_080CD994(void *, i32, i32);
i32 func_080CE864(void *);
void func_080CB8C4(void *);
void func_080CC558(void *, i32, u32);
void func_080CBF38(void *, i32, const void *, u16, u32);
void func_080CAB14(void *, i32, const void *, u16, u32);
void func_080CB300(void *, const void *, u16, u32);
void func_080CB270(void *, i32);
void func_080CE4E0(void *);

i32 func_080D314C(void *, const void *, i32);
#define SETSTACK(P, X) ({ FoodStack *p_ = (P); FoodStack t_; func_0800DE60(&t_, CP(X), 1); *p_ = t_; });
#define CLEARITEM(P) ({ RucksackItem *p_ = (P); RucksackItem t_; func_0800EFCC(&t_); *p_ = t_; });
#define SETITEM(P, X) ({ RucksackItem *p_ = (P); RucksackItem t_; func_0800EFE4(&t_, CP(X)); *p_ = t_; });
#define CP(X) (zero ? *(Food *)0 : (X))
#define SS_L(P, X) ({ FoodStack *p_ = (P); FoodStack t_; func_0800DE60(&t_, CP(X), 1); do { do { *p_ = t_; } while (0); } while (0); });
#define SI_L(P, X) ({ RucksackItem *p_ = (P); RucksackItem t_; func_0800EFE4(&t_, CP(X)); do { do { *p_ = t_; } while (0); } while (0); });
#define SS_G(P, X) ({ FoodStack *p_ = (P); FoodStack t_; do { func_0800DE60(&t_, CP(X), 1); } while (0); *p_ = t_; });
#define SI_G(P, X) ({ RucksackItem *p_ = (P); RucksackItem t_; do { func_0800EFE4(&t_, CP(X)); } while (0); *p_ = t_; });
#define SS_L(P, X) ({ FoodStack *p_ = (P); FoodStack t_; func_0800DE60(&t_, CP(X), 1); do { do { *p_ = t_; } while (0); } while (0); });
#define SI_L(P, X) ({ RucksackItem *p_ = (P); RucksackItem t_; func_0800EFE4(&t_, CP(X)); do { do { *p_ = t_; } while (0); } while (0); });
#define SS_H(P, X) ({ FoodStack *p_ = (P); FoodStack t_; func_0800DE60(&t_, CP(X), 1); do { *p_ = t_; } while (0); });
#define SI_H(P, X) ({ RucksackItem *p_ = (P); RucksackItem t_; func_0800EFE4(&t_, CP(X)); do { *p_ = t_; } while (0); });
#define F(p, t, o) (*(t *)((u8 *)(p) + (o)))
#define ICONS ((const void *)0x083ED9FC)
#define HZ(x) (((u32)(u16)(u32)(x)) >> 16)
#define ICONSH(x) ((const void *)(0x083ED9FC + HZ(x)))
#define PAGE(self) F(F(self, void *, 0x94), i32, 0xBC)

void func_08089618(void *self, i32 from, i32 to)
{
    u32 zero = 0; i32 pg; const void *ic, *ic2;
    if (from == 0) {
        void **rec = &F(self, void *, 0xFC); Food held = func_0800F1EC(*rec);
        i32 dest = func_080CD994(self, to, PAGE(self));
        FoodStack stack = *func_0800B7EC(F(self, void *, 0x104), dest);
        if (!func_0800DEBC(&stack)) {
            Food other; Food *op = (Food *)((u8 *)&held + 8); other = func_0800DE98(&stack);
            if (func_0800DC94(&held) == func_0800DC94(op)) {
                func_0800DEE4(func_0800B7EC(F(self, void *, 0x104), dest), 1);
                func_0800F370(*rec);
                func_080CB8C4(F(self, void *, 0x78));
                { void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, to, 0);
                  func_080CC558(v, i, func_0800DED0(func_0800B7EC(F(self, void *, 0x104), dest))); }
            } else {
                SS_H(func_0800B7EC(F(self, void *, 0x104), dest), held)
                func_0800F370(*rec);
                { void *r = *rec; func_0800F390(r, CP(*op)); }
                func_080CB300(F(self, void *, 0x78), ICONS, func_0800DCC0(op), 1);
                { void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, to, 0);
                  func_080CBF38(v, i, ICONS, func_0800DCC0(&held), 1); }
            }
        } else {
            SETSTACK(func_0800B7EC(F(self, void *, 0x104), dest), held)
            func_0800F370(*rec);
            func_080CB8C4(F(self, void *, 0x78));
            { void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, to, 0);
              func_080CBF38(v, i, ICONS, func_0800DCC0(&held), 1); }
        }
    } else if (from <= 8) {
        Food held = func_0800F084(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, from, 0)));
        i32 dest = func_080CD994(self, to, PAGE(self));
        FoodStack stack = *func_0800B7EC(F(self, void *, 0x104), dest);
        if (!func_0800DEBC(&stack)) {
            Food other; Food *op = (Food *)((u8 *)&held + 8); other = func_0800DE98(&stack);
            if (func_0800DC94(&held) == func_0800DC94(op)) {
                func_0800DEE4(func_0800B7EC(F(self, void *, 0x104), dest), 1);
                CLEARITEM(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, from, 0)))
                { void *v = F(self, void *, 0x78); func_080CB270(v, func_080CD994(self, from, 0)); }
                { void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, to, 0);
                  func_080CC558(v, i, func_0800DED0(func_0800B7EC(F(self, void *, 0x104), dest))); }
            } else {
                SS_L(func_0800B7EC(F(self, void *, 0x104), dest), held)
                SETITEM(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, from, 0)), *op)
                { void *v = F(self, void *, 0x78); i32 i = func_080CD994(self, from, 0);
                  func_080CAB14(v, i, ICONS, func_0800DCC0(op), 1); }
                { void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, to, 0);
                  func_080CBF38(v, i, ICONS, func_0800DCC0(&held), 1); }
            }
        } else {
            SETSTACK(func_0800B7EC(F(self, void *, 0x104), dest), held)
            CLEARITEM(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, from, 0)))
            { void *v = F(self, void *, 0x78); func_080CB270(v, func_080CD994(self, from, 0)); }
            { void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, to, 0);
              func_080CBF38(v, i, ICONS, func_0800DCC0(&held), 1); }
        }
    } else {
        i32 src;
        if (from == to)
            to = 0;
        src = func_080CD994(self, from, func_080CE864(F(self, void *, 0x90)));
        {
        FoodStack stack = *func_0800B7EC(F(self, void *, 0x104), src);
        if (to == 0) {
            Food held; Food *hp = (Food *)((u8 *)&stack + 4); void **rec = &F(self, void *, 0xFC); held = func_0800F1EC(*rec);
            if (!func_0800DEBC(&stack)) {
                Food other; Food *op = (Food *)((u8 *)&stack + 8); other = func_0800DE98(func_0800B7EC(F(self, void *, 0x104), src));
                if (func_0800DC94(op) != func_0800DC94(hp)) {
                    func_0800F370(*rec);
                    { void *r = *rec; func_0800F390(r, CP(*op)); }
                    SETSTACK(func_0800B7EC(F(self, void *, 0x104), src), *hp)
                    func_080CB300(F(self, void *, 0x78), (ic = ICONSH(src)), func_0800DCC0(op), 1);
                    if ((pg = PAGE(self)) == func_080CE864(F(self, void *, 0x90))) {
                        void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, from, 0);
                        func_080CBF38(v, i, ic, func_0800DCC0(hp), 1);
                    }
                }
            } else {
                SETSTACK(func_0800B7EC(F(self, void *, 0x104), src), *hp)
                func_0800F370(*rec);
                func_080CB8C4(F(self, void *, 0x78));
                if ((pg = PAGE(self)) == func_080CE864(F(self, void *, 0x90))) {
                    void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, from, 0);
                    func_080CBF38(v, i, ICONS, func_0800DCC0(hp), 1);
                }
            }
        } else {
            Food held; Food *hp = (Food *)((u8 *)&stack + 4); held = func_0800F084(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, to, 0)));
            if (!func_0800DEBC(&stack)) {
                Food other; Food *op = (Food *)((u8 *)&stack + 8); other = func_0800DE98(func_0800B7EC(F(self, void *, 0x104), src));
                if (func_0800DC94(op) != func_0800DC94(hp)) {
                    SI_G(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, to, 0)), *op)
                    SS_L(func_0800B7EC(F(self, void *, 0x104), src), *hp)
                    { void *v = F(self, void *, 0x78); i32 i = func_080CD994(self, to, 0);
                      func_080CAB14(v, i, (ic2 = ICONSH(0)), func_0800DCC0(op), 1); }
                    if ((pg = PAGE(self)) == func_080CE864(F(self, void *, 0x90))) {
                        void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, from, 0);
                        func_080CBF38(v, i, ic2, func_0800DCC0(hp), 1);
                    }
                }
            } else {
                SETSTACK(func_0800B7EC(F(self, void *, 0x104), src), *hp)
                CLEARITEM(func_0800FCBC(F(self, void *, 0x100), func_080CD994(self, to, 0)))
                { void *v = F(self, void *, 0x78); func_080CB270(v, func_080CD994(self, to, 0)); }
                if ((pg = PAGE(self)) == func_080CE864(F(self, void *, 0x90))) {
                    void *v = F(self, void *, 0x7C); i32 i = func_080CD994(self, from, 0);
                    func_080CBF38(v, i, ICONS, func_0800DCC0(hp), 1);
                }
            }
        }
        }
    }
    func_080CE4E0(F(self, void *, 0x90));
}
