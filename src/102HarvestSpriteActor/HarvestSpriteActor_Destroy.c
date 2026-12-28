#define HarvestSpriteActor_Destroy func_080337C0
#define HarvestSpriteActor_ClearFlag06AndQueueRefresh func_08033878
#define HarvestSpriteActor_GetIndexedConfigValue func_08033890
#define HarvestSpriteActor_HasNoAvailableTaskTarget func_080338B8
#define HarvestSpriteActor_ClearTaskSearchLatch func_08033910
#include "prelude.h"
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();
#undef EC
extern u16 D_080F1520[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);
i32 func_0809DDA0(i32,i32 *);
i32 func_080D30CC(void *,i32,i32);
i32 sub_0802004C(void *,i32,i32 *,i32);
i32 func_08023D44(void *,i32,u8);
i32 func_08023DB4(void *);
void HarvestSpriteActor_Destroy(void *p,i32 flags){
i32 pos[2];i32 state;void *q;
*(i32 *)((u8 *)p+20)=0x080E5D08;
state=*(i32 *)((u8 *)p+52);
func_08031F04(pos,p);func_0809DDA0(state,pos);
*(i32 *)((u8 *)p+20)=0x080E5690;
q=*(void **)((u8 *)p+16);
if(q)func_080D30CC(q,3,*(i32 *)((u8 *)*(void **)((u8 *)q+4)+8));
if(1&flags)func_08000608(p);
}

i32 HarvestSpriteActor_ClearTaskSearchLatch(void *);
void HarvestSpriteActor_ClearFlag06AndQueueRefresh(void *p);
extern u16 D_080F1520[];
u16 HarvestSpriteActor_GetIndexedConfigValue(void *p);
i32 sub_0801FEA8(i32 *,void *);
i32 func_0809E094(i32);
i32 func_08032E88(u8 *,i32,i32,i32 *,i32,i32);
i32 HarvestSpriteActor_HasNoAvailableTaskTarget(void *p);
