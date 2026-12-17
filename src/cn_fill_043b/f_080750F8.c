#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080005D4(i32 arg);
void *func_08070A40(i32 a, void *b, i32 c);
void *func_08071014(i32 a, void *b, i32 c);
void *func_08071F34(i32 a, void *b, i32 c);
void func_080767F4(void *a, void **b);
void func_080D30CC(void *a, i32 b, void *c);

static inline void assign(void **p,void *v){if(v!=*p && *p)func_080D30CC(*p,3,*(void **)(*(u8 **)((u8 *)*p+0x5B4)+8));*p=v;}
static inline void *release(void **p){void *v=*p;*p=0;return v;}
void func_080750F8(u8 *arg0, i32 arg1) {
    void *owned = NULL;
    void *temp;
    void *result;
    void **p;

    switch (arg1) {
    case 0:
        assign(&owned,func_08070A40(func_080005D4(0x42FC), arg0, *(i32 *)(arg0 + 0x120)));
        break;
    case 1:
        assign(&owned,func_08071014(func_080005D4(0x4994), arg0, *(i32 *)(arg0 + 0x120)));
        break;
    case 2:
        assign(&owned,func_08071F34(func_080005D4(0x816C), arg0, *(i32 *)(arg0 + 0x120)));
        break;
    }
    result=owned;
    owned=NULL;
    temp=result;
    func_080767F4(arg0, &temp);
    if (owned != NULL) {
        func_080D30CC(owned, 3, *(void **)(*(u8 **)((u8 *)owned + 0x5B4) + 8));
    }
}
