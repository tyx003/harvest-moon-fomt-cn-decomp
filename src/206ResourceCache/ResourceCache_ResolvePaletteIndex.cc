/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" int TilePaletteManager_PalettePool_HandleToIndex(void *, int);
struct Node { int color; Node *parent; Node *left; Node *right; unsigned key; int value; };
struct Less { bool operator()(const unsigned &a, const unsigned &b) const { return a < b; } };
struct Tree {
    Less comp;
    Node *header;
    Node *end() const { return header; }
    Node *find(const unsigned &k) {
        Node *y = header;
        Node *x = header->parent;
        while (x != 0) {
            if (!comp(x->key, k)) { y = x; x = x->left; }
            else x = x->right;
        }
        if (y == header || comp(k, y->key)) y = header;
        return y;
    }
};
struct Obj { int pad[5]; char sub[4]; Tree tree; };
struct Holder { Obj *o; };
extern "C" int func_080756D8(Holder *h, unsigned key) {
    Obj *o = h->o;
    unsigned k = key;
    Node *it = o->tree.find(k);
    bool found = it != o->tree.end();
    if (!found)
        return -1;
    return TilePaletteManager_PalettePool_HandleToIndex(o->sub, it->value);
}
