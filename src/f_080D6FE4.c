/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_ExecuteDescriptors func_08008FEC
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 DmaTransfer_ExecuteDescriptors(i32,i32);
i32 func_080D6FE4(void *p){i32 a,b,c,i,empty; i32 *v;v=*(i32**)((u8*)p+12);empty=0;a=v[0];b=v[1];if(a==b)empty=1;if(!empty){DmaTransfer_ExecuteDescriptors(a,a+((b-a)>>4)*16);i=v[0];c=*(i32*)&i;b=v[1];if(c!=b){do{i+=16;}while(i!=b);}v[1]=c;}return 0;}
