#include "prelude.h"
#undef EC
i32 IsRecordEmpty();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void __4ToolUi(void*,i32);
extern u16 sub_0800DB74(void*);
extern i32 func_0800DBF0(void*);
extern i32 sub_0800E564(void*,i32);
extern void func_08031F44(void*,i32);
extern void func_0805E594(void*,void*,i32);
extern u16 D_080F1018[];
#define W(p,n) (*(i32*)((u8*)(p)+(n)))
#define B(p,n) (*(u8*)((u8*)(p)+(n)))
#define H(p,n) (*(u16*)((u8*)(p)+(n)))
typedef struct {u8 active,flag; u16 pad; i32 x,y,z,a,b;} Anim29;
static inline void reset29(Anim29 *a,i32 x,i32 y,i32 b,i32 zero,i32 one){a->x=x;a->y=y;a->b=b;}
static inline void animOther(void *p,u16 value,i32 zero,i32 one) {
void *root; void *v;
root=(void*)W(W(p,0),0); v=((void*(*)(void*))W(W(root,0),0x64))(root);
func_0805E594((u8*)p+0xB4,v,value);
B(p,0xC8)=one; B(p,0xCA)=zero; B(p,0xCB)=one;
}
static inline void change29(void *p,i32 sequence) { if(H(p,0x22)!=sequence)func_08031F44(p,sequence); }
static inline void *get29(void *p){void *root; root=(void*)W(p,0);return ((void*(*)(void*,i32))W(W(root,0),0x40))(root,44);}
static inline void item29(u8 *out, void *p) {
void *r; r=(void*)W(p,0x38); *out=sub_0800E564(r,func_0800DBF0((u8*)r+0x5C));
H(p,0x7C)=sub_0800DB74(out);
}
void func_08029CC4(u8 *p,i32 arg) {
u8 tool; u8 kind; i32 id; void *other; Anim29 *a; u8 *type; u8 *subtype; u16 *saved; i32 n; void *v; u16 seq; i32 zero; i32 one; u8 *end; u8 *out; i32 value; void *r;
end=(u8*)p+0xA4;zero=0;one=1;*end=one; a=(Anim29*)(end-0x1C);
a->active=one;a->flag=zero;reset29(a,-0x80000,zero,0x110000,zero,one);
other=(void*)W(p,0x10);
if(other){__4ToolUi(&tool,arg);animOther(other,sub_0800DB74(&tool),zero,one);}
type=(u8*)p+0x3C; *type=52; subtype=(u8*)p+0x3D; *subtype=120;
id=402;{struct HH {u16 h;};struct HH *h;h=(struct HH *)(p+124);h->h=65535;kind=*type;saved=&h->h;}
#define anim id
#define out saved
#define item268(p) ({void *r_=(void*)W(p,0x38); sub_0800E564(r_,func_0800DBF0((u8*)r_+0x5C));})
#define get268(x) get29(p)
#define ensure268 change29
{u8 t0,t1,t2,t3,t4,t5,t6;void *obj;
 switch(kind) {
 case 0:
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) {
 switch(p[62]) { case 0:anim=338;break;case 1:goto set342;case 2:anim=334;break; }
 } else {
 switch(p[62]) { case 0:anim=402;break;case 1:{i32 v;u32 flag;flag=p[179];v=306;if(!flag)v+=148;anim=v;}break;case 2:{i32 v;u32 flag;flag=p[179];v=306;if(!flag)v+=44;anim=v;}break; }
 } break;
 case 2:
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) goto set338;
 else {i32 n;n=p[63];if(n<=5){if(n<0)goto set402;anim=D_080F1018[p[64]+n*7];t0=item268(p);*out=sub_0800DB74(&t0);}else anim=402;}break;
 case 4:{u8 f;f=IsRecordEmpty(*(u8 **)(p+56)+84);anim=402;if(!f){set338:anim=338;}}break;
 case 1:case 3:case 5:{u8 f;f=IsRecordEmpty(*(u8 **)(p+56)+84);anim=402;if(!f)anim-=64;}break;
 case 13:anim=310;break;
 case 11:case 12:case 14:anim=414;break;
 case 15:anim=78;break;case 16:anim=70;break;case 19:anim=318;break;case 20:anim=322;break;
 case 9:anim=*(u16 *)(p+68);t1=item268(p);*out=sub_0800DB74(&t1);break;
 case 27:anim=490;t2=item268(p);*out=sub_0800DB74(&t2);break;
 case 28:case 29:
 if(p[78]==p[79])anim=402;
 else {anim=p[79]-p[78]==1?390:386;t3=item268(p);*out=sub_0800DB74(&t3);}break;
 case 25:case 26:set402:anim=402;break;
 case 30:anim=118;t4=item268(p);*out=sub_0800DB74(&t4);break;
 case 31:anim=110;t5=item268(p);*out=sub_0800DB74(&t5);break;
 case 32:anim=114;t6=item268(p);*out=sub_0800DB74(&t6);break;
 case 22:anim=506;break;case 23:anim=406;break;case 6:anim=274;break;case 24:anim=278;break;
 case 7:obj=get268(*(void **)p);
 switch(p[62]) {case 0:anim=234;ensure268(obj,1914);break;case 1:anim=238;ensure268(obj,1918);break;case 2:anim=230;ensure268(obj,1922);break;}break;
 case 34:anim=346;obj=get268(*(void **)p);ensure268(obj,1914);break;
 case 35:anim=154;obj=get268(*(void **)p);ensure268(obj,1914);break;
 case 36:anim=262;break;case 37:anim=258;break;case 38:anim=254;break;case 39:anim=250;break;
 case 40:anim=290;break;case 41:anim=286;break;case 42:case 43:anim=282;break;
 case 44:anim=(u8)IsRecordEmpty(*(u8 **)(p+56)+84)?266:330;break;
 case 45:anim=226;obj=get268(*(void **)p);ensure268(obj,1938);break;
 case 46:anim=62;break;
 case 17:case 33:case 49:case 54:case 55:anim=326;break;
 case 48:case 50:case 56:case 57:anim=338;break;
 case 18:case 51:anim=314;break;
 case 10:case 21:case 47:case 52:anim=66;break;
 case 53:{u8 f;f=IsRecordEmpty(*(u8 **)(p+56)+84);anim=454;if(!f){set342:anim=342;}}break;
 case 8:anim=p[61]?242:246;break;
 }
}
func_08031F44(p,(u16)id);B(p,0xC0)=1;
}
