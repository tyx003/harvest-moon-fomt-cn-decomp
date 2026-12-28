/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_PrepareSelectedToolAction func_0802C718
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC14(void*); u32 func_0800DBF0(void*); u32 sub_0800E564(void*,u32); u32 func_0800DB10(void*); i32 func_0800E92C(void*); i32 func_080258A4(void*); i32 SoundManager_Unresolved_08008CD8(void*); void SoundManager_PlaySongById(void*,i32);
typedef struct {u32 *tiles; u8 *indices; u16 width,height;} MapC99;
typedef MapC99 (*GetMapC99)(void*,u32);
static inline i32 Dir99(u8*p){return p[32];}
static inline u32 *LookupC99(MapC99 *m,i32 *xp,i32 *yp){u32 *out;u32 *base;u32 w;u8 *ix;i32 n,x,y;x=*xp>>3;y=*yp>>3;base=m->tiles;w=m->width;if(base && (u32)x<=w && (u32)y<=m->height){ix=m->indices;n=y*w+x;if(ix)out=base+ix[n];else out=base+n;}else out=0;return out;}
static inline void *Find99(void **it,void **end){while(it!=end){if(!(u8)SoundManager_Unresolved_08008CD8(*it))return *it;it++;}return *(end-1);}
void SavedPlayerActorActions_PrepareSelectedToolAction(u8*p){
u8 id,id2; i32 x,y; void *world; MapC99 map; u32 *tile; void **it,**end; void **list; void *owner; i32 value;
p[0x40]=0;p[0x42]=0;
if((u8)func_0800DC14((u8*)*(void**)(p+0x38)+0x5c)){p[0x3f]=15;return;}
owner=*(void**)(p+0x38);
id=sub_0800E564(owner,func_0800DBF0((u8*)owner+0x5c));
switch(func_0800DB10(&id)){
case 0:case 1:case 2:case 3:case 4:case 5:case 6:case 7:p[0x3f]=0;break;
case 8:case 9:case 10:case 11:case 12:case 13:case 14:case 15:p[0x3f]=3;break;
case 16:case 17:case 18:case 19:case 20:case 21:case 22:case 23:p[0x3f]=1;break;
case 24:case 25:case 26:case 27:case 28:case 29:case 30:case 31:p[0x3f]=4;break;
case 32:case 33:case 34:case 35:case 36:case 37:case 38:case 39:
x=*(i16*)(p+10);y=*(i16*)(p+14);
switch(Dir99(p)){case 1:y-=16;break;case 0:y+=16;break;case 2:x-=16;break;case 3:x+=16;break;}
value=*(u16*)(p+4);world=*(void**)p;
map=((GetMapC99)(*(void**)(*(u32*)world+0x34)))(world,value);
tile=LookupC99(&map,&x,&y);
if(tile && ((i32)(*tile<<30)<0)){
p[0x3c]=27;p[0x3f]=15;
((void(*)(void*,i32,i32))(*(void**)(*(u32*)(p+20)+0x64)))(p,-2,func_080258A4(p));
list=((void**(*)(void*))(*(void**)(*(u32*)world+0x14c)))(world);
it=(void**)list[0];end=(void**)list[1];
SoundManager_PlaySongById(Find99((void**)list[0],(void**)list[1]),0x92);return;
}
if(func_0800E92C(*(void**)(p+0x38)))p[0x3f]=2;else{p[0x3f]=15;return;}break;
case 40:case 41:case 42:case 43:case 44:case 45:case 46:case 47:p[0x3f]=5;break;
case 48:p[0x3f]=6;break;
case 49:p[0x3f]=7;break;
case 50:case 51:case 52:case 53:case 54:case 55:case 56:case 57:case 58:case 59:case 60:case 61:case 62:case 63:case 64:case 65:case 66:case 67:case 68:case 69:p[0x3f]=8;break;
case 70:p[0x3f]=9;break;
case 71:p[0x3f]=10;break;
case 72:p[0x3f]=11;break;
case 73:p[0x3f]=12;break;
case 74:p[0x3f]=13;break;
case 75:case 76:case 77:case 78:case 79:case 80:p[0x3f]=14;break;
default:p[0x3f]=15;break;}
owner=*(void**)(p+0x38);
id2=sub_0800E564(owner,func_0800DBF0((u8*)owner+0x5c));
switch(func_0800DB10(&id2)){
case 0:case 8:case 16:case 24:case 32:case 40:p[0x41]=1;break;
case 1:case 9:case 17:case 25:case 33:case 41:p[0x41]=2;break;
case 2:case 10:case 18:case 26:case 34:case 42:p[0x41]=3;break;
case 3:case 11:case 19:case 27:case 35:case 43:p[0x41]=4;break;
case 4:case 12:case 20:case 28:case 36:case 44:p[0x41]=5;break;
case 5:case 13:case 21:case 29:case 37:case 45:case 6:case 14:case 22:case 30:case 38:case 46:p[0x41]=6;break;
case 7:case 15:case 23:case 31:case 39:case 47:p[0x41]=7;break;
default:p[0x41]=0;break;}}
