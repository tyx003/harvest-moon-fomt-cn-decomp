#include "prelude.h"
#undef EC

typedef struct {i16 x,y,r,b;} R1;
/* D_08103F00: wild forage spot table, 12-byte entries {kind, map, x, y}:
 * spring 0..25, summer 26..57, fall 58..93, winter 94..95, then 20
 * all-season spots 96..115 (32x32, kind 20 = 48x48, kind 18 = 16x16). */
typedef struct {i32 kind,map;i16 x,y;} E1;
extern E1 D_08103F00[];
u8 func_080A190C(i32,i32,i32);
static inline void rect1(R1 *r,i16 x,i16 y,u32 w,u32 h){r->x=x;r->y=y;r->r=x+w;r->b=y+h;}
static inline i32 hit1(R1 *a,R1 *b){return ((a->x-b->r)&(b->x-a->r)&(a->y-b->b)&(b->y-a->b))<0;}

/* Find the wild forage spot covering `box` on `map` for `season`
 * (0 = spring .. 3 = winter), or -1.  The season's slice of D_08103F00 is
 * scanned first (16x16 spots), then the all-season spots 96..115 with their
 * kind-dependent sizes; a hit only counts when its presence bit is set in
 * the forage bitmap (func_080A190C). */
i32 func_080A1758(i32 forageState,i32 map,R1 *box,i32 season){
i32 index,end,width,height;
R1 spotRect;
R1 bigRect;
index=0;end=26;
switch(season){case 0:break;case 1:index=26;end=58;break;case 2:index=58;end=94;break;case 3:index=94;end=96;break;}
for(;index<end;index++){if(D_08103F00[index].map==map){rect1(&spotRect,D_08103F00[index].x,D_08103F00[index].y,16,16);if(hit1(&spotRect,box))break;}}
if(index==end){index=96;end=116;for(;index<end;index++){if(D_08103F00[index].map==map){width=32;height=32;if(D_08103F00[index].kind==20)width=48;if(D_08103F00[index].kind==18){height=16;width=16;}rect1(&bigRect,D_08103F00[index].x,D_08103F00[index].y,width,height);if(hit1(&bigRect,box))break;}}if(index==end)index=-1;}
if(index>=0 && !func_080A190C(forageState,index,season))index=-1;
return index;
}
