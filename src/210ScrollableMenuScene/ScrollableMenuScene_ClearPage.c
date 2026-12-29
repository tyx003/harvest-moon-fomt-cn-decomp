#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
i32 GetKeyFlags(void*);
void MusicPlaySongById(void*,i32);
i32 func_0806DF60(u8 *p);
void func_0806E474(u8 *p,i32 a,i32 b,i32 c,i32 d);
void func_080D30CC(void*,i32,void*);
static inline void destroy(void *p){if(p)func_080D30CC(p,3,F(F(p,void*,0x5b4),void*,8));}
static inline void replace(void **s,void *p){if(p!=*s)destroy(*s);*s=p;}
void func_080767C4(u8 *p){void **s=(void**)(p+8);void *z=0;replace(s,z);}
void func_080767F4(u8 *p,void **q);
