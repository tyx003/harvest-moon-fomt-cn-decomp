#include "prelude.h"
#include "gbaio.h"
#undef EC

extern i32 D_08117894[];
void func_080CB944(i32 *out,void *unused,int index);
void *func_080CFA7C(i32); void *func_080D3378(i32); void func_080CFA70(void*);
void sub_080D3960(void*,i32,void*);
extern u8 D_080E79FC[];
typedef struct {void **n;int unused;} ListInit;
static inline ListInit initList(void){ListInit r; volatile int dummy[2];void **n=func_080CFA7C(12);if(!n)n=func_080D3378(12);n[0]=n;n[1]=n;r.n=n;return r;}
void *func_080CA5C4(void *p,int a){u8 *q; void **n; *(void**)((u8*)p+0x210)=D_080E79FC; *(int*)p=a; q=(u8*)p+4; *(void**)(q+4)=0; n=initList().n; *(void**)(q+4)=n; return p;}
void func_080CA5B8(void*); void func_080CA670(void*,void*,int,int,int,int,int);
extern u32 gFirstItemSlotTilemapPos[];
static inline void *tile(u8 *pos){int y=pos[1]<<6; u8 *x=(u8*)(MEM_VRAM + 0xF080)+pos[0]*2; return x+y;}
void func_080CCCE4(u8 *p);
typedef struct Node {struct Node *next,*prev; u8 *obj;} Node;
void func_080CA77C(u8 *p);
