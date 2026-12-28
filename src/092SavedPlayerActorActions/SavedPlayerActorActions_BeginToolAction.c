/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_BeginToolAction func_0802C074
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 anim,sound;i8 a,b;u16 pad;} Entry;
extern Entry D_080F106C[];
extern i32 D_080F11D0[],D_080F11D8[],D_080F11E0[],D_080F11E8[],D_080F11F0[],D_080F11F8[];
void *func_080D30C8(void*,void*);
u8 SoundManager_Unresolved_08008CD8(void*);
void SoundManager_PlaySongById(void*,i32);
u8 sub_08025958(void*);
i32 func_080258A4(void*);
void sub_0802A4D4(void*,i32,i32);
void func_0802A9C0(void*,i32,i32);
static inline void *pick(void **it,void **end){for(;it!=end;++it){if(!SoundManager_Unresolved_08008CD8(*it))return *it;}return end[-1];}
static inline void *selected(u8 *p){void *root=*(void**)p;void ***v=func_080D30C8(root,(*(void***)root)[0x14c/4]);return pick(v[0],v[1]);}
static inline void affect(u8 *p,u8 *idp){u32 id=*idp;i32 ok=0;u8 *q;if(id-43<=26)ok=1;if(ok){void *r=*(void**)p;q=((void *(*)(void*,i32))(*(void***)r)[16])(r,id);}else q=0;if(q)((void (*)(void*,i32))(*(void***)(q+20))[0x88/4])(q,60);}
static inline void motion(i32*m,i32 x,i32 y,i32 speed){m[3]=x;m[4]=y;m[6]=speed;}
static inline Entry *entry(u8*p){Entry *table=D_080F106C;u8 *a=p+64;u8 *b=p+63;return &table[*b*7+*a];}
static inline void setanim(u8*p,u16 a){*(u16*)(p+68)=a;}
void SavedPlayerActorActions_BeginToolAction(u8 *p){i32 result;void *vt;
p[60]=9;result=0;
switch(p[63]){
case 5:{i32 *m;i32 z;i32 height;i32 dir;sub_0802A4D4(p,162,1);m=(i32*)(p+136);z=0;height=0x100000;m[1]=z;m[2]=z;m[5]=height;dir=p[32];switch(dir){case 2:motion(m,-112347,z,163840);break;case 3:motion(m,112347,z,163840);break;case 1:motion(m,z,-112347,163840);break;case 0:motion(m,dir,112347,163840);break;}}
case 0:case 1:case 3:case 4:{
u8 *t;
setanim(p,entry(p)->anim);
SoundManager_PlaySongById(selected(p),entry(p)->sound);
if(!sub_08025958(p))result=entry(p)->a;else result=entry(p)->b;break;}
case 2:{

setanim(p,entry(p)->anim);
SoundManager_PlaySongById(selected(p),entry(p)->sound);
if(!sub_08025958(p))result=entry(p)->a;else result=entry(p)->b;break;}
case 6:{u8 *idp;{u16 *a=(u16*)(p+68);u32 value=430;*a=value;}SoundManager_PlaySongById(selected(p),157);idp=p+178;func_0802A9C0(p,D_080F11D0[0],D_080F11D0[1]);affect(p,idp);result=-4;break;}
case 7:{u8 *idp;{u16 *a=(u16*)(p+68);u32 value=446;*a=value;}SoundManager_PlaySongById(selected(p),157);idp=p+178;func_0802A9C0(p,D_080F11D8[0],D_080F11D8[1]);affect(p,idp);result=-4;break;}
case 8:{{u16 *a=(u16*)(p+68);u32 value=442;*a=value;}SoundManager_PlaySongById(selected(p),148);result=-2;break;}
case 9:{u8 *idp;{u16 *a=(u16*)(p+68);u32 value=426;*a=value;}SoundManager_PlaySongById(selected(p),147);idp=p+178;func_0802A9C0(p,D_080F11E0[0],D_080F11E0[1]);affect(p,idp);result=-2;break;}
case 10:{u8 *idp;{u16 *a=(u16*)(p+68);u32 value=438;*a=value;}SoundManager_PlaySongById(selected(p),159);idp=p+178;func_0802A9C0(p,D_080F11E8[0],D_080F11E8[1]);affect(p,idp);result=-4;break;}
case 11:{u8 *idp;{u16 *a=(u16*)(p+68);u32 value=434;*a=value;}SoundManager_PlaySongById(selected(p),160);idp=p+178;func_0802A9C0(p,D_080F11F0[0],D_080F11F0[1]);affect(p,idp);result=-8;break;}
case 12:{{u16 *a=(u16*)(p+68);u32 value=422;*a=value;}SoundManager_PlaySongById(selected(p),158);result=-4;break;}
case 13:{u8 *idp;{u16 *a=(u16*)(p+68);u32 value=418;*a=value;}SoundManager_PlaySongById(selected(p),157);idp=p+178;func_0802A9C0(p,D_080F11F8[0],D_080F11F8[1]);affect(p,idp);result=-4;break;}
}vt=*(void**)(p+20);{i32 v=func_080258A4(p);((void (*)(void*,i32,i32))((void**)vt)[25])(p,result,v);}}
