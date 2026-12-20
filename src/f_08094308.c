#include "prelude.h"
void func_08094438(void *, void *, void *, u32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08009AFC(void *);
i32 func_0800E4C0(void *);
i32 func_0809E504();
void func_080A043C(void *);
void func_08094458(void *unused, u8 *dest, u8 *src);

void func_08094308(void *self) {
	i32 *p;
	i32 a;
	i32 b;
	i32 c;
	i32 d;
	i32 e;
	void *f;
	u8 *g;

	a = *(i32 *)((u8 *)self + 4);
	p = (i32 *)((u8 *) * (void **)self + 0x21CC);
	b = p[0];
	c = p[1];
	d = func_08009AFC((u8 *) * (void **)self + 0x14);
	e = func_0800E4C0((u8 *) * (void **)self + 0x1BD8);
	func_080A043C((u8 *) * (void **)self + 0x1CD4);
	f = (void *)func_0809E504();
	g = (u8 *) * (void **)self + 0x21DC;
	*(i32 *)((u8 *)self + 0xC) = b;
	*(i32 *)((u8 *)self + 0x10) = c;
	func_08094458(self, (u8 *)(a + 0), (u8 *)d);
	func_08094458(self, (u8 *)(a + 8), (u8 *)e);
	func_08094458(self, (u8 *)(a + 0x10), (u8 *)f);
	a += 0x18;
	func_08094438(self, (void *)a, g, 4);
}
