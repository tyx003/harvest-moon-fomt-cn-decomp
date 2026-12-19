#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

/* Red-black tree erase rebalance (SGI STL _Rb_tree_rebalance_for_erase).
 * Node layout: u8 colour +0 (0 = red, 1 = black), parent +4, left +8,
 * right +0xC.  Unlinks node z, splicing its in-order successor into z's
 * place (and swapping the two colour bytes) when z has two children; keeps
 * *root, *leftmost and *rightmost valid when they pointed at z; then, if a
 * black node left the tree, repairs the black-height with recolourings and
 * rotations.  Returns the node that was actually taken out of the tree
 * (z itself, or the successor that was moved into z's slot). */
M2C_UNK func_080E1910(u8 *, u8 **);                  /* RotateLeft(node, &root) */
M2C_UNK func_080E1948(u8 *, u8 **);                  /* RotateRight(node, &root) */

u8 *func_080E1D9C(u8 *z, u8 **root, u8 **leftmost, u8 **rightmost) {
    i8 *wRightBlack;   /* sibling's outer child, blackened by the final rotation */
    i8 *wLeftBlack;    /* sibling's outer child in the mirrored case */
    u8 *zRight;
    u8 *parentLeft;    /* x_parent->left */
    u8 *zLeft;
    u8 *zParent;
    u8 *yParent;
    u8 *sibRight;      /* w->right, tested red in the x-left case */
    u8 *mirrorInner;   /* sibling's inner child, tested red in the mirrored case */
    u8 *sibLeft;       /* w->left, tested red in the x-left case */
    u8 *mirrorOuter;   /* sibling's outer child in the mirrored case */
    u8 *minWalk;
    u8 *maxWalk;
    u8 *w;             /* x's sibling while rebalancing (x is a left child) */
    u8 *wMirror;       /* sibling in the mirrored (x is right child) case */
    u8 *x_parent;
    u8 *x;
    u8 *y;             /* node actually unlinked (z, or its successor) */
    u8 colorSwap;
    u8 colorW;
    u8 colorMirror;

    /* Find y, the node actually unlinked, and x, its replacement child:
     * y is z unless z has two children, then y is z's successor. */
    y = z;
    zLeft = M2C_FIELD(y, u8 **, 8);
    if (zLeft != NULL) {
        zRight = M2C_FIELD(y, u8 **, 0xC);
        if (zRight == NULL) {
            x = zLeft;
        } else {
            y = zRight;
            while (M2C_FIELD(y, u8 **, 8) != NULL) {
                y = M2C_FIELD(y, u8 **, 8);
            }
            goto block_6;
        }
    } else {
block_6:
        x = M2C_FIELD(y, u8 **, 0xC);
    }
    if (y != z) {
        /* Two children: move the successor y into z's position. */
        M2C_FIELD(M2C_FIELD(z, u8 **, 8), u8 **, 4) = y;
        M2C_FIELD(y, u8 **, 8) = (u8 *) M2C_FIELD(z, u8 **, 8);
        if (y != M2C_FIELD(z, u8 **, 0xC)) {
            x_parent = M2C_FIELD(y, u8 **, 4);
            if (x != NULL) {
                M2C_FIELD(x, u8 **, 4) = x_parent;
            }
            M2C_FIELD(M2C_FIELD(y, u8 **, 4), u8 **, 8) = x;
            M2C_FIELD(y, u8 **, 0xC) = (u8 *) M2C_FIELD(z, u8 **, 0xC);
            M2C_FIELD(M2C_FIELD(z, u8 **, 0xC), u8 **, 4) = y;
        } else {
            x_parent = y;
        }
        if (*root == z) {
            *root = y;
        } else {
            zParent = M2C_FIELD(z, u8 **, 4);
            if (M2C_FIELD(zParent, u8 **, 8) == z) {
                M2C_FIELD(zParent, u8 **, 8) = y;
            } else {
                M2C_FIELD(zParent, u8 **, 0xC) = y;
            }
        }
        M2C_FIELD(y, u8 **, 4) = (u8 *) M2C_FIELD(z, u8 **, 4);
        colorSwap = M2C_FIELD(y, u8 *, 0);
        M2C_FIELD(y, u8 *, 0) = M2C_FIELD(z, u8 *, 0);
        M2C_FIELD(z, u8 *, 0) = colorSwap;
        y = z;
    } else {
        /* One child (or none): just splice x into y's place, and keep the
         * leftmost / rightmost caches pointing at a real node. */
        x_parent = M2C_FIELD(y, u8 **, 4);
        if (x != NULL) {
            M2C_FIELD(x, u8 **, 4) = x_parent;
        }
        if (*root == y) {
            *root = x;
        } else {
            yParent = M2C_FIELD(y, u8 **, 4);
            if (M2C_FIELD(yParent, u8 **, 8) == y) {
                M2C_FIELD(yParent, u8 **, 8) = x;
            } else {
                M2C_FIELD(yParent, u8 **, 0xC) = x;
            }
        }
        if (*leftmost == z) {
            if (M2C_FIELD(z, u8 **, 0xC) == NULL) {
                *leftmost = M2C_FIELD(z, u8 **, 4);
            } else {
                minWalk = x;
                if (M2C_FIELD(minWalk, i32 *, 8) != 0) {
                    do {
                        minWalk = M2C_FIELD(minWalk, u8 **, 8);
                    } while (M2C_FIELD(minWalk, i32 *, 8) != 0);
                }
                *leftmost = minWalk;
            }
        }
        if (*rightmost == z) {
            if (M2C_FIELD(z, u8 **, 8) == NULL) {
                *rightmost = M2C_FIELD(z, u8 **, 4);
            } else {
                maxWalk = x;
                if (M2C_FIELD(maxWalk, i32 *, 0xC) != 0) {
                    do {
                        maxWalk = M2C_FIELD(maxWalk, u8 **, 0xC);
                    } while (M2C_FIELD(maxWalk, i32 *, 0xC) != 0);
                }
                *rightmost = maxWalk;
            }
        }
    }
    if (*y == 0) {
        /* Unlinked node was red: the black height cannot have changed. */
    } else {
        /* Black node removed: climb from x, recolouring and rotating, until
         * a red node or the root absorbs the extra black. */
        while ((x != *root) && ((x == NULL) || (*x == 1))) {
            parentLeft = M2C_FIELD(x_parent, u8 **, 8);
            if (x == parentLeft) {
                w = M2C_FIELD(x_parent, u8 **, 0xC);
                colorW = *w;
                if (colorW == 0) {
                    *w = 1;
                    M2C_FIELD(x_parent, u8 *, 0) = colorW;
                    func_080E1910(x_parent, root);
                    w = M2C_FIELD(x_parent, u8 **, 0xC);
                }
                sibLeft = M2C_FIELD(w, u8 **, 8);
                if (((sibLeft != NULL) && (*sibLeft != 1)) || ((sibRight = M2C_FIELD(w, u8 **, 0xC), (sibRight != NULL)) && (*sibRight != 1))) {
                    if ((M2C_FIELD(w, u8 **, 0xC) == NULL) || (*M2C_FIELD(w, u8 **, 0xC) == 1)) {
                        if (sibLeft != NULL) {
                            *sibLeft = 1;
                        }
                        M2C_FIELD(w, u8 *, 0) = 0;
                        func_080E1948(w, root);
                        w=M2C_FIELD(x_parent, u8 **, 0xC);
                    }
                    *w = M2C_FIELD(x_parent, u8 *, 0);
                    M2C_FIELD(x_parent, u8 *, 0) = 1;
                    wRightBlack = M2C_FIELD(w, i8 **, 0xC);
                    if (wRightBlack != NULL) {
                        *wRightBlack = 1;
                    }
                    func_080E1910(x_parent, root);
                } else {
                    *w=0;
                    x=x_parent;
                    x_parent=M2C_FIELD(x,u8 **,4);
                    continue;
                }
            } else {
                wMirror = parentLeft;
                colorMirror = *wMirror;
                if (colorMirror == 0) {
                    *wMirror = 1;
                    M2C_FIELD(x_parent, u8 *, 0) = colorMirror;
                    func_080E1948(x_parent, root);
                    wMirror = M2C_FIELD(x_parent, u8 **, 8);
                }
                mirrorOuter = M2C_FIELD(wMirror, u8 **, 0xC);
                if (((mirrorOuter == NULL) || (*mirrorOuter == 1)) && ((mirrorInner = M2C_FIELD(wMirror, u8 **, 8), (mirrorInner == NULL)) || (*mirrorInner == 1))) {
                    *wMirror = 0;
                    x=x_parent;
                    x_parent=M2C_FIELD(x,u8 **,4);
                    continue;
                }
                if ((M2C_FIELD(wMirror, u8 **, 8) == NULL) || (*M2C_FIELD(wMirror, u8 **, 8) == 1)) {
                    if (mirrorOuter != NULL) {
                        *mirrorOuter = 1;
                    }
                    M2C_FIELD(wMirror, u8 *, 0) = 0;
                    func_080E1910(wMirror, root);
                    wMirror=M2C_FIELD(x_parent, u8 **, 8);
                }
                *wMirror = M2C_FIELD(x_parent, u8 *, 0);
                M2C_FIELD(x_parent, u8 *, 0) = 1;
                wLeftBlack = M2C_FIELD(wMirror, i8 **, 8);
                if (wLeftBlack != NULL) {
                    *wLeftBlack = 1;
                }
                func_080E1948(x_parent, root);
            }
            break;
        }
        if (x != NULL) {
            *x = 1;
        }
    }
    return y;
}
