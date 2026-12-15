#include "prelude.h"
#undef EC

u32 func_080AB1C0(i32);u32 func_080AB264(u8 *table,u32 count){u32 value=func_080AB1C0(100);u32 i=0;u32 sum=table[0];while(value>=sum){i++;if(i<count){sum+=table[i*4];}else{i=0;break;}}return i;}
