#include "prelude.h"
#define PlayerActor_GetSelectedAnimal func_08031D34
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D30CC(void*,i32,void*);static inline u8 check(u32 id){u8 v=0;if(id-43<=26)v=1;return v;} i32 PlayerActor_GetSelectedAnimal(u8*p){u32 id=p[178];i32 yes=check(id);void*o;i32 result;if(yes==0)result=0;else{o=*(void**)p;result=func_080D30CC(o,id,(*(void***)o)[16]);}return result;}
