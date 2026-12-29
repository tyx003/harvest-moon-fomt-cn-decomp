#include "prelude.h"
#undef EC

i32 func_0800F1E4(void*);
u8 func_0800F368(void*);
void *func_0800F1EC(void*,void*);
u8 func_0800F238(void*);
u32 func_0800F324(void*);
char *func_0800DC98(void*);
char *func_0800DDB4(void*);
char *func_0800DF38(void*);
char *func_0800DFB4(void*);
i32 func_0809B56C(void*);
char *func_0809AC2C(void*);
void *func_0800C874(void*,u32);
i32 func_0809B6E4(void*);
u8 func_0809AF3C(void*);
u8 func_0809AF44(void*);
u32 func_0800FFB0(void*);
void func_0804E98C(u32,void*,u32);
u32 func_080D3330(const char*);
void *func_080D314C(void*,const void*,u32);
extern char D_08118BF4[],D_08118BFC[],D_08118C04[],D_08118C0C[],D_08118C18[],D_08118C20[],D_08118C2C[],D_08118C34[],D_08118C3C[],D_08118C58[];
extern char *D_08118C94;
static inline u32 capped99(const char *s,u32 cap) {
 u32 n=func_080D3330(s);
 if(n>cap)n=cap;
 return n;
}
static inline void copy99(char *d,const char *s) {
 u32 n=capped99(s,99);
 func_080D314C(d,s,n);
 d[n]=0;
}
static inline void append99(char *d,const char *s) {
 u32 len=func_080D3330(d);
 char *p=d+len;
 u32 space=99-len;
 u32 n;
 if(space) {
 n=capped99(s,space);
 func_080D314C(p,s,n);
 p[n]=0;
 }
}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline void cat99(char *d,const char *s1,const char *s2) {
 u32 len=func_080D3330(d);
 char *p=d+len;
 u32 space=99-len;
 u32 n;
 if(space) {
 n=capped99(s1,space);
 func_080D314C(p,s2,n);
 p[n]=0;
 }
}
static inline char *CopyName(char *dst, char *src)
{
    u32 n;
    u32 len;
    u32 lim;
    char *p;
    char *q;
    n = func_080D3330(src);
    if (n > 99)
        n = 99;
    func_080D314C(dst, src, n);
    dst[n] = 0;
    p = D_08118C94;
    len = func_080D3330(dst);
    q = dst + len;
    lim = 99 - len;
    if (lim != 0) {
        n = func_080D3330(p);
        if (n > lim)
            n = lim;
        func_080D314C(q, p, n);
        q[n] = 0;
    }
    return dst;
}
static inline char *FormatName(u8 *o,char *d,void *item) {
 char *result=0;
 u8 rec[4];
 char name[12];
 u8 a,b;
 void *animal;
 char *tail;char *out;
 *d=0;
 switch(func_0800F1E4(item)) {
 case 0:
 if((u8)func_0800F368(item)) {
 func_0800F1EC(rec,item);
 result=CopyName(d,func_0800DC98(rec));
 } else {func_0800F1EC(rec,item);result=func_0800DDB4(rec);}
 break;
 case 1:
 if((u8)func_0800F368(item)) {
 a=func_0800F238(item);
 result=CopyName(d,func_0800DF38(&a));
 } else {b=func_0800F238(item);result=func_0800DFB4(&b);}
 break;
 case 2:
 if (func_0809B56C(*(u8**)(o+8)+0x1C70)==1) copy99(d,D_08118BF4); else copy99(d,D_08118BFC);
 {char *nm=func_0809AC2C(*(u8**)(o+8)+0x1C70);cat99(d,(char *)((u32)nm+HZ(nm)),nm);}
 result=d;
 break;
 case 3:
 animal=func_0800C874(*(u8**)(o+8)+0x410,func_0800F324(item));
 if (func_0809B6E4(animal)==1) copy99(d,D_08118C04); else copy99(d,D_08118C0C);
 tail=func_0809AC2C(animal);
 cat99(d,(char *)((u32)tail+HZ(tail)),tail);
 if((u8)func_0809AF44(animal))append99(d,D_08118C18);
 else if((u8)func_0809AF3C(animal))append99(d,D_08118C20);
 else append99(d,D_08118C2C);
 result=d;
 break;
 case 4:
 copy99(d,D_08118C34);
 func_0804E98C(func_0800FFB0(*(u8**)(o+8)+0x1CA0),name,0);
 append99(d,D_08118C3C);
 out=d;
 {char *base=out;u32 len=func_080D3330(base);char *p=base+len;u32 space=99-len;u32 n;if(space){n=capped99(name,space);func_080D314C(p,name,n);p[n]=0;}
 append99(base,D_08118C58);}
 result=d;
 break;
 case 5:break;
 }
 return result;
}
char *func_080CEF10(u8 *o,char *d,void *item) { return FormatName(o,d,item); }
