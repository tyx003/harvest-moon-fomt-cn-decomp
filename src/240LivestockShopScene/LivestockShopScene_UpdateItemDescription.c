#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 id,a,b; u8 *text; u32 kind;} TextEntry85;
extern TextEntry85 D_080FF53C[];
extern u8 D_080FF508[],D_080FF61C[],D_080FF634[],D_080FF64C[],D_080FF664[],D_080FF668[],D_080FF680[],D_080FF684[],D_080FF688[],D_080FF68C[],D_080FF690[],D_080FF6A8[],D_080FF61C[],D_080FF668[],D_080FF6AC[];
i32 func_080D0692(i32,i32);
i32 func_080D0706(i32,i32);
u32 func_080D3330(void *);
void func_080D314C(void*,void*,u32);
void func_080CA3FC(void*,void*);
void func_0800DF30(void*,i32);
void *func_0800DFB4(void*);
void func_0800DB0C(void*,i32);
void *func_0800DB6C(void*);
void *func_0800D3B0(void*,i32);
void *func_0800D3D8(void*,i32);
u8 func_0809AF44(void*);
u8 func_0809AF3C(void*);
i32 func_0809AC58(void*);
void func_0804E98C(i32,void*,i32);
typedef struct {u32 season:2;u32 day:5;u32 flag:1;} __attribute__((packed)) Date85;
static inline void append85(u8 *dst,u8 *src) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=127-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
}
typedef union{Date85 f;u8 b;}U85b;
static inline void append85z(u8 *dst,u8 *src,u32 z) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=127-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=z;}
}
static inline u32 DayB(Date85 d){U85b u;u.f=d;return (u32)(u.b<<25)>>27;}
static inline u32 Day85(const Date85 *d){return d->day;}
static inline Date85 subtract85(Date85 *d,u32 n) {
u32 days,seasons,day,t,raw,r2;
if(n<=29){days=n;seasons=0;}else{days=func_080D0706(n,30);seasons=func_080D0692(n,30);}
raw=*(u8*)d;{u32 dd;dd=(raw<<25)>>27;t=days-30;day=dd-t;}r2=raw;
if(day<=29)seasons++;else day-=30;
{u32 s=(r2<<30)>>30;i32 m=-4;u32 v=(s-seasons)&3;*(i8*)d=(*(i8*)d&m)|v;}d->day=day;return *d;
}
void func_08085A80(u8 *p,i32 index) {
TextEntry85 entry;u8 number[20];u8 rec,item;Date85 input1,input2;u32 id,len;u32 zero;u8 *tbl;u8 *s;u8 *buf;void *value; i32 n;
{TextEntry85 *e=D_080FF53C+index;entry=*e;}
switch(entry.kind){
case 0:func_0800DF30(&rec,entry.id);func_080CA3FC(p,func_0800DFB4(&rec));break;
case 2:func_0800DB0C(&item,entry.id);func_080CA3FC(p,func_0800DB6C(&item));break;
case 1:case 3:func_080CA3FC(p,entry.text);break;
case 4:
{u32 o=*(u32*)(p+16)*8;tbl=p+0x6AC;id=*(u32*)(tbl+o);}
{u8 *e=p+id*132;zero=e[0x3B98];}if(!zero){
buf=p+id*132+0x3B9C;{u8 *src;do{src=D_080FF508;}while(0);len=func_080D3330(src);if(len>127)len=127;func_080D314C(buf,src,len);}buf[len]=zero;
if(*(u32*)(p+0x730+*(u32*)(p+16)*4)==9){
void *value;Date85 date1;i32 n;
value=func_0800D3B0(*(u8**)(p+8)+0x5F0,*(u32*)(tbl+(*(u32*)(p+16)<<3)));
if(func_0809AF44(value))append85z(buf,D_080FF61C,zero);else if(func_0809AF3C(value))append85z(buf,D_080FF634,zero);else append85z(buf,D_080FF64C,zero);
n=func_080D0692(func_0809AC58(value),120);
if(n<=9)append85(p+id*132+0x3B9C,D_080FF664);
func_0804E98C(n,number,0);{s=(u8*)(id*132+(u32)p);s+=0x3B9C;do{append85(s,number);}while(0);append85(s,D_080FF668);}
{u32 age=func_0809AC58(value);input1=*(Date85*)(*(u8**)(p+8)+17);date1=subtract85(&input1,age);}
switch(date1.season){case 0:append85(p+id*132+0x3B9C,D_080FF680);break;case 1:append85(p+id*132+0x3B9C,D_080FF684);break;case 2:append85(p+id*132+0x3B9C,D_080FF688);break;case 3:append85(p+id*132+0x3B9C,D_080FF68C);break;}
n=date1.day+1;if(n<=9)append85(p+id*132+0x3B9C,D_080FF664);
func_0804E98C(DayB(date1)+1,number,0);{s=(u8*)(id*132+(u32)p);s+=0x3B9C;append85(s,D_080FF664);append85(s,number);append85(s,D_080FF690);}{u32 o=*(u32*)(p+16)*8;u8 *q=p+0x6B0;n=*(u32*)(q+o);}func_0804E98C(n,number,0);{s=(u8*)(id*132+(u32)p);s+=0x3B9C;append85(s,number);}
}else{
void *value;Date85 date2;i32 n;
value=func_0800D3D8(*(u8**)(p+8)+0x5F0,*(u32*)(tbl+(*(u32*)(p+16)<<3)));
if(func_0809AF44(value))append85z(buf,D_080FF61C,zero);else if(func_0809AF3C(value))append85(buf,D_080FF634);else append85(buf,D_080FF64C);
n=func_080D0692(func_0809AC58(value),120);
if(n<=9)append85(p+id*132+0x3B9C,D_080FF664);
func_0804E98C(n,number,0);{s=(u8*)(id*132+(u32)p);s+=0x3B9C;append85(s,number);append85(s,D_080FF668);}
{u32 age=func_0809AC58(value);input2=*(Date85*)(*(u8**)(p+8)+17);date2=subtract85(&input2,age);}
switch(date2.season){case 0:append85(p+id*132+0x3B9C,D_080FF680);break;case 1:append85(p+id*132+0x3B9C,D_080FF684);break;case 2:append85(p+id*132+0x3B9C,D_080FF688);break;case 3:append85(p+id*132+0x3B9C,D_080FF68C);break;}
n=date2.day+1;if(n<=9)append85(p+id*132+0x3B9C,D_080FF664);
func_0804E98C(DayB(date2)+1,number,0);{s=(u8*)(id*132+(u32)p);s+=0x3B9C;append85(s,D_080FF664);append85(s,number);append85(s,D_080FF6AC);}{u32 o=*(u32*)(p+16)*8;u8 *q=p+0x6B0;n=*(u32*)(q+o);}func_0804E98C(n,number,0);{s=(u8*)(id*132+(u32)p);s+=0x3B9C;append85(s,number);}
}
append85(s,D_080FF6A8);
p[id*132+0x3B98]=1;
}
func_080CA3FC(p,p+id*132+0x3B9C);break;
}
}
