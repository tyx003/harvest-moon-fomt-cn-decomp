#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
typedef struct {i32 a,b;} Pair;
void func_0806D77C(Pair *out,void *obj){void *p=F(obj,void*,4); i32 b=F(p,i32,24);i32 a=F(p,i32,20);out->a=a;out->b=b;}
i32 GetKeyFlags(void*);
void MusicPlaySongById(void*,i32);
i32 func_0806DF60(u8 *p);
void func_0806E474(u8 *p,i32 a,i32 b,i32 c,i32 d);
i32 func_08000360(i32);
i32 InitStartMenu(i32,i32,u8);
extern u8 D_080E7AE4[];
void *func_08069CA4(void *p,i32 *q,i32 a,u8 b);
