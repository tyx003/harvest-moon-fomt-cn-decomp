#include "prelude.h"
#undef EC

typedef struct N { struct N *next; i32 pad; struct N *child; } N;
typedef struct { i32 unk00; N *head; } CList;

void func_080D30CC(void *, i32, void *);
void func_080E4CAC(void *);
void func_080CFAE4(void *);
i32 func_080073E8(void *, i32);
i32 func_0800718C(void *, i32);
i32 func_08007C30(void *, i32);
i32 func_080079F0(void *, i32);
i32 func_08000608(void *);

void func_080CDBEC(void *arg0, i32 arg1)
{
    volatile struct { N *cur; N *end; } it;
    CList *elist;
    CList *list;
    N *e;
    N *cur;
    N *c;
    u8 *p;
    i32 x;

    elist = (CList *)((u8 *)arg0 + 0xC0);
    e = elist->head;
    it.cur = e->next;
    it.end = e;
    x = (i32)e->next ^ (i32)e;
    while ((-x | x) < 0)
    {
        c = it.cur->child;
        if (c != NULL)
            func_080D30CC(c, 3, *(void **)((u8 *)c->child + 0xC));
        cur = it.cur;
        it.cur = cur = cur->next;
        x = (i32)it.end ^ (i32)cur;
    }

    list = (CList *)((u8 *)arg0 + 0xC0);
    func_080E4CAC(list);
    if (list->head != NULL)
        func_080CFAE4(list->head);

    *(i32 *)((u8 *)arg0 + 0x1C) = 0x080E4E68;

    p = (u8 *)arg0 + 0x14;
    func_080073E8(p, *(i32 *)(p + 4));
    func_0800718C(p, 2);
    p -= 8;
    func_08007C30(p, *(i32 *)(p + 4));
    func_080079F0(p, 2);
    p = (u8 *)arg0 + 4;
    func_08007C30(p, *(i32 *)(p + 4));
    func_080079F0(p, 2);

    if (arg1 & 1)
        func_08000608(arg0);
}
