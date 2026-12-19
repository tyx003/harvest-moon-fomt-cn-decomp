#include "prelude.h"
#include "gbaio.h"
#undef EC

extern i32 D_08117894[];
void func_080CB944(i32 *out,void *unused,int index);
void *func_080CFA08(i32); void *sub_080D3C0C(i32); void func_080CFA70(void*);
void sub_080D3960(void*,i32,void*);
extern u8 D_080E8618[];
void *func_080CA5C4(void *p,int a);
void func_080CA5B8(void*); void func_080CA670(void*,void*,int,int,int,int,int);
extern u32 D_08118A44[];
static inline void *tile(u8 *pos){int y; int x; y=pos[1]<<6; x=pos[0]*2; x+=(int)(MEM_VRAM + 0xF080); return (void*)(y+x);}
void func_080CCCE4(u8 *p){u32 pos; u32 v; func_080CA5B8(p+0x280); v=*D_08118A44; {u8 x=v+15;pos=(v&0xffffff00)|x;} func_080CA670(p,tile((u8*)&pos),0x54,2,1,0,32);}
typedef struct Node {struct Node *next,*prev; u8 *obj;} Node;
void func_080CA77C(u8 *p);
