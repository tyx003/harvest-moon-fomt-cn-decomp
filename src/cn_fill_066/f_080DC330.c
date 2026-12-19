#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 base[64]; i32 x; u16 y; u16 pad; i32 z; u8 a,b; u16 pad2;} ObjDC;
typedef struct {u16 a,b;u8 c;u8 pad[3];} TabDC;
extern TabDC D_080F0EE4[];
extern u8 D_080F0ED2[];
extern i32 D_080F0ED8[];
typedef struct __attribute__((packed)) {u8 v;} ByteDC;
extern void func_080A4438(ObjDC*,i32,u16,void*,i32,i32,ByteDC);
extern void func_080A41EC(ObjDC*,i32);
extern i32 func_080D30C8(void*,i32);
extern i32 func_080D099C(void);
extern i32 func_080D0688(i32,i32);
extern u32 func_080D0706(u32,u32);
extern void func_080DC4E0(void*,ObjDC*);
static inline void appendDC(u32 *list,ObjDC *p){void *d;if(*list<=4){d=(u8*)list+4+*list*80;if(d)func_080DC4E0(d,p);++*list;}}
static inline ByteDC mkDC(u8 v){ByteDC r;r.v=v;return r;}
static inline void makeDCC(ObjDC *p,void *owner,u8 flag,i32 n,i32 x,u16 y,i32 z){
i32 v;u16 id;
v=func_080D30C8(owner,(*(i32**)owner)[31]);
func_080A4438(p,v,flag?D_080F0EE4[n].b:D_080F0EE4[n].a,owner,6,29,(ByteDC){0});
p->x=x<<16;p->y=y;p->z=z;p->a=D_080F0EE4[n+(((u32)(u16)(u32)n)>>16)].c;p->b=1;
}
static inline void makeDC(ObjDC *p,void *owner,u8 flag,i32 n,i32 x,u16 y,i32 z){
i32 v;u16 id;
v=func_080D30C8(owner,(*(i32**)owner)[31]);
func_080A4438(p,v,flag?D_080F0EE4[n].b:D_080F0EE4[n].a,owner,6,29,mkDC(0));
p->x=x<<16;p->y=y;p->z=z;p->a=D_080F0EE4[n+(((u32)(u16)(u32)n)>>16)].c;p->b=1;
}
/* func_080DC330: spawns the scene's falling particles (leaves/petals).
 * Fills `list` (u32 count at +0, then 80-byte ObjDC entries) with one fixed
 * particle at (100, 300, depth 0x2666) plus four at random positions:
 * variant = func_080D099C()%3 picks the entry in D_080F0EE4 {animA, animB, byte c} =
 * (0,3,0xA8),(1,4,0xC8),(2,5,0xF0) - `flag` selects the animB set; x =
 * func_080D099C()%480, y from D_080F0ED2 {160,180,200}, depth from D_080F0ED8
 * {0x1999,0x3333,0x4CCC}. x is stored 16.16; byte a takes the table's c,
 * byte b = 1. Each particle is built by func_080A4438 (64-byte display
 * object, args 6/29), appended via the 80-byte copy func_080DC4E0, then the
 * temporary is destroyed with flags 2 (no func_080CFAE4). makeDC/makeDCC differ only
 * in how the trailing zero byte aggregate is spelled - both spellings are
 * load-bearing. */
u32 *func_080DC330(u32 *list,void *owner,u8 flag){
ObjDC obj;
u32 i;
*list=0;
makeDC(&obj,owner,flag,0,100,300,0x2666);
appendDC(list,&obj);
func_080A41EC(&obj,2);
for(i=0;i<=3;i++){
i32 variant;u32 x;u8 y;i32 z;variant=func_080D0688(func_080D099C(),3);
do{do{do{do{ x=func_080D0706(func_080D099C(),480); }while(0);}while(0);}while(0);}while(0);
y=D_080F0ED2[func_080D0688(func_080D099C(),3)];
z=D_080F0ED8[func_080D0688(func_080D099C(),3)];
makeDCC(&obj,owner,flag,variant,x,y,z);
appendDC(list,&obj);func_080A41EC(&obj,2);
}
return list;
}
