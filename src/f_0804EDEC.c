#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Tile {
	u8 *tiles;
	u32 f4;
	i32 value;
	u8 flag;
	u8 pad[3];
} Tile;

void func_0804E5C8(u32 size, void *dest, u32 color);

void func_0804EDEC(u8 *self) {
	Tile *p;
	i32 i;
	i32 n;
	u8 k;
	i32 idx;

	if (*(u16 *)(self + 0x16) <= 1) {
		(*(u16 *)(self + 0x16))++;
		return;
	}
	n = *(u8 *)(self + 0x18) + 1;
	*(u8 *)(self + 0x18) = n;
	if ((u8)n > 2) {
		*(u8 *)(self + 0x18) = 0;
	}
	k = *(u8 *)(self + 0x18);
	idx = k + 2;
	if (idx > 2) {
		idx = k - 1;
	}
	{
		u32 base;
		u32 size;
		u16 *sz;
		u16 w;
		u16 h;

		base = idx * 4 + (u32)self;
		sz = (u16 *)&size;
		w = 4;
		h = 2;
		p = *(Tile **)((u8 *)base + 8);
		for (i = 6; i >= 0; i--) {
			u8 *dst = p->tiles;
			sz[0] = w;
			sz[1] = h;
			func_0804E5C8(size, dst + 4, 0);
			p->flag = (p->value != 0);
			p++;
		}
	}
	*(u8 *)(self + 0x19) = 1;
	*(u8 *)(self + 0x1A) = 1;
}
