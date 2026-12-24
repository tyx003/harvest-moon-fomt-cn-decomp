/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080D6570 (matched), with its names changed by decomp.wtf */
typedef struct {u32 a,b;} Entry;
typedef struct {Entry *begin,*end;u32 unused;Entry *cap;} Vec;
i32 TilePaletteManager_TilePool_Construct(void *);
i32 TilePaletteManager_Unresolved_080079F0(void *,i32);
i32 TilePaletteManager_TilePool_ReleaseHandle(void *,i32);
i32 TilePaletteManager_Unresolved_08007CE0(void *,i32);
void *func_080CFA7C(i32);
void *func_080D3378(i32);
void func_080CFAE4(void *);
static inline void *allocEntries(u32 n,u32 *bytes) {
 void *p;
 if(n) {u32 size=n*8;p=func_080CFA7C(size);*bytes=size;if(!p)p=func_080D3378(size);}
 else {p=0;*bytes=0;} return p;
}
void func_080D6EE4(Vec *v,u32 n) {
 if((u32)(v->cap-v->begin)<n) {
 i32 count=v->end-v->begin;
 u32 bytes; Entry *result;
 if(v->begin) {
 Entry *src=v->begin,*end=v->end;
 Entry *p,*start;
 start=allocEntries(n,&bytes);p=start;
 for(;src!=end;src++,p++) {
 if(p) {TilePaletteManager_TilePool_Construct(p);p->b=TilePaletteManager_Unresolved_08007CE0(p,src->b);}
 }
 result=start;
 {Entry *last=v->end;Entry *cur=v->begin;
 for(;cur!=last;cur++) {TilePaletteManager_TilePool_ReleaseHandle(cur,cur->b);TilePaletteManager_Unresolved_080079F0(cur,2);}
 }
 if(v->begin)func_080CFAE4(v->begin);
 }else {result=allocEntries(n,&bytes);}
 {Entry *end=(Entry *)(count*8+(u32)result); Entry *cap=(Entry *)(bytes+(u32)result); v->begin=result;v->end=end;v->cap=cap;}
 }
}
