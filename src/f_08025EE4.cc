/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
/* Writes a three-axis motion vector into obj->motion (+0x88): [1]=x, [2]=y, [5]=speed. */
static inline void set_motion(i32 *motion, i32 x, i32 y, i32 speed) {
	motion[1] = x;
	motion[2] = y;
	motion[5] = speed;
}

/* Three bytes filled in by func_0800F084 and read back as a little-endian 24-bit id. */
struct PackedId261 { u8 a, b, c; } __attribute__((packed));

void func_0800E0D0(void *);
void func_0800E0DC(void *, i32);
void func_0800E128(void *, i32);
i32 func_0800E178(void *);
i32 func_0800E174(void *);
i32 func_0800F07C(void *);
void *func_0800F084(void *, void *);
i32 func_0800F0C8(void *);
i32 func_0800B104(void *, i32);
void func_0800B234(void *, i32);
void func_0800F3F8(void *, i32);
void func_0800F508(void *);
void func_0802A31C(void *);
u8 SoundManager_Unresolved_08008CD8(i32);
void SoundManager_PlaySongById(i32, i32);

typedef struct IdList261 { i32 *begin, *end; } IdList261;

/* obj+0x00: object with a table at +0x14c, obj+0x20: mode, obj+0x34/+0x38: owners of
   the +0x54 tables, obj+0x3c: state byte, obj+0x88: motion vector.
   item: the entity whose id is decoded and then looked up in the owners' tables. */
void func_08025EE4(u8 *obj, i32 *item, u8 playSound)
{
	struct PackedId261 bytes; u8 *bp, *bp2;
	i32 id, low;      /* id: 24-bit value from bytes, low: a | (b << 8) */
	i32 zero;
	volatile i32 itemCopy;
	u8 key, keyA, keyB;
	void *owner;
	i32 *it, *end, found;
	IdList261 *list;

	func_0800E0D0(&key);

	/* 0: item id is a packed 3-byte value, 1: it is a plain i32. Either way the
	   resulting key byte ends up in `key`. */
	switch (func_0800F07C(item)) {
	case 0:
		/* *bp++ for the first two bytes keeps the one in-place +1, while the
		   third byte needs its own base to stay a fresh sp+2. */
		func_0800E0DC(&keyA, (func_0800F084(&bytes, item),
			(bp = (u8 *)&bytes, low = *bp++,
			 id = (*bp << 8) | low,
			 bp2 = (u8 *)&bytes + 2, (*bp2 << 16) | id)));
		key = keyA;
		break;
	case 1:
		func_0800E128(&keyB, func_0800F0C8(item));
		key = keyB;
		break;
	}

	/* Register the key with both owners' tables when the first owner does not know it. */
	owner = *(u8 **)(obj + 0x34) + 0x54;
	if (func_0800E178(&key) && !(u8)func_0800B104(owner, func_0800E174(&key)))
		func_0800B234(owner, func_0800E174(&key));

	/* Hand the item to the second owner's table. */
	func_0800F3F8(*(u8 **)(obj + 0x38) + 0x54, (itemCopy = *item, *item));
	if (playSound)
		func_0800F508(*(u8 **)(obj + 0x38) + 0x54);

	func_0802A31C(obj);
	{
		u8 *state = obj + 0x3c;
		zero = 0;
		*state = 17;
	}

	/* Push the motion vector selected by the mode. */
	switch (obj[0x20]) {
	case 2: set_motion((i32 *)(obj + 0x88), -0xa0000, zero, 0xc0000); break;
	case 3: set_motion((i32 *)(obj + 0x88),  0xa0000, zero, 0xc0000); break;
	case 1: set_motion((i32 *)(obj + 0x88),  zero, -0xa0000, 0xc0000); break;
	case 0: set_motion((i32 *)(obj + 0x88),  zero,  0xa0000, 0xc0000); break;
	}

	/* Pick the first id the sound system accepts, else the last one, and play it. */
	list = ((IdList261 *(*)(void *))(*(i32 *)(**(u8 ***)obj + 0x14c)))(*(void **)obj);
	it = list->begin;
	end = list->end;
	while (it != end) {
		if (!SoundManager_Unresolved_08008CD8(*it)) {
			found = *it;
			goto play;
		}
		++it;
	}
	found = end[-1];
play:
	SoundManager_PlaySongById(found, 0x6a);
}
}
