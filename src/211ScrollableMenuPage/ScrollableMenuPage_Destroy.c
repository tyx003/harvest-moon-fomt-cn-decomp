#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E6FB8[];
void func_08075A48(void *object, i32 arg);
void func_080CFAE4(void *block);
void func_08000608(void *object);

void func_08076A44(void *self, i32 flags) {
	u8 *t;
	u8 *p;
	void **q;
	void **it;
	void **end;
	void *v;

	*(i32 *)((u8 *)self + 0x5B4) = (i32)D_080E6FB8;
	q = (void **)((u8 *)self + 0x5A4);
	end = q[1];
	it = *(void **)((u8 *)self + 0x5A4);
	if (it != end) {
		do {
			it = (void **)((u8 *)it + 0x10);
		} while (it != end);
	}
	v = *q;
	if (v != 0) {
		func_080CFAE4(v);
	}
	q = (void **)((u8 *)self + 0x594);
	end = q[1];
	it = *(void **)((u8 *)self + 0x594);
	if (it != end) {
		do {
			it = (void **)((u8 *)it + 0x10);
		} while (it != end);
	}
	v = *q;
	if (v != 0) {
		func_080CFAE4(v);
	}
	t = *(u8 **)((u8 *)self + 4);
	if (t != 0) {
		p = t;
		func_08075A48(p + 0x28, 2);
		q = (void **)(p + 0x18);
		end = q[1];
		it = *(void **)(p + 0x18);
		if (it != end) {
			do {
				it = (void **)((u8 *)it + 0x40);
			} while (it != end);
		}
		v = *q;
		if (v != 0) {
			func_080CFAE4(v);
		}
		func_08000608(p);
	}
	if ((flags & 1) != 0) {
		func_08000608(self);
	}
}
