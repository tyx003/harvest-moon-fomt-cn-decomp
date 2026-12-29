#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 id,a,b; u8 *text; u32 kind;} MenuRec7B;
extern MenuRec7B D_080FD0EC[];
extern u8 D_080FD0D0[],D_080FD154[],D_080FD16C[],D_080FD184[],D_080FD19C[],D_080FD1A0[],D_080FD1B8[],D_080FD1BC[],D_080FD1C0[],D_080FD1C4[],D_080FD1C8[],D_080FD1E0[];
i32 func_080D0692(i32,i32);
i32 func_080D0706(i32,i32);
u32 func_080D3330(void *);
void func_080D314C(void*,void*,u32);
void func_080CA3FC(void*,void*);
void func_0800DF30(void*,i32);
void *func_0800DFB4(void*);
void func_0800DB0C(void*,i32);
void *func_0800DB6C(void*);
void *func_0800C874(void*,u32);
u8 func_0809AF44(void*);
u8 func_0809AF3C(void*);
i32 func_0809AC58(void*);
void func_0804E98C(i32,void*,i32);
typedef struct {u32 season:2;u32 day:5;u32 flag:1;} __attribute__((packed)) Date7B;
static inline void append7B(u8 *dst,u8 *src) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=127-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
}
static inline u32 DayB(const Date7B *d){return d->day;}
static inline Date7B subtract7B(Date7B *d,u32 n) {
u32 days,seasons,day,t,raw,r2;
if(n<=29){days=n;seasons=0;}else{days=func_080D0706(n,30);seasons=func_080D0692(n,30);}
raw=*(u8*)d;{u32 dd;dd=(raw<<25)>>27;t=days-30;day=dd-t;}r2=raw;
if(day<=29)seasons++;else day-=30;
{u32 s=(r2<<30)>>30;i32 m=-4;u32 v=(s-seasons)&3;*(i8*)d=(*(i8*)d&m)|v;}d->day=day;return *d;
}
void func_0807B4C4(u8 *p,i32 index) {
MenuRec7B entry;u8 number[20];u8 rec,item;Date7B input1,date1;u8 *s;void *value;i32 n;
{MenuRec7B *e=D_080FD0EC+index;entry=*e;}
{u8 *buf=p+0x2234;u8 *src=D_080FD0D0;u32 len=func_080D3330(src);if(len>127)len=127;func_080D314C(buf,src,len);buf[len]=0;}
switch(entry.kind){
case 0:func_0800DF30(&rec,entry.id);func_080CA3FC(p,func_0800DFB4(&rec));break;
case 1:func_0800DB0C(&item,entry.id);func_080CA3FC(p,func_0800DB6C(&item));break;
case 2:case 3:func_080CA3FC(p,entry.text);break;
case 4:
{u8 *coop=*(u8**)(p+8)+0x410;u32 o=*(u32*)(p+16)<<3;u8 *tbl=p+0x6AC;value=func_0800C874(coop,*(u32*)(tbl+o));}
if(func_0809AF44(value))append7B(p+0x2234,D_080FD154);else if(func_0809AF3C(value))append7B(p+0x2234,D_080FD16C);else append7B(p+0x2234,D_080FD184);
n=func_080D0692(func_0809AC58(value),120);
if(n<=9)append7B(p+0x2234,D_080FD19C);
func_0804E98C(n,number,0);{s=p+0x2234;do{append7B(s,number);}while(0);append7B(s,D_080FD1A0);}
{u32 age=func_0809AC58(value);input1=*(Date7B*)(*(u8**)(p+8)+17);date1=subtract7B(&input1,age);}
switch(date1.season){case 0:append7B(p+0x2234,D_080FD1B8);break;case 1:append7B(p+0x2234,D_080FD1BC);break;case 2:append7B(p+0x2234,D_080FD1C0);break;case 3:append7B(p+0x2234,D_080FD1C4);break;}
n=date1.day+1;if(n<=9)append7B(p+0x2234,D_080FD19C);
func_0804E98C(DayB(&date1)+1,number,0);{s=p+0x2234;append7B(s,D_080FD19C);append7B(s,number);append7B(s,D_080FD1C8);}
{u32 o=*(u32*)(p+16)*8;u8 *q=p+0x6B0;n=*(u32*)(q+o);}
if(n<=999)append7B(p+0x2234,D_080FD19C);
func_0804E98C(n,number,0);{s=p+0x2234;append7B(s,number);append7B(s,D_080FD1E0);}
func_080CA3FC(p,p+0x2234);break;
}
}
