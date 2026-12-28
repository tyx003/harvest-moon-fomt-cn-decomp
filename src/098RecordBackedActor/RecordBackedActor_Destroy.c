#include "prelude.h"
#define RecordBackedActor_Destroy func_080326F0
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(i32);
i32 func_08032794(void *,i32);
void func_080D30CC(void *,i32,void *);
void func_08000608(void *);
typedef struct {i16 a[4];} Pair329;
i32 func_08032748(i32 p);
Pair329 func_08032770(i16 *in);
void RecordBackedActor_Destroy(void *p,i32 flags){Pair329 r;Pair329 *q;void *owned;
*(i32*)((u8*)p+20)=0x080E5C68;
q=*(Pair329**)((u8*)p+48);
func_08031F04((i32*)&r,p);*q=r;
{u16 v=*(u16*)((u8*)p+34); *(u16*)((u8*)*(void**)((u8*)p+48)+8)=v;}
*(i32*)((u8*)p+20)=0x080E5690;
owned=*(void**)((u8*)p+16);
if(owned)func_080D30CC(owned,3,*(void**)((u8*)*(void**)((u8*)owned+4)+8));
if(1&flags)func_08000608(p);
}
void sub_08032404(void *p,u32 v);
