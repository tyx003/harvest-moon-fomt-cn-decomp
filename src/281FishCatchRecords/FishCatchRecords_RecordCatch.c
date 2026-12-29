#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct{u32 a,b;}E;static inline u32* field(void*p,i32 i){return (u32*)((u32)p+i*8);}i32 func_0809C7D0(void*base,i32 index,u32 value){i32 result;u32 *p,*q;u32 count;result=0;p=field(base,index);count=*p;if(count<=999999999U)*p=count+1;q=field((u8*)base+4,index);if(value>*q){*q=value;result=1;}return result;}
