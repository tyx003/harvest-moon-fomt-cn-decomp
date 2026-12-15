#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HIGH_HALF(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u16 tile;u8 palette;} MapTile;
typedef struct {u16 occupied:1; u16 unused:15; u16 flag:1; u16 value:15;} MapCell;
typedef struct {i32 id,area;u8 pad[12];u16 *tiles;u8 pad2[17];u8 dirty;u8 pad3[2];MapCell *cells;} MapData;
typedef struct {u32 kind; i32 id; i16 x,y;} ForageEvent;
extern u8 sub_086DAC38[],D_086EAD38[],D_086EADC0[],D_086EADE0[],D_086EADE8[];
void func_080AA87C(MapTile*,void*);
void *func_080A40D0(i32);
static __inline__ i16 *SetPos(i16 *p, i16 x, i16 y) { p[0]=x; p[1]=y; return p; }
static __inline__ void InitTile(MapTile *p) { u16 v;MapTile *q;v=65535;q=p;q->tile=v;p->palette=255; }

/* Draws the forage item for event `ev` onto `map`, if the event belongs to this map.
 * Event kinds 0-17 build a tile from a lookup; kinds 18-21 copy fixed tile blocks for areas 12-15.
 * Each affected cell is marked occupied with the item's value, then the map is flagged dirty. */
void func_080AA400(MapData *map, ForageEvent *ev) {
 struct {MapTile tile,tmp; i16 pos[2];} buf; u32 special; const u16 *src; u32 width,height,item_value,row_stride,x,y; u32 tx,ty; const u16 *src_row; i32 cell; i32 cell_ix; u8 *dirty; u32 ev_kind;
 if(ev->id!=map->id)return;
 InitTile(&buf.tile);
 special=0;src=0;width=0;height=0;item_value=0;
 ev_kind=ev->kind; switch(ev_kind){
 case 0:case 1:case 2:case 3:case 4:case 5:case 6:case 7:case 8:case 9:case 10:case 11:case 12:case 13:case 14:case 15:case 16:case 17:
 {void *a1=(u8*)map+156; func_080AA87C(&buf.tmp,a1);}buf.tile=buf.tmp;break;
 case 19:
 special=1+HIGH_HALF(ev_kind);
 switch(map->area){case 14:src=(u16*)((u8*)0x08460D38+0x20AC);break;case 15:src=(u16*)((u8*)0x08460D38+0x3210);break;default:return;}
 width=4;height=4;item_value=971;break;
 case 18:
 special=1;
 switch(map->area){case 14:src=(u16*)((u8*)0x08460D38+0x19A0);break;case 15:src=(u16*)((u8*)0x08460D38+0x2B04);break;case 12:src=(u16*)(u8*)0x08470E38;break;case 13:src=(u16*)(u8*)0x08470EE0;break;default:return;}
 width=2;height=2;break;
 case 21:
 special=1;
 switch(map->area){case 14:src=(u16*)((u8*)0x08460D38+0x2AB4);break;case 15:src=(u16*)((u8*)0x08460D38+0x3C18);break;case 12:src=(u16*)(u8*)0x08470EC0;break;case 13:src=(u16*)(u8*)0x08470EE8;break;default:return;}
 width=4;height=4;item_value=972;break;
 case 20:
 special=1;
 switch(map->area){case 14:src=(u16*)((u8*)0x08460D38+0x1970);break;case 15:src=(u16*)((u8*)0x08460D38+0x2AD4);break;default:return;}
 width=6;height=4;item_value=969;break;
 }
 row_stride=*(u16*)((u8*)func_080A40D0(map->area)+32);
 SetPos(buf.pos,ev->x/8,ev->y/8);
 if(special){ dirty=&map->dirty;
 if(src)for(y=0;y<height;y++)for(x=0;x<width;x++){ src_row=src+y*width;
 cell_ix=buf.pos[0]; cell_ix+=x; cell_ix+=(({i16 *q=(i16*)((u8*)buf.pos+HIGH_HALF(x)); q[1];})+y)*row_stride;
 {u32 off=cell_ix*2; *(u16*)((u8*)map->tiles+off)=src_row[x];}
 map->cells[cell_ix].occupied=1;
 map->cells[cell_ix].value=item_value;
 }
 }else{ MapTile *t; ty=0; dirty=&map->dirty; t=&buf.tile;
 for(;ty<2;){for(tx=0;tx<2;tx++){
 cell=buf.pos[HIGH_HALF(tx)]; cell+=tx; cell+=(({i16 *q=(i16*)((u8*)buf.pos+HIGH_HALF(tx)); q[1];})+ty)*row_stride;
 {u32 off=cell*2; *(u16*)((u8*)map->tiles+off)=(t->tile+tx+ty*2)|((t->palette+1)<<12);}
 map->cells[cell].occupied=1;
 map->cells[cell].value=item_value;
 }do{ty++;}while(0);}
 }
 *dirty=1;
}
