/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" i32 IsRecordEmpty(u8 *);
extern "C" u8 SoundManager_Unresolved_08008CD8(void *);
static inline void *select28(void **it,void **end){while(it!=end){if(!SoundManager_Unresolved_08008CD8(*it))return *it;it++;}return end[-1];}
static inline i32 kind28(i32 k){if(k>3)return 0;if(k<2)return 0;return 1;}
extern "C" i32 func_0800F1E4(void *);
static inline void flags26(u8*f){i32 z,o;z=0;o=1;f[0]=o;f+=2;f[0]=z;f++;f[0]=o;}
extern "C" u16 D_080F1018[];
extern "C" void sub_0800EB10(void *);
extern "C" i32 func_0800DBF0(void *);
extern "C" i32 sub_0800E564(void *,i32);
extern "C" i32 sub_0800DB74(void *);
extern "C" void func_08031F44(void *,i32);
extern "C" void func_0805E594(void *,void *,i32);
extern "C" u8 SoundManager_Unresolved_08008CD8(void *);
extern "C" void SoundManager_PlaySongById(void *,i32);
typedef struct { u8 a,b; i32 c,d,e,f,g; } Reset268;
static inline void *virt268(void *p,i32 off) { return (*(void *(**)(void *))(*(u8 **)p+off))(p); }
static inline void *get268(void *p) { return (*(void *(**)(void *,i32))(*(u8 **)p+64))(p,44); }
static inline i32 item268(u8 *p) { u8 *base=*(u8 **)(p+56); return sub_0800E564(base,func_0800DBF0(base+92)); }
static inline i32 range268(i32 i){if(i>5)return 0;if(i<0)return 0;return 1;}
static inline void ensure268(void *obj,i32 value){if(*(u16 *)((u8 *)obj+34)!=value)func_08031F44(obj,value);}
extern "C" void func_080288E4(u8 *p)
{
 u8 t0,t1,t2,t3,t4,t5,t6;
 u8 *q; Reset268 *reset; i32 anim; u16 *out; u8 *state,*flag; i32 i; i32 selector; void *obj; void **it,**end; void **vec; void *result; i32 zero,one;
 {u8 *st;u8 *held;i32 kind;st=p+60;*st=14;p[192]=1;held=*(u8 **)(p+52)+0x1c2c;zero=(u8)IsRecordEmpty(held);
 if(!zero){kind=func_0800F1E4(held);switch(kind){case 2:case 3:*st=13;
 switch(p[32]){
 case 2:{Reset268 *r;i32 a,b;r=(Reset268 *)(p+136);a=-655360;b=786432;r->c=a;r->d=zero;r->g=b;}break;
 case 3:{Reset268 *r;i32 a,b;r=(Reset268 *)(p+136);a=655360;b=786432;r->c=a;r->d=zero;r->g=b;}break;
 case 1:{Reset268 *r;i32 a,b;r=(Reset268 *)(p+136);a=-655360;b=786432;r->c=zero;r->d=a;r->g=b;}break;
 case 0:{Reset268 *r;i32 a,b;r=(Reset268 *)(p+136);a=655360;b=786432;r->c=zero;r->d=a;r->g=b;}break;
 }}}}
 initdone:
 anim=402;{struct H {u16 h;};struct H *h;h=(struct H *)(p+124);h->h=65535;selector=p[60];out=&h->h;}
 switch(selector) {
 case 0:
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) {
 switch(p[62]) { case 0:anim=338;break;case 1:anim=342;break;case 2:anim=334;break; }
 } else {
 switch(p[62]) { case 0:anim=402;break;case 1:{i32 v;u32 flag;flag=p[179];v=306;if(!flag)v+=148;anim=v;}break;case 2:{i32 v;u32 flag;flag=p[179];v=306;if(!flag)v+=44;anim=v;}break; }
 } break;
 case 2:
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) goto set338;
 else {i=p[63];if(i<=5){if(i>=0){anim=D_080F1018[p[64]+i*7];t0=item268(p);*out=sub_0800DB74(&t0);}else anim=402;}else anim=402;}break;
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
 func_08031F44(p,(u16)anim);
 vec=(void **)virt268(*(void **)p,332);result=select28((void **)vec[0],(void **)vec[1]);
 SoundManager_PlaySongById(result,108);
}
