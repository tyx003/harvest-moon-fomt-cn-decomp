#define MovingActorBase_Update func_08037000
#include "prelude.h"

typedef struct { i32 a, b, c; } Triple;
typedef struct { i32 x, y; } Point;
typedef struct {
    i32 down, up, left, right, flags;
    Triple map;
    Point rect;
    i32 limit, extraX, extraY;
} Bounds;
typedef struct Cam {
    void **root;
    u16 id, pad;
    i32 x, y;
    void *owned;
    void **vt;
    i32 dx, dy;
    i32 z;
    u16 timer, reload;
    u8 gap[12];
    i16 rect[4];
    u16 h, count;
} Cam;
#define sub_080D395C(a,f) ((i32 (*)(void *))(f))(a)
#define sub_080D3960(a,b,f) ((void *(*)(void *,i32))(f))(a,b)
#define sub_080D3964(a,b,c,f) ((void (*)(void *,void *,i32))(f))(a,b,c)
extern "C" void sub_080ABAC0(void *,void *,i32);
extern "C" void sub_080AB978(void *); extern "C" void sub_080AB9F4(void *);
extern "C" void sub_080AB900(void *); extern "C" void sub_080AB88C(void *);
extern "C" void sub_0803712C(void *,void *);
static inline i32 left(Bounds *bounds) { i32 value, result; value=bounds->left; if(value < -bounds->limit){sub_080AB978(bounds);result=bounds->left;}else result=value;return result;}
static inline i32 right(Bounds *bounds) { i32 value, result; value=bounds->right; if(value > bounds->limit){sub_080AB9F4(bounds);result=bounds->right;}else result=value;return result;}
static inline i32 up(Bounds *bounds) { i32 value, result; value=bounds->up; if(value < -bounds->limit){sub_080AB900(bounds);result=bounds->up;}else result=value;return result;}
static inline i32 down(Bounds *bounds) { i32 value, result; value=bounds->down; if(value > bounds->limit){sub_080AB88C(bounds);result=bounds->down;}else result=value;return result;}
static inline void initBounds(Bounds *bounds, Triple *map, Point *rect, i32 limit, i32 zero) {bounds->down=limit+1;bounds->up=-limit-1;bounds->left=-limit-1;bounds->right=limit+1;bounds->map=*map;bounds->rect=*rect;bounds->limit=limit;bounds->extraX=zero;bounds->extraY=zero;}

/* Update camera movement against map and object bounds, then tick its timer. */
extern "C" void MovingActorBase_Update(Cam *camera) {
    void **root; Cam *other; u32 id; i32 dx,dy; u32 count; i16 *rect;
    root=camera->root; id=camera->id;
    if(sub_080D395C(root,(*(void ***)root)[5])==id){
        Triple map=((Triple (*)(void *,i32))(*(void ***)root)[13])(root,id); Bounds bounds; Point position,copy;
        ((void (*)(Point *,Cam *))camera->vt[3])(&position,camera); copy=position;
        initBounds(&bounds,&map,&copy,32,0);
        other=(Cam *)sub_080D3960(camera->root,0,(*(void ***)camera->root)[16]);
        if(other != 0 && other->id==id){Point otherRect=((Point (*)(Cam *))other->vt[3])(other);sub_080ABAC0(&bounds,&otherRect,0);}
        other=(Cam *)sub_080D3960(camera->root,74,(*(void ***)camera->root)[16]);
        if(other && other->id==id){Point otherRect=((Point (*)(Cam *))other->vt[3])(other);sub_080ABAC0(&bounds,&otherRect,0);}
        rect=camera->rect;
        if(rect[2]-rect[0]>0 && rect[3]-rect[1]>0)sub_080ABAC0(&bounds,rect,0);
        count=camera->count;
        if(count){dx=camera->dx;dy=camera->dy;
            if((dx<0 && left(&bounds)>=0)||(dx>0 && right(&bounds)<=0)||(dy<0 && up(&bounds)>=0)||(dy>0 && down(&bounds)<=0))count=0;else count--;
        }else count=sub_080D395C(camera,camera->vt[16]);
        camera->count=count;sub_0803712C(camera,&bounds);
    }
    if(camera->timer)camera->timer--;else camera->timer=camera->reload;
    if(camera->owned)sub_080D395C(camera->owned,(*(void ***)((u8 *)camera->owned+4))[3]);
}
