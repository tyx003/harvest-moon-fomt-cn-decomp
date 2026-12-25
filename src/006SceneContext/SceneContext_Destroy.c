/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#define SceneContext_AuxiliaryContainerDestroy func_08008A70
#define IntrusiveTaskList_Destroy func_080098E4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E5B4C[];
void IntrusiveTaskList_Destroy(void *, i32);
void SceneContext_AuxiliaryContainerDestroy(void *, i32);
void func_080CFAE4(void *);
void func_08000608(void *);

void SceneContext_Destroy(void *self, i32 flags) {
	u8 *p;
	u8 *t;
	void **q;
	void **it;
	void **end;
	void *v;

	*(i32 *)((u8 *)self + 4) = (i32)D_080E5B4C;
	t = *(u8 **)self;
	if (t != 0) {
		p = t;
		IntrusiveTaskList_Destroy(p + 0x494, 2);
		SceneContext_AuxiliaryContainerDestroy(p + 0x490, 2);
		q = (void **)(p + 0x24);
		end = q[1];
		it = *(void **)(p + 0x24);
		if (it != end) {
			do {
				it = (void **)((u8 *)it + 0x10);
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
