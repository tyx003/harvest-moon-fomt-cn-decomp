#define HarvestSpriteController_Draw func_0803487C
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { void *p0; void *p4; i32 w8; u16 hC; } SubB4;
typedef struct { u8 pad0[0x8C]; i32 w8C; i32 w90; i32 w94; u16 h98; u16 h9A; u8 f9C[0x18]; SubB4 sb4; u8 padC4[0x08]; i16 xC; i16 yC; u16 hD0; } Obj08034AFC;
typedef struct { void *vec; i32 w8; } Pair08034AFC;
typedef struct { i32 a; i32 b; void *src; u16 count; u16 pad; u8 misc[0x10]; } Anim08034AFC;
typedef struct { void *vec; i32 w4; i32 w8; i16 sC; i16 sE; } Arg08034AFC;
void func_08032424(void *object, void *arg);
void func_080A4244(void *object, void *vec, void *desc);
void func_080A437C(void *object, void *arg1, i32 arg2);
inline static void SetPair(Pair08034AFC *p, void *v, i32 w) { p->vec = v; p->w8 = w; }
inline static i32 Hit(u64 fn,i32 w, i32 sx, i32 sy, i32 dz, void *an, i32 z, i32 h, void *f) { return ((i32 (*)(i32, i32, i32, i32, i32, void *, i32, i32, void *)) (u32)fn)(w, sx, sy, 0x55, dz, an, z, h, f); }
void HarvestSpriteController_Draw(Obj08034AFC *o, Arg08034AFC *a) {
 u64 fn=(MEM_IWRAM + 0x4DC); Pair08034AFC t; SubB4 *s; i32 *ctx; u8 *gfx; Anim08034AFC *an; Pair08034AFC *pair;
 i32 sx; i32 sy; i32 dz; i32 res; void *p; void *vt; i32 x; i32 y; i32 w; i32 z; i32 idx; u8 *p4; i16 new_var;
 func_08032424(o,a);
 if(o->hD0==0) return;
 SetPair(&t,a->vec,a->w8);
 x=o->xC; y=o->yC; new_var=a->sE; sx=x-a->sC; sy=y-new_var; dz=0x8000-y;
 gfx=((u8*)o)+0x8C; pair=&t; s=&o->sb4; p=s->p0; vt=*((void**)p); idx=s->hC; p4=((u8*)s)+4;
 { Anim08034AFC anim = ((Anim08034AFC (*)(void *,i32))(*((void**)(((u8*)vt)+0x10))))(p,*((u16*)((*((u8**)p4))+(idx<<2))));
   do{do{do{do{dz+=HZ(sx);}while(0);}while(0);}while(0);}while(0);an=&anim; w=pair->w8; z=*((i32*)gfx); ctx=(i32*)(((u8*)o)+0x90);
   if(((-ctx[1])|ctx[1])<0) res=Hit(fn,w,sx,sy,dz,an,z,*((u16*)(gfx+12)),o->f9C);
   else res=0;
   if(res!=0 && gfx[0x3C]!=0) {
     func_080A4244(gfx,pair->vec,((u8*)an)+8);
     if(gfx[0x3D]!=0) func_080A437C(gfx,((u8*)an)+16,1);
     else if(gfx[0x3E]==0) { func_080A437C(gfx,((u8*)an)+16,1); gfx[0x3E]=1; }
     gfx[0x3C]=0;
   }
 }
}
