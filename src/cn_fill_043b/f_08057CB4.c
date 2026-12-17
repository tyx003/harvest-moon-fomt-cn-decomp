#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08057CF4(void*,u32); typedef struct __attribute__((packed)){u8 f:2;} PF; void func_08057CB4(void *o,u32 a){u8*p=o;p+=44;((PF*)p)->f++;func_08057CF4(o,a);}
