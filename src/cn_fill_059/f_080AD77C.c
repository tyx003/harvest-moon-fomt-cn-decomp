#include "prelude.h"
#undef EC

typedef struct {u32 words[8];} Copy32;
void func_080AD740(Copy32 *out, Copy32 **in);
typedef struct {void *vt; u8 pad[28]; u16 value; u8 rest[14];} Temp48;
extern u8 D_0852D9E0[];
void InitArchiveIndex(void *, void *);
u16 func_080AD758(void);
typedef struct {u32 a; u16 b,c; u32 d,e,f; u8 g;} Init24;
void func_080AD77C(Init24 *p) {p->a=0;p->b=256;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;}
void *sub_080005E8(u32);
typedef struct {void *a,*b,*c; void (*first)(void*,void*,u32); void (*second)(void*,void*,u32);} VT;
void func_080AD668(void **out,u32 n);
