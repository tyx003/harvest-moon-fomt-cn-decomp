#include "prelude.h"
#include "gbaio.h"

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct{u32 w[8];}Frame;
typedef struct{i32 q,c;}Pair;
typedef i32 (*DrawFn38)(i32,i32,i32,i32,i32,Frame*,u32,i32,void*);
void func_080A4244(void*,i32,void*);void func_080A437C(void*,void*,i32);
typedef struct{u16 x,y;}Pos;extern Pos D_080F16AA[];
static inline Frame getframe(u8*p){u8*owner;u32*vt;u32 idx;owner=*(u8**)(p+40);vt=*(u32**)owner;idx=*(u16*)(p+52);idx*=4;return ((Frame(*)(void*,u16))vt[4])(owner,*(u16*)(idx+*(u8**)(p+44)));}
static inline i32 Draw9(u64 fn,i32 a,i32 b,i32 c,i32 d,i32 e,Frame*f,u32 g,i32 h,void*i){return ((DrawFn38)(u32)fn)(a,b,c,d,e,f,g,h,i);}
static inline u8*p12(u8*p){return p+12;}static inline u8*p16(u8*p){return p+16;}
static inline i32 draw(DrawFn38 fn,u8*p,Pair*pair,i32 x,i32 y,i32 z,Frame*fr){
i32 r;i32 a,t;u32 *words=(u32*)p;u32 b;u32 c;
do{do{do{do{do{do{a=pair->c;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);do{do{do{do{b=*words++;}while(0);}while(0);}while(0);}while(0);c=words[1];b+=HZ(c);b+=HZ(c);b+=HZ(c);b+=HZ(c);
if((i32)(-c|c)<0){i32 rr=fn(a,x,y,255,z,fr,b,*(u16*)p12(p),p16(p));r=rr+HZ(rr);}else r=0;return r;
}
static inline i32 drawa(DrawFn38 fn,u8*p,Pair*pair,i32 x,i32 y,i32 z,Frame*fr){
i32 r;i32 a;u32 b;u32 c;
a=pair->c;b=*(u32*)p;c=*(u32*)(p+8);
if((i32)(-c|c)<0)r=fn(a,x,y,255,z,fr,b,*(u16*)p12(p),p16(p));else r=0;return r;
}
static inline void anim(DrawFn38 fn,u8*p,i32 x,const i32 y,const i32 z,Pair*pair){
Frame fr;Frame*fp;i32 drawn;
fr=getframe(p);fp=&fr;
drawn=drawa(fn,p,pair,x,y,z,fp);
if(drawn){i32 active=p[60];u8*dirty=p+60;if(active){func_080A4244(p,pair->q,(u8*)fp+8);if(p[61])func_080A437C(p,(u8*)fp+16,1);else if(!p[62]){func_080A437C(p,(u8*)fp+16,1);p[62]=1;}*dirty=0;}}
p=0;}
static inline void item(DrawFn38 fn,u8*p,u8*o,Pair ctx,i32 x,i32 y){
if(p[0x4d]){i32 ax=*(i16*)(p+0x42)-x,ay,z,t;Pair*pair;Frame fr;Frame*fp;i32 drawn;ay=HZ(p);t=*(i16*)(p+0x44);{u32 zz=HZ(t);if(zz){t=ay;}}do{do{do{do{do{do{do{do{ay=t-y;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0); z=0x7fff;pair=&ctx;
fr=getframe(p);fp=&fr;
drawn=drawa(fn,p,pair,ax,ay,z,fp);
if(drawn){i32 active=p[60];u8*dirty=p+60;if(active){func_080A4244(o,pair->q,(u8*)fp+8);if(p[61])func_080A437C(o,(u8*)fp+16,1);else if(!p[62]){func_080A437C(o,(u8*)fp+16,1);p[62]=1;}*dirty=0;}}
p[0x4d]=0;}else p[0x4d]=1;
}
static inline void group(DrawFn38 fn,u8*g,Pair ctx,i32 x,i32 y){
u32 i;
for(i=0;i<*(u32*)g;i++){u8*q=g+4+i*0x50;u8*o=(g+i*0x50)+4;item(fn,q,o,ctx,x,y);};
}
static inline void upload(DrawFn38 fn,u8*p,Pair*pp,i32 x,i32 y,i32 mode){
Frame*fr;do{fr=(Frame*)(p+40);}while(0);
if(draw(fn,p,pp,x,y,0x8000,fr)){u8*flag=p+72;if(*flag){do{do{fr=(Frame*)((u32)fr+HZ(fr));}while(0);}while(0);func_080A4244(p,pp->q,(u8*)fr+8);func_080A437C(p,(u8*)fr+16,mode);*flag=0;}}
}
static inline void uploadg(DrawFn38 fn,u8*p,Pair*pp,i32 x,i32 y,i32 mode,u32 gv){
Frame*fr;do{fr=(Frame*)(p+40);}while(0);{u32 zv=HZ(gv);if(zv){*(u32*)p=(gv+1)*((gv+2)*((gv+3)*((gv+4)*((gv+5)*(gv+6)))));}}
if(draw(fn,p,pp,x,y,0x8000,fr)){u8*flag=p+72;if(*flag){do{do{fr=(Frame*)((u32)fr+HZ(fr));}while(0);}while(0);func_080A4244(p,pp->q,(u8*)fr+8);func_080A437C(p,(u8*)fr+16,mode);*flag=0;}}
}
static inline void fixed(DrawFn38 fn,u8*p,Pair ctx,i32 x,i32 y,u32 gv){
uploadg(fn,p,&ctx,300-x,100-y,1,gv);
}
static inline void tiled(DrawFn38 fn,u8*p,Pair ctx,i32 x,i32 y){
upload(fn,p,&ctx,p[0x51]*8-({i32 t=x-240;t;}),(*(i32*)(p+0x4c)>>16)-y,0);
}
static inline u8 hidden(u8*g,u32 i){u8*f=g+0x144;return f[i];}
static inline void last(DrawFn38 fn,u8*g,Pair ctx,i32 x,i32 y){
u32 i;Pos*tab=D_080F16AA;
for(i=0;i<5;i++){if(!hidden(g,i))anim(fn,g+4+i*0x40,tab[i].x-x,tab[i].y-y,0x8000,&ctx);}
}
static inline void rdpair(Pair*out,u8*v){i32 a,b;a=*(i32*)v;b=*(i32*)(v+8);out->q=a;out->c=b;}
void func_08038804(u8*owner,u8*input){
i32 x=*(i16*)(input+12),y=*(i16*)(input+14);
Pair ctx;DrawFn38 fn=(DrawFn38)(MEM_IWRAM + 0x4DC);u32 gh;u32 gv;
rdpair(&ctx,input);
{u32 z=HZ(gh);if(z){owner=(u8 *)((gh+1)*((gh+2)*((gh+3)*(gh+4))));}}gv=HZ(x);if(*(u8**)(owner+20)){u8*g=*(u8**)(owner+20);Pair c2=ctx;u32 i;for(i=0;i<*(u32*)g;i++){u8*q=g+4+i*0x50;u8*o=(g+i*0x50)+4;item(fn,q,o,c2,x,y);gv=HZ(i);}}
if(*(u8**)(owner+8))fixed(fn,*(u8**)(owner+8),ctx,x,y,gv);
if(*(u8**)(owner+12))tiled(fn,*(u8**)(owner+12),ctx,x,y);
if(*(u8**)(owner+16)){u8*g=*(u8**)(owner+16);Pair c4=ctx;u32 i;Pos*tab=D_080F16AA;u32 gw;gw=HZ(g);for(i=0;i<5;i++){if(!hidden(g,i)){{u32 zw=HZ(gw);if(zw){*(u32*)g=(gw+1)*((gw+2)*((gw+3)*((gw+4)*((gw+5)*(gw+6)))));}}anim(fn,g+4+i*0x40,tab[i].x-x,({i32 ay;do{ay=tab[i].y-y;}while(0);ay;}),0x8000,&c4);}gw=HZ(i);}}
}
