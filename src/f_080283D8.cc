/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
extern u16 D_080F1018[];
i32 IsRecordEmpty(void *);
void func_0809A610(void *,i32);
void func_0805E594(void *,void *,i32);
void func_08031F44(void *,i32);
u32 func_0800DBF0(void *);
u32 sub_0800E564(void *,u32);
u32 sub_0800DB74(void *);
u32 SoundManager_Unresolved_08008CD8(void *);
void SoundManager_PlaySongById(void *,i32);
}
typedef struct { u8 a,b; u16 c; i32 d,e,f,g,h,i; } Init28658;
static inline void *virt28658(void *p,u32 off) { return (*(void *(**)(void *))(*(u8 **)p+off))(p); }
static inline void *get28658(void *p) { return (*(void *(**)(void *,i32))(*(u8 **)p+64))(p,44); }
static inline u32 translate28658(u8 *p) { u8 *r=*(u8 **)(p+56); return sub_0800E564(r,func_0800DBF0(r+92)); }
static inline void seq28658(u8 *p,i32 seq) { if(*(u16 *)(p+34)!=seq) func_08031F44(p,seq); }
static inline i32 range28658(i32 n) { if(n>5)return 0;if(n<0)return 0;return 1; }
static inline i32 choice28658(u8 b,i32 add) {i32 n=306;if(!b)n+=add;return n;}
static inline u16 *clear28658(u16 *p,u32 value) {*p=value;return p;}
static inline i32 row28658(u8 *p) {return p[63];}
static inline void dir28658(Init28658 *a,i32 x,i32 y,i32 z){a->f=x;a->g=y;a->i=z;}
extern "C" void func_080283D8(u8 *p)
{
 u8 *q; u8 *state; u8 *other; Init28658 *init; i32 initial; u32 seq; i32 selected; i32 n; u8 t0,t1,t2,t3,t4,t5,t6; u16 *out; void **it,**end; void **vec; void *found;
 initial=(u8)IsRecordEmpty(*(u8 **)(p+52)+0x1c2c);if(initial)return;
 state=p+192;*state=1;state-=132;*state=11;init=(Init28658*)(p+136);{i32 c=0x150000;init->d=initial;init->e=initial;init->h=c;}
 n=p[32]; q=state;
 switch(n){case 2:dir28658(init,-109226,initial,initial);break;case 3:dir28658(init,109226,initial,initial);break;case 1:dir28658(init,initial,-109226,initial);break;case 0:dir28658(init,n,109226,n);break;}
 seq=402;out=clear28658((u16 *)(p+124),65535); selected=*q; q=(u8 *)out;
 switch(selected) {
 case 0:
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) {
 switch(p[62]) {case 0:seq=338;break;case 1:seq=342;break;case 2:seq=334;break;}
 } else { switch(p[62]) {case 0:seq=402;break;case 1:seq=choice28658(p[179],148);break;case 2:seq=choice28658(p[179],44);break;} } break;
 case 2: if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) goto set338;
 else { n=row28658(p); if(n<=5) {if(n>=0) {seq=D_080F1018[p[64]+n*7];t0=translate28658(p);*(u16 *)q=sub_0800DB74(&t0);} else seq=402;} else seq=402; } break;
 case 4: {u8 empty;empty=(u8)IsRecordEmpty(*(u8 **)(p+56)+84);seq=402;if(!empty){set338:seq=338;}break;}
 case 1:case 3:case 5: {u8 empty;empty=IsRecordEmpty(*(u8 **)(p+56)+84);seq=402;if(!empty)seq-=64;break;}
 case 13:seq=310;break;
 case 11:case 12:case 14:seq=414;break;
 case 15:seq=78;break;case 16:seq=70;break;case 19:seq=318;break;case 20:seq=322;break;
 case 9:seq=*(u16 *)(p+68);t1=translate28658(p);*(u16 *)q=sub_0800DB74(&t1);break;
 case 27:seq=490;t2=translate28658(p);*(u16 *)q=sub_0800DB74(&t2);break;
 case 28:case 29:
 if(p[78]==p[79]) seq=402; else {seq=p[79]-p[78]==1?390:386;t3=translate28658(p);*(u16 *)q=sub_0800DB74(&t3);}break;
 case 25:case 26:seq=402;break;
 case 30:seq=118;t4=translate28658(p);*(u16 *)q=sub_0800DB74(&t4);break;
 case 31:seq=110;t5=translate28658(p);*(u16 *)q=sub_0800DB74(&t5);break;
 case 32:seq=114;t6=translate28658(p);*(u16 *)q=sub_0800DB74(&t6);break;
 case 22:seq=506;break;case 23:seq=406;break;case 6:seq=274;break;case 24:seq=278;break;
 case 7:other=(u8*)get28658(*(void **)p);switch(p[62]){case 0:seq=234;seq28658(other,1914);break;case 1:seq=238;seq28658(other,1918);break;case 2:seq=230;seq28658(other,1922);break;}break;
 case 34:seq=346;other=(u8*)get28658(*(void **)p);seq28658(other,1914);break;
 case 35:seq=154;other=(u8*)get28658(*(void **)p);seq28658(other,1914);break;
 case 36:seq=262;break;case 37:seq=258;break;case 38:seq=254;break;case 39:seq=250;break;
 case 40:seq=290;break;case 41:seq=286;break;case 42:case 43:seq=282;break;
 case 44:seq=(u8)IsRecordEmpty(*(u8 **)(p+56)+84)?266:330;break;
 case 45:seq=226;other=(u8*)get28658(*(void **)p);seq28658(other,1938);break;
 case 46:seq=62;break;
 case 17:case 33:case 49:case 54:case 55:seq=326;break;
 case 48:case 50:case 56:case 57:seq=338;break;
 case 18:case 51:seq=314;break;
 case 10:case 21:case 47:case 52:seq=66;break;
 case 53: { u8 empty;empty=IsRecordEmpty(*(u8 **)(p+56)+84);seq=454;if(!empty)seq=342;break;}
 case 8:seq=p[61]?242:246;break;
 }
 func_08031F44(p,(u16)seq);
 vec=(void**)virt28658(*(void **)p,332);it=(void **)vec[0];end=(void **)vec[1];
 for(;it!=end;it++) {if(!(u8)SoundManager_Unresolved_08008CD8(*it)) {found=*it;goto done;}}
 found=end[-1];
 done:SoundManager_PlaySongById(found,108);
}
