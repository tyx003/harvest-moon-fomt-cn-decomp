#include "prelude.h"
void * func_080D314C(void *, const void *, u32);
i32 func_0802BFA4(i32);
#undef EC

extern u8 D_080E7834[];
void *func_080005D4(u32);
void func_080D30CC(void *, i32, void *);
void func_080D30C8(void *, void *);
void *func_08031E70(void *, void *, void *, i32, i32);
void *func_08037A58(void *, void *, void *);
typedef struct { u16 f0:10; u8 f1:6; u16 f2:10; u8 f3:6; u16 f4:10; } D;
static inline void initD(D*p,u16 a,u16 b,u16 c,u16 d,u16 e){p->f0=a;p->f1=b;p->f2=c;p->f3=d;p->f4=e;}
static inline void setF0(D*p,u16 a,i32*zp){u16 aa=a; *zp=0; p->f0=aa;}
static inline void initR(D*p,u16 b,u16 c,u16 d,u16 e){p->f1=b;p->f2=c;p->f3=d;p->f4=e;}
void func_080ACED4(u8 *self, i32 idx)
{
	u8 *base = self + 8;
	void **slot = (void **)(base + idx * 4);
	void *obj = *slot;
	void *result;
	D *p;
	D *q;
	u8 *b;
	u8 buf[8];
	u8 desc[8];
	u32 v;
	i32 z;
	i32 x;
	if (obj) {
		func_080D30CC(obj, 3, *(void **)(*(u8 **)((u8 *)obj + 0x14) + 8));
		*slot = 0;
	}
	result = (void*)(((u32)(u16)z) >> 16);
	switch (idx - 0x5E) {
	case 0:
		result = (void *)func_0802BFA4((i32)self);
		break;
	case 1: case 2: case 3:
		{void *r = func_080005D4(0x30);
		p = (D *)desc; do{}while(0); do{setF0(p,0x234,&z);}while(0); v=0; initR(p,v,z,z,z);
		b = buf;
		func_080D314C(b, p, 6);
		b[6] = v;
		func_08031E70(r, self, buf, 2, z);
		*(void **)((u8 *)r + 0x14) = D_080E7834; result = r;}
		break;
	case 4: case 5:
		x = (i32)(func_080005D4(0x18));
		q = (D *)buf;
		{u16 t = 0x234; q->f0 = t;}
		q->f1 = 0;
		q->f2 = 0;
		q->f3 = 0;
		q->f4 = 0;
		result = func_08037A58((void *)x, self, q);
		break;
	}
	if (result) {
		{ u8 *a = self + 8; i32 o = idx * 4 ; *(void **)(a + o) = result; }
		func_080D30C8(result, *(void **)(*(u8 **)((u8 *)result + 0x14) + 0x10));
	}
}
