/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct __attribute__((packed)) Tool27 {Tool27(u32);u8 id;};
struct __attribute__((packed)) Stack27:Tool27 {Stack27(Tool27,u32);u8 amount;};
struct __attribute__((packed)) Product27 {u8 id;};
namespace Api27 {extern "C" {
extern u16 D_080F1018[];
i32 func_0800F1E4(void*);u32 sub_0800FFE4(void*);Product27*sub_0800FFE8(void*),*sub_0800FFEC(void*);void sub_08010038(void*);
Tool27 func_0800DBF0(const Stack27*);Tool27 sub_0800E564(void*,Tool27);u16 sub_0800DB74(const Tool27*);u32 sub_0800E1AC(const Product27*);Product27 sub_080262D8(void*);
u8 IsRecordEmpty(void*);void func_08031F44(void*,u32);void func_0805E594(void*,void*,u32);u8 SoundManager_Unresolved_08008CD8(void*);void SoundManager_PlaySongById(void*,u32);
}}
using namespace Api27;
#define PTR(p,o) (*(u8 **)((p)+(o)))
#define HALF(p,o) (*(u16 *)((p)+(o)))
static inline u8*virt0(u8*p,u32 offset){return ((u8*(*)(u8*))PTR(PTR(p,0),offset))(p);}
static inline u8*virt1(u8*p,u32 offset,void*arg){return ((u8*(*)(u8*,void*))PTR(PTR(p,0),offset))(p,arg);}
static inline Tool27 item268(u8*p){u8*inventory=PTR(p,56);return sub_0800E564(inventory,func_0800DBF0((Stack27*)(inventory+92)));}
static inline void *get268(void *p) { return (*(void *(**)(void *,i32))(*(u8 **)p+64))(p,44); }
static inline void ensure268(void *obj,i32 value){if(*(u16 *)((u8 *)obj+34)!=value)func_08031F44(obj,value);}
#define SWITCH(S) \
 switch(i) { \
 case 0: \
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) { \
 switch(p[62]) { case 0:anim=338;break;case 1:goto set342##S;case 2:anim=334;break; } \
 } else { \
 switch(p[62]) { case 0:anim=402;break;case 1:{i32 v;u32 flag;flag=p[179];v=306;if(!flag)v+=148;anim=v;}break;case 2:{i32 v;u32 flag;flag=p[179];v=306;if(!flag)v+=44;anim=v;}break; } \
 } break; \
 case 2: \
 if(!(u8)IsRecordEmpty(*(u8 **)(p+56)+84)) goto set338##S; \
 else {i32 n;n=p[63];if(n<=5){if(n<0)goto set402##S;anim=D_080F1018[p[64]+n*7];{Tool27 t0=item268(p);*out=sub_0800DB74(&t0);}}else anim=402;}break; \
 case 4:{u8 f;f=IsRecordEmpty(*(u8 **)(p+56)+84);anim=402;if(!f){set338##S:anim=338;}}break; \
 case 1:case 3:case 5:{u8 f;f=IsRecordEmpty(*(u8 **)(p+56)+84);anim=402;if(!f)anim-=64;}break; \
 case 13:anim=310;break; \
 case 11:case 12:case 14:anim=414;break; \
 case 15:anim=78;break;case 16:anim=70;break;case 19:anim=318;break;case 20:anim=322;break; \
 case 9:anim=*(u16 *)(p+68);{Tool27 t1=item268(p);*out=sub_0800DB74(&t1);}break; \
 case 27:anim=490;{Tool27 t2=item268(p);*out=sub_0800DB74(&t2);}break; \
 case 28:case 29: \
 if(p[78]==p[79])anim=402; \
 else {anim=p[79]-p[78]==1?390:386;{Tool27 t3=item268(p);*out=sub_0800DB74(&t3);}}break; \
 case 25:case 26:set402##S:anim=402;break; \
 case 30:anim=118;{Tool27 t4=item268(p);*out=sub_0800DB74(&t4);}break; \
 case 31:anim=110;{Tool27 t5=item268(p);*out=sub_0800DB74(&t5);}break; \
 case 32:anim=114;{Tool27 t6=item268(p);*out=sub_0800DB74(&t6);}break; \
 case 22:anim=506;break;case 23:anim=406;break;case 6:anim=274;break;case 24:anim=278;break; \
 case 7:obj=get268(*(void **)p); \
 switch(p[62]) {case 0:anim=234;ensure268(obj,1914);break;case 1:anim=238;ensure268(obj,1918);break;case 2:anim=230;ensure268(obj,1922);break;}break; \
 case 34:anim=346;obj=get268(*(void **)p);ensure268(obj,1914);break; \
 case 35:anim=154;obj=get268(*(void **)p);ensure268(obj,1914);break; \
 case 36:anim=262;break;case 37:anim=258;break;case 38:anim=254;break;case 39:anim=250;break; \
 case 40:anim=290;break;case 41:anim=286;break;case 42:case 43:anim=282;break; \
 case 44:anim=(u8)IsRecordEmpty(*(u8 **)(p+56)+84)?266:330;break; \
 case 45:anim=226;obj=get268(*(void **)p);ensure268(obj,1938);break; \
 case 46:anim=62;break; \
 case 17:case 33:case 49:case 54:case 55:anim=326;break; \
 case 48:case 50:case 56:case 57:anim=338;break; \
 case 18:case 51:anim=314;break; \
 case 10:case 21:case 47:case 52:anim=66;break; \
 case 53:{u8 f;f=IsRecordEmpty(*(u8 **)(p+56)+84);anim=454;if(!f){set342##S:anim=342;}}break; \
 case 8:anim=p[61]?242:246;break; \
 }
typedef struct {i32 a,b,c,d,e,f;} State;
extern "C" i32 func_08027990(u8 *p){State *st;u8 *q;Product27 *a,*b;u8 **first,**last; i32 anim,i; u8 *state; u16 *out; u8 *done; void *obj; i32 zero;
void*record=PTR(p,52)+7212;
if(!(u8)IsRecordEmpty(record)&&func_0800F1E4(record)==4){
if(!sub_0800FFE4(PTR(p,52)+7328))return 0;
a=sub_0800FFE8(PTR(p,52)+7328);b=sub_0800FFEC(PTR(p,52)+7328);
st=(State*)(p+136);state=p+60;done=p+192;out=(u16*)(p+124);
while(a!=b){virt1(PTR(p,0),348,a);a++;}
sub_08010038(PTR(p,52)+7328);zero=0;st->b=zero;st->c=zero;st->f=zero;
q=PTR(p,16);if(q){i32 val;val=p[32]+54;{u8*v=virt0(PTR(PTR(q,0),0),100);func_0805E594(q+180,v,val);}q[200]=1;q[202]=zero;q[203]=1;}
*state=46;*done=1;anim=402;{struct H {u16 h;};struct H *h;h=(struct H *)out;h->h=65535;i=*state;}
SWITCH(A)
func_08031F44(p,(u16)anim);{u8***vec=(u8***)virt0(PTR(p,0),332);first=vec[0];last=vec[1];}
{u8*sel;while(first!=last){if(!SoundManager_Unresolved_08008CD8(*first)){sel=*first;goto found110;}first++;}sel=last[-1];found110:SoundManager_PlaySongById(sel,110);return 1;}
}else{
Product27 item=sub_080262D8(p);if(!sub_0800E1AC(&item))return 0;
virt1(PTR(p,0),348,&item);p[192]=1;{u8*s=p+60;*s=14;state=s;}anim=402;{u16*o=(u16*)(p+124);struct H {u16 h;};struct H *h;h=(struct H *)o;h->h=65535;i=*state;out=o;}
SWITCH(B)
func_08031F44(p,(u16)anim);{u8***vec=(u8***)virt0(PTR(p,0),332);first=vec[0];last=vec[1];}
{u8*sel;while(first!=last){if(!SoundManager_Unresolved_08008CD8(*first)){sel=*first;goto found108;}first++;}sel=last[-1];found108:SoundManager_PlaySongById(sel,108);}
}return 1;}
