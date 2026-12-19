#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a,b;} CPair;
typedef struct {u16 a,b,c,d,e;u16 pad;u32 f;u8 g,h;u16 pad2;u32 i;u8 j;u8 pad3[3];u8 k;} CSub;
typedef struct {void*vt;u8 pad[44];CPair pos;} Rec;
typedef struct {void *f0;void *f4;u8 pad0[4];u16 fC,fE,f10;u8 f12,pad1;} Sub;
typedef struct {u8 pad0[8];i32 f8;u8 pad1[4];i32 f10;u8 pad2[12];} Dest;
void *func_0805E410(void*,void*);void *func_0805E568(void*,void*,i32,i32);
static inline void setup(void *a,void *b,i32 mode,i32 n){func_0805E568(a,b,mode,n);}
static inline void initSub(CSub *p){p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
static inline void initByte(u8 *p){*p=0;}
void func_080CA528(void *arg0,void *unused,u16 arg2,i32 arg3){
Rec a;Sub b;CSub c;Dest d;CPair *pp;void *t;void *vt;Dest *out;u32 index;u8 *array;Sub *pb;
func_0805E410(&a,unused);pp=&a.pos;pp->a=0;pp->b=0;
setup(&b,&a,arg2,0x100);
initSub(&c);initByte(&c.k);
out=&d;pb=&b;t=b.f0;vt=(void*)*(u32*)t;index=*(volatile u16*)((u8*)pb+12);index*=4;array=*(void*volatile*)((u8*)&b+4);
(*(void(*)(Dest*,void*,u16))*(void**)((u8*)vt+16))(out,t,*(volatile u16*)(array+index));
*(i32*)((u8*)arg0+4)=*(volatile i32*)((u8*)&d+8);*(i32*)((u8*)arg0+8)=*(volatile i32*)((u8*)&d+16);*(i32*)arg0=arg3;a.vt=(void*)0x080E4E68;return;}
