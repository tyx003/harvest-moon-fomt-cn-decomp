#include "prelude.h"
void func_0805E968(void *, void *, u32, u32, void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 y:8, mode:2, effect:2, mosaic:1, color:1, shape:2; i32 x:9; u32 matrix:3, flipX:1, flipY:1, size:2; u32 tile:10, priority:2, palette:4, unused:16; } Sprite59;
typedef struct {u32 c:16,d:16;} CD59;
typedef struct { u32 y:8, mode:2, effect:2, mosaic:1, color:1, shape:2; i32 x:9; u32 matrix:3, flipX:1, flipY:1, size:2; } SA;
typedef struct { u32 tile:10, priority:2, palette:4, unused:16; } SB;
typedef struct {u32 a:16,b:16,c:16,d:16;} Matrix59;
typedef struct {i16 x,y;u16 palette,tile,priority,pad;u32 effect;u8 flip,matrix;u16 pad2;u32 mode;u8 mosaic;} Params59;
static inline i32 get_shape(Sprite59 a){return a.shape;}
static inline Sprite59 set_shape(Sprite59 a,u32 v){a.shape=v;return a;}
static inline i32 get_size(Sprite59 a){return a.size;}
static inline Sprite59 set_size(Sprite59 a,u32 v){a.size=v;return a;}
static inline i32 get_x(Sprite59 a){return a.x;}
static inline Sprite59 set_x(Sprite59 a,u32 v){a.x=v;return a;}
static inline i32 get_y(Sprite59 a){return a.y;}
static inline Sprite59 set_y(Sprite59 a,u32 v){a.y=v;return a;}
static inline i32 get_matrix(Sprite59 a){return a.matrix;}
static inline Sprite59 set_matrix(Sprite59 a,u32 v){a.matrix=v;return a;}
static inline i32 get_flipX(Sprite59 a){return a.flipX;}
static inline Sprite59 set_flipX(Sprite59 a,u32 v){a.flipX=v;return a;}
static inline i32 get_flipY(Sprite59 a){return a.flipY;}
static inline Sprite59 set_flipY(Sprite59 a,u32 v){a.flipY=v;return a;}
static inline i32 get_mode(Sprite59 a){return a.mode;}
static inline Sprite59 set_mode(Sprite59 a,u32 v){a.mode=v;return a;}
static inline i32 get_effect(Sprite59 a){return a.effect;}
static inline Sprite59 set_effect(Sprite59 a,u32 v){a.effect=v;return a;}
static inline i32 get_mosaic(Sprite59 a){return a.mosaic;}
static inline Sprite59 set_mosaic(Sprite59 a,u32 v){a.mosaic=v;return a;}
static inline i32 get_tile(Sprite59 a){return a.tile;}
static inline Sprite59 set_tile(Sprite59 a,u32 v){a.tile=v;return a;}
static inline i32 get_priority(Sprite59 a){return a.priority;}
static inline Sprite59 set_priority(Sprite59 a,u32 v){a.priority=v;return a;}
static inline i32 get_palette(Sprite59 a){return a.palette;}
static inline Sprite59 set_palette(Sprite59 a,u32 v){a.palette=v;return a;}
void func_0805E6E0(u8 *dest, Sprite59 *src0,i32 count,Params59 *p0)
{ Params59 *p=p0; Sprite59 *src=src0;
 Matrix59 mat; i32 x,y; Matrix59 copy; Sprite59 obj;
 Sprite59 *end;
 i32 width,height;
 u32 shape,size,big,small;
 u32 mode;
 u32 flags;
 u32 countIndex;
 u8 *q;
 end=src+count;
 while(src!=end) {
 obj=*src;
 shape=get_shape(obj);
 size=get_size(obj);
 if(shape==0) {height=8<<size;width=height;}
 else {
 big=8<<(((size+1)>>1)+1);
 small=8;
 if(size!=1)small=big>>1;
 if(shape!=1){height=big;width=small;}
 else {height=small;width=big;}
 }
 x=obj.x;
 y=(i8)obj.y;
 mode=p->mode;
 if(mode==0){
 if(p->flip&1){x=-(x+width);obj.flipX^=1;}
 if(p->flip&2){y=-(y+height);obj.flipY^=1;}
 } else {
 flags=p->matrix;
 obj.matrix=flags&7;
 obj.flipX=(flags&8)>>3;
 obj.flipY=(flags&16)>>4;
 q=dest+((flags&31)*32+4);
 mat.a=*(u16 *)(q+6); mat.b=*(u16 *)(q+14);
 mat.c=*(u16 *)(q+22); mat.d=*(u16 *)(q+30);
 copy=*(Matrix59*)&mat;
 func_0805E968(&x,&y,width,height,(i16 *)&copy);
 if(mode==3){x-=width/2;y-=height/2;}
 }
 x+=p->x;
 y+=p->y;
 if(mode!=0||(x+width>0 && x<=239 && y+height>0 && y<=159)){
 obj.y=y; obj.mode=mode; obj.effect=p->effect; obj.mosaic=p->mosaic; obj.x=x;
 obj.tile=(u32)((obj.tile+p->tile)<<22)>>22; obj.priority=p->priority; obj.palette=(u16)(obj.palette+p->palette);
 countIndex=*dest;
 if(countIndex<=127){
 {u8 *qq=dest+(countIndex*8+4);
 *(u32 *)qq=*(u32 *)&obj;
 *(u16 *)(qq+4)=*((u16 *)&obj+2);}
 *dest=countIndex+1;
 }
 }
 src++;
 }
}
