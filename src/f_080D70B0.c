/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_ExecuteDescriptors func_08008FEC
#define OamBuffer_CopyDmaAndReset func_0800986C
#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E4F7C[];
extern u8 D_080E4F88[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 DmaTransfer_ExecuteDescriptors(i32,i32);
i32 OamBuffer_CopyDmaAndReset(i32);
i32 func_08000528(i32); i32 func_0800050C(i32); i32 func_080D07C4(i32,void*); void func_080D7098(void);
i32 func_080D6FE4(void *p);
i32 func_080D6FD4(void*p);
static inline u32 maskInterrupts(u16 mask){return mask & func_08000528(mask);}
void *func_080D70B0(void*p,i32*a){
 void *prev;
 ((u32*)p)[5]=(u32)D_080E4F7C;*(i32*)p=*a;
 *(u16*)((u8*)p+4)=maskInterrupts(1);
 prev=*(void**)(MEM_IWRAM + 0x410);*(void**)(MEM_IWRAM + 0x410)=p;((void**)p)[2]=prev;
 ((u32*)p)[3]=(u32)D_080E4F88;((i32*)p)[4]=func_080D07C4(0,(void*)0x080D7099);
 func_0800050C(1);return p;
}
void *func_080D6EC4(void*p,i32 n,void*tail);
