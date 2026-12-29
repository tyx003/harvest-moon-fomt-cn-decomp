/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { u32 w[4]; } Upload;
typedef struct { Upload *begin,*end,*unused,*cap; } UploadVec;
typedef struct { u32 data; u16 count,pad; } Res;
typedef struct { Res a,b,c,d; } Resources;
typedef struct { i16 x,y; u16 a; i16 b; u16 c; u32 d; u8 e,f; u32 g; u8 h; } Draw;
typedef struct { u32 y:8, affine:2, mode:2, mosaic:1, colors:1, shape:2, x:9, matrix:3, hflip:1, vflip:1, size:2; u32 tile:10, priority:2, palette:4, rest:16; } Oam;
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
UploadVec *SceneContext_GetTransferQueue(void*);
u8 *SceneContext_GetResourceQueue(void*);
void DmaTransfer_BuildCopyDescriptor(void*,u32,u32,u16);
void func_0805E634(void*);
void func_0805E6E0(void*,u32,u16,void*);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
void func_080D30D0(void*,void*,u16,void*);
void func_080D314C(void*,void*,u32);
#define getRes(OUT,obj,off) ({ u8 *p_=(obj)+(off); void *owner; u8 *vt; u32 idx; u8 **pp; u32 s; Resources *t; func_0805E634(p_); owner=*(void**)p_; vt=*(u8**)owner; idx=*(u16*)(p_+12); pp=(u8**)((obj)+(off)+4); s=idx*4; {u16 fr=*(u16*)(*pp+s); func_080D30D0((u8*)&tmp+HZ(fr),owner,fr,*(void**)(vt+16));} func_080D314C(&tmp,&tmp,32); &tmp; })
static inline i32 tileget(u8 *a){ return TilePaletteManager_TilePool_ResolveHandle(a,*(i32*)(a+4)); }
static inline i32 palget(u8 *a){ return TilePaletteManager_PalettePool_HandleToIndex(a,*(i32*)(a+4)); }
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline Upload *AllocElems(u32 n) { return n != 0 ? (Upload *)Allocate(n * 16) : 0; }
static inline Upload *UCopy(Upload *first, Upload *last, Upload *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline Upload *UFillN(u32 n, Upload *first, const Upload *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(Upload *first, Upload *last) { for (; first != last; first++) { } }
static inline void Deallocate(Upload *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(UploadVec *v, Upload *pos, u32 n, const Upload *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Upload *new_start = AllocElems(len);
    Upload *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile UploadVec*)v)->begin, pos, new_finish);
    if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; }
    else { new_finish = UFillN(n, new_finish, x); }
    { Upload *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { u32 cap = len * 16; cap += (u32)new_start; v->begin = new_start; v->end = new_finish; v->cap = (Upload *)cap; }
}
static inline void pushUpload(UploadVec *v, Upload *x) {
    if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; }
    else { FillInsert(v, v->end, 1, x); }
}
static inline Upload *MakeUpload(Upload *e,u32 s,u32 d,u16 z){ DmaTransfer_BuildCopyDescriptor(e,s,d,z); return e; }
static inline u32 ResSize(Res *r){ return r->data ? r->count : 0; }
static inline void PushC(Upload *r,UploadVec *v0,u32 p,u32 val,u32 n,u32 base){ UploadVec *v=v0; pushUpload(v,MakeUpload(r,p,(val<<5)+base,n)); }
static inline void initRes(Res *r){r->data=0;r->count=0;}
void func_0805DD08(u8 *obj) {
 Draw draw;
 struct{Resources res_,tmp_;}l;
#define res l.res_
#define tmp l.tmp_
 Oam sprite;
 u8 *out;
 u16 count;
 draw.x=0;draw.y=0;draw.a=0;draw.b=0;draw.c=0;draw.d=0;draw.e=0;draw.f=0;draw.g=0;draw.h=0;
initRes(&res.a);initRes(&res.b);initRes(&res.c);initRes(&res.d);
 if(*(i16*)(obj+0xada)>0) {
  res=*getRes(&tmp,obj,0xe8);
  draw=*(Draw*)(obj+0xfc);
  draw.x=12;draw.y=({i32 u=*(i16*)(obj+0xad4)<<4;u;})-({i32 t=(*(i16*)(obj+0xad6)<<4)-40;t;});
  draw.b=tileget(obj+0x13c);
  draw.a=palget(obj+0x144);
  draw.c=2;draw.h=1;
  {void*root=SceneContext_GetResourceQueue(obj);void*q0=(void*)res.a.data;void*qq=q0;u32 m=0;if(qq)m=res.a.count;func_0805E6E0(root,(u32)qq,m,&draw);}
 }
 
 if(*(u16*)(obj+0x14c)!=0) {
 UploadVec *vec; u32 tile;u32 data;
 res=*getRes(&tmp,obj,128);
 draw=*(Draw*)(obj+148);draw.x=232;draw.y=26;
 draw.b=tileget(obj+0x12c)+4;
 draw.a=palget(obj+0x134);
 draw.c=2;draw.h=1;
 {UploadVec*v=SceneContext_GetTransferQueue(obj);u32 p1=res.b.data;u32 val=tileget(obj+0x12c);PushC((Upload*)&tmp,v,p1,val,ResSize(&res.b),(MEM_VRAM + 0x10080));}
 {void*root=SceneContext_GetResourceQueue(obj);void*q0=(void*)res.a.data;void*qq=q0;u32 m=0;if(qq)m=res.a.count;func_0805E6E0(root,(u32)qq,m,&draw);}
 }
 if(*(u16*)(obj+0x14c)<=31) {
 UploadVec *vec; u32 tile;u32 data;
 res=*getRes(&tmp,obj,180);
 draw=*(Draw*)(obj+200);draw.x=232;draw.y=152;
 draw.b=tileget(obj+0x12c)+8;
 draw.a=palget(obj+0x134);
 draw.c=2;draw.h=1;
 {UploadVec*v=SceneContext_GetTransferQueue(obj);u32 p1=res.b.data;u32 val=tileget(obj+0x12c);PushC((Upload*)&tmp,v,p1,val,ResSize(&res.b),(MEM_VRAM + 0x10100));}
 {void*root=SceneContext_GetResourceQueue(obj);void*q0=(void*)res.a.data;void*qq=q0;u32 m=0;if(qq)m=res.a.count;func_0805E6E0(root,(u32)qq,m,&draw);}
 }
 sprite.affine=0;sprite.mode=0;sprite.mosaic=1;sprite.colors=0;sprite.shape=0;
 sprite.matrix=0;sprite.hflip=0;sprite.vflip=0;sprite.size=1;
 sprite.palette=(u16)palget(obj+0x124);
 sprite.rest=0;sprite.mosaic=1;
 --*(i16*)(obj+0x2ce);
 while(*(i16*)(obj+0x2ce)>=0) {
  sprite.priority=*(u16*)({i32 o_=*(i16*)(obj+0x2ce)*8;u8*b_=obj+0x154;b_+o_;});
  sprite.x=*(i16*)({i32 o_=*(i16*)(obj+0x2ce)*8;u8*b_=obj+334;b_+o_;});
  sprite.y=*(u8*)({i32 o_=*(i16*)(obj+0x2ce)*8;u8*b_=obj+0x150;b_+o_;});
  sprite.tile=(u16)(tileget(obj+0x11c)+*(i16*)({i32 o_=*(i16*)(obj+0x2ce)*8;u8*b_=obj+0x152;b_+o_;})*4);
  out=SceneContext_GetResourceQueue(obj);
  {u32 n=*out; if(n<=127) {
   u8 *dest;
   dest=out+(n*8+4);
   *(u32*)dest=*(u32*)&sprite;
   *(u16*)(dest+4)=*((u16*)&sprite+2);
   *out=n+1;
  }}
  --*(i16*)(obj+0x2ce);
 }
}
