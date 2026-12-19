#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct RBNode {
    u8 color;
    u8 pad[3];
    struct RBNode *parent;
    struct RBNode *left;
    struct RBNode *right;
} RBNode;

void func_080E1910(RBNode *node, RBNode **tree);
void func_080E1948(RBNode *node, RBNode **tree);

void func_080E1980(RBNode *node, RBNode **tree) {
    RBNode *uncle;

    node->color = 0;
    while (node != *tree && node->parent->color == 0) {
        if (node->parent == node->parent->parent->left) {
            uncle = node->parent->parent->right;
            if (uncle != NULL && uncle->color == 0) {
                node->parent->color = 1;
                uncle->color = 1;
                node->parent->parent->color = 0;
                node = node->parent->parent;
            } else {
                if (node == node->parent->right) {
                    node = node->parent;
                    func_080E1910(node, tree);
                }
                node->parent->color = 1;
                node->parent->parent->color = 0;
                func_080E1948(node->parent->parent, tree);
            }
        } else {
            uncle = node->parent->parent->left;
            if (uncle != NULL && uncle->color == 0) {
                node->parent->color = 1;
                uncle->color = 1;
                node->parent->parent->color = 0;
                node = node->parent->parent;
            } else {
                if (node == node->parent->left) {
                    node = node->parent;
                    func_080E1948(node, tree);
                }
                node->parent->color = 1;
                node->parent->parent->color = 0;
                func_080E1910(node->parent->parent, tree);
            }
        }
    }
    (*tree)->color = 1;
}
