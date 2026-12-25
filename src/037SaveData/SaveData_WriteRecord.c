/* HMcn semantic names: generated ABI aliases */
#define SaveData_WriteRecord func_08011590
#include "prelude.h"
#include "gbaio.h"

i32 D_080006A4(i32,i32,void*,i32);i32 D_08011568(u8*,i32);
i32 SaveData_WriteRecord(void *arg0,i32 arg1,i32 arg2){
i32 r7,r5,r4,r8,r6,sp0,sp4,v,flag;
r4=arg2;r8=*(i32*)&r4;r5=arg1;r7=(i32)arg0;r6=0x34F4;sp0=r6;
if((u8)D_080006A4(r5,r4,&sp0,4)==0){v=*(u16*)(MEM_IWRAM + 0x400);flag=0x10000;goto fail;}
r4+=4;if((u8)D_080006A4(r5,r4,(void*)r7,r6)==0){v=*(u16*)(MEM_IWRAM + 0x400);flag=0x20000;goto fail;}
r4=0x34F8+r8;sp4=D_08011568((u8*)r7,r6);
if((u8)D_080006A4(r5,r4,&sp4,4))return 0;
v=*(u16*)(MEM_IWRAM + 0x400);flag=0x30000;
fail:return v|flag;
}
