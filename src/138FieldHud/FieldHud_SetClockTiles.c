#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_084E03EC[];
void *func_080D314C(void*,const void*,u32);
void *func_080D323C(void*,i32,u32);
u32 func_080D0692(u32,u32);u32 func_080D0706(u32,u32);
typedef struct { u8 year:3; u8 unused:5; u8 season:2; u8 day:5; u8 pad:1; u16 clock; } __attribute__((packed)) ClockCD60;
typedef struct Pair {i32 a,b;} Pair;
static inline Pair choose(i32 n){Pair v; switch(n){case 0:default:v.a=11;v.b=12;break;case 1:v.a=13;v.b=14;break;case 2:v.a=15;v.b=16;break;case 3:v.a=17;v.b=18;break;}return v;}
static inline void SetSeason(u8 *q,i32 n){Pair v;u8*src; u32 one; v=choose(n);func_080D314C(q+0x84,D_084E03EC+v.a*32,32);q[0x18c]=one=1;src=D_084E03EC+v.b*32;func_080D314C(q+0xa4,src,32);q[0x18c]=one;}
static inline void SetDay(u8 *obj,i32 arg1,u32 arg2){
i32 a,b;u8 v[32];u8 *flag; u32 one; typedef struct {u8 pad[0x18C]; u8 flag;} ObjD;
 a=func_080D0692(arg1,10);b=func_080D0706(arg1,10);
if(a>0){u8 *src;src=D_084E03EC+a*32;func_080D314C(obj+0xC4,src,32);flag=(u8 *)((ObjD *)obj)+0x18C; *flag=1;}
 else{func_080D323C(v,0,32);func_080D314C(obj+0xC4,v,32);flag=obj+0x18C;*flag=1;}
{u8 *src;src=D_084E03EC+b*32;func_080D314C(obj+0xE4,src,32);}obj[0x18C]=one=1;
 {u8 *src=D_084E03EC+(arg2+21)*32;func_080D314C(obj+0x1E8,src,32);}obj[0x2B0]=one;
}
typedef struct { u8 b[32]; } Tile;
typedef struct { u8 pad[0x104]; Tile tiles[4]; u8 pad2[0x18C - 0x184]; u8 dirty; } ClockGfx;
static inline void SetTile(ClockGfx *g, i32 i, const void *src){ func_080D314C(&g->tiles[i], src, sizeof(Tile)); ((u8*)g)[0x18C] = 1; }
static inline void SetHour(ClockGfx *g, u32 hour){
  Tile blank; u32 h; i32 tens; i32 ones; i32 ampm;
  ampm = 30; if (hour < 12) ampm = 28;
  {const void *src=&((Tile*)D_084E03EC)[ampm]; func_080D314C(&g->tiles[0], src, sizeof(Tile));} ((u8*)g)[0x18C] = 1;
  h = hour; if (h >= 12) h -= 12;
  tens = func_080D0692(h, 10); ones = h % 10;
  if (tens > 0) SetTile(g, 2, &((Tile*)D_084E03EC)[tens]);
  else { func_080D323C(&blank,0,32); SetTile(g, 2, &blank); }
  { const void *src=&((Tile*)D_084E03EC)[ones]; func_080D314C(&g->tiles[3], src, 32); g->dirty = 1; }
}
static inline void SetMinute(u8 *p,i32 value,u8 enabled){ u8 tmp[32]; u8 *dst;
 i32 a=func_080D0692(value,10); i32 b=func_080D0706(value,10);
 { u8 *src=D_084E03EC+(a<<5); dst=p+0x228; func_080D314C(p+0x248,src,32); } p[0x2B0]=1;
 { u8 *src=D_084E03EC+(b<<5); func_080D314C(p+0x268,src,32); } p[0x2B0]=1;
 if(enabled) { u8 *src=D_084E03EC; src+=0x140; func_080D314C(dst,src,32); p[0x2B0]=1; }
 else { func_080D323C(tmp,0,32); func_080D314C(dst,tmp,32); p[0x2B0]=1; }
}
static inline void SetActive(u8 *p,u8 enabled){
 u8 tmp[32];
 if(enabled) { u8 *src=D_084E03EC; src+=0x140; func_080D314C(p+0x228,src,32); p[0x2B0]=1; }
 else { func_080D323C(tmp,0,32); func_080D314C(p+0x228,tmp,32); p[0x2B0]=1; }
}
static inline u32 Weekday2(ClockCD60 *c,i32 d){u32 w=c->season*30+(c->year+6)*120; w+=d; w-=1; if(w>6) w%=7; return w;}
static inline u32 Weekday(ClockCD60 *c){u32 w=c->season*30+(c->year+6)*120+(c->day+1)-1; if(w>6) w%=7; return w;}
void func_0803CB10(u8 **obj, ClockCD60 *date,u8 active) {
 u8 *p=*obj; i32 day,weekday;
 SetSeason(p,date->season);
 {ClockCD60 *d=date; {i32 t=d->day; t++; day=t;}
 {u32 w,y=d->year,s=d->season; y+=6; w=s*30+y*120+day-1; if(w>6) w%=7; weekday=w;}}
 SetDay(p,day,(u8)weekday&7);
 SetHour((ClockGfx*)p,(*(u32*)date<<11)>>27);
 SetMinute(p,(u8)func_080D0692((*(u32*)date<<5)>>26,10)*10,active);
}

