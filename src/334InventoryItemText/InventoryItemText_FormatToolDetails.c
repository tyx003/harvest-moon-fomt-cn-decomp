#include "prelude.h"
#undef EC

i32 func_0800DB10(u8*); u8 *func_0800DB6C(u8*);
i32 func_0800E4D0(u8*); i32 func_0800E4DC(u8*); i32 func_0800E4FC(u8*); i32 func_0800E92C(u8*); i32 func_0800E938(u8*); i8 func_0800E530(u8*,u8);
void func_0804E98C(i32,u8*,i32); void *func_080D314C(void*,const void*,unsigned long); u32 func_080D3330(u8*);
extern u8 D_08118B94[],D_08118BA4[],D_08118BAC[],D_08118BB0[],D_08118BB4[],D_08118BBC[],D_08118BC8[],D_08118BD4[],D_08118BD8[],D_08118BDC[],D_08118BE0[],D_08118BE8[];
static inline u8 *Append(u8*d,u8*s){u32 l,n,c;u8*p;l=func_080D3330(d);p=d+l;c=99-l;if(c){n=func_080D3330(s);if(n>c)n=c;func_080D314C(p,s,n);p[n]=0;}return d;}
static inline u8 *AppendDynamic(u8*d,u8*s){u32 l,n,c;u8*p;u8 *src=s;n=(u32)s;l=func_080D3330(d);p=d+l;c=99-l;if(c){n=func_080D3330((u8*)n);if(n>c){u32 delta=n-c;n-=delta;}func_080D314C(p,src,n);p[n]=0;}return d;}
typedef struct {u8 ch;u8 nul;} CharacterPair;
static inline void Character(u8*d,u8 c){u32 l,n;if(c){l=func_080D3330(d);n=l+1;if(n<=99){((CharacterPair *)(d+l))->ch=c;((CharacterPair *)(d+n))->ch=0;}}}
u8 *func_080CE86C(u8 *o,u8*d,u8*item,u8 flag){
u8 a[8],b[8],c[8],id,id2; i32 kind,x,y,z;u8 *result;
kind=func_0800DB10(item);result=0;*d=0;
if(kind==80){if(!flag){result=func_0800DB6C(item);goto done;}
x=func_0800E4D0(*(u8**)(o+8)+0x1BD8);y=func_0800E4DC(*(u8**)(o+8)+0x1BD8);z=func_0800E4FC(*(u8**)(o+8)+0x1BD8);
func_0804E98C(x,a,3);func_0804E98C(y,b,3);func_0804E98C(z,c,3);
Append(Append(Append(Append(Append(Append(Append(Append(Append(d,D_08118B94),D_08118BA4),a),D_08118BAC),c),D_08118BB0),D_08118BB4),b),D_08118BBC);
result=d;goto done;}else if(kind==76){func_0804E98C(func_0800E938(*(u8**)(o+8)+0x1BD8),a,10);Append(Append(Append(d,D_08118BC8),a),D_08118BD4);
result=d;goto done;}else if(kind==0||kind==8||kind==16||kind==24||kind==40){u8 *s;
id=func_0800E530(*(u8**)(o+8)+0x1BD8,*item);s=func_0800DB6C(&id);Append(d,D_08118BD8);
while(*s!=13){Character(d,*s++);}Append(d,D_08118BDC);while(*s){Character(d,*s++);}
result=d;goto done;}else if(kind==32){u8 *s;id2=func_0800E530(*(u8**)(o+8)+0x1BD8,*item);s=func_0800DB6C(&id2);Append(d,D_08118BD8);while(*s!=13){Character(d,*s++);}Append(d,D_08118BDC);while(*s){Character(d,*s++);}func_0804E98C(func_0800E92C(*(u8**)(o+8)+0x1BD8),a,3);Append(Append(Append(d,D_08118BE0),a),D_08118BE8);
result=d;goto done;}else if((u32)(kind-33)<=3||kind==38||kind==39){u8 *s;func_0804E98C(func_0800E92C(*(u8**)(o+8)+0x1BD8),a,3);s=func_0800DB6C(item);Append(Append(Append(AppendDynamic(d,s),D_08118BE0),a),D_08118BE8);
result=d;goto done;}else {fallback: result=func_0800DB6C(item);goto done;}
result=d;done:return result;
}

