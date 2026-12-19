#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Pair { u8 key[2]; u8 pad[2]; u8 value; u8 pad2[3]; } Pair;
typedef struct Node { u32 color; struct Node *parent, *left, *right; Pair data; } Node;
typedef struct Tree { u32 unused; Node *head; u32 count; } Tree;
void *func_080CFA7C(i32);
void *func_080D3378(i32);
void func_080E1980(void *, void *);
static inline i32 lessPair(u8 *a, u8 *b) {
    return (a[0] < b[0]) || (b[0] >= a[0] && a[1] < b[1]);
}
static inline Node *createNode(Pair *data) {
    Node *n = func_080CFA7C(24);
    Pair *p;
    if (!n) n = func_080D3378(24);
    p = &n->data;
    if (p) {
        *(u32 *)p = *(u32 *)data;
        p->value = data->value;
    }
    return n;
}
Node **func_080E2644(Node **out, void *tree, Node *child, void *arg3, Pair *data, i32 mode) {
    Node *n;
    Node *head;
    Pair *value = data;
    Node *parent = arg3;
    if (parent == (*(Node **)((u8 *)tree + 4)) || (!mode && (child || lessPair(value->key, parent->data.key)))) {
        n = createNode(value);
        (*(Node **)((u8 *)parent + 8)) = n;
        head = (*(Node **)((u8 *)tree + 4));
        if (parent == head) {
            (*(Node **)((u8 *)parent + 4)) = n;
            (*(Node **)((u8 *)tree + 4))->right = n;
        } else if (parent == head->left) {
            head->left = n;
        }
    } else {
        n = createNode(value);
        (*(Node **)((u8 *)parent + 12)) = n;
        head = (*(Node **)((u8 *)tree + 4));
        if (parent == head->right) head->right = n;
    }
    n->parent = parent;
    n->left = 0;
    n->right = 0;
    func_080E1980(n, &(*(Node **)((u8 *)tree + 4))->parent);
    (*(u32 *)((u8 *)tree + 8))++;
    *out = n;
    return out;
}
