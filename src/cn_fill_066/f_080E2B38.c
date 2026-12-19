#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 *func_080E2B38(u32 *first,u32 *last,volatile u32 *value){i32 n; i32 half; u32 *mid; i32 less;n=last-first;while(1){if(n<=0)break;half=n>>1;mid=first+half;less=0;if(*mid<*value)less=1;if(less){first=mid+1;n=n-half-1;}else n=half;}return first;}
