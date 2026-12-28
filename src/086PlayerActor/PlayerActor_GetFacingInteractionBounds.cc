#include "prelude.h"
#define PlayerActor_GetFacingInteractionBounds func_0802A92C
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
}
struct Box {i16 x0,y0,x1,y1;Box(i32 a,i32 b,i32 c,i32 d,i32 x,i32 y):x0(x+a),y0(y+b),x1(x+c),y1(y+d){}Box(i32 a,i32 b,i32 c,i32 d):x0(a),y0(b),x1(c),y1(d){}};
struct ActorBox {u8 pad[10];i16 x;u16 loY;i16 y;};
// Player interaction bounds are anchored at the actor position and extend in the facing direction.
extern "C" Box PlayerActor_GetFacingInteractionBounds(const ActorBox*p,i32 mode){switch(mode){case 1:{i32 x=p->x,y=p->y;return Box(-4,-20,4,2,x,y);}case 0:{i32 x=p->x,y=p->y;return Box(-4,-6,4,18,x,y);}case 2:{i32 x=p->x,y=p->y;return Box(-20,-14,4,2,x,y);}case 3:{i32 x=p->x,y=p->y;return Box(-4,-14,20,2,x,y);}default:return Box(0,0,0,0);}}
