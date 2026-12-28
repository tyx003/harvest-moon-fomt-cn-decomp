#define HarvestSpriteActor_Destroy func_080337C0
#define HarvestSpriteActor_ClearFlag06AndQueueRefresh func_08033878
#define HarvestSpriteActor_GetIndexedConfigValue func_08033890
#define HarvestSpriteActor_HasNoAvailableTaskTarget func_080338B8
#define HarvestSpriteActor_ClearTaskSearchLatch func_08033910
#include "prelude.h"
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
void HarvestSpriteActor_Destroy(void *p,i32 flags);

i32 HarvestSpriteActor_ClearTaskSearchLatch(void *);
void HarvestSpriteActor_ClearFlag06AndQueueRefresh(void *p);
extern u16 D_080F1520[];
u16 HarvestSpriteActor_GetIndexedConfigValue(void *p);
i32 sub_0801FEA8(i32 *,void *);
i32 func_0809E094(i32);
i32 func_08032E88(u8 *,i32,i32,i32 *,i32,i32);
i32 HarvestSpriteActor_HasNoAvailableTaskTarget(void *p){
u8 out[8];i32 pos[2];i32 base;u8 *entry;u8 *result;i32 ok;
{u32 index=*((u8 *)p+0x30);entry=*(u8 **)((u8 *)p+0x38);entry+=index*8;}
if((u32)*entry<<28)return 0;
base=*(i32 *)p;
sub_0801FEA8(pos,p);
func_08032E88(out,*(i32 *)((u8 *)p+0x3c),base,pos,func_0809E094(*(i32 *)((u8 *)p+0x34)),*(i32 *)((u8 *)p+0x38));
result=out;ok=0;if(((u32)*result<<28)==0)ok=1;return ok;
}
