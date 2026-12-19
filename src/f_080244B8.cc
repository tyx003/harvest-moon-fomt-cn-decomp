#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
struct Box247 { i16 x1,y1,x2,y2; Box247(u32 a,u32 b,u32 c,u32 d,i32 dx,i32 dy):x1(dx+a),y1(dy+b),x2(dx+c),y2(dy+d){} Box247 Moved(i32 x,i32 y)const{return Box247(x1,y1,x2,y2,x,y);} };
struct Vec247 { Vec247(){} Vec247(const i32 &a,const i32 &b):x(a),y(b){} i16 x,y; };
struct Map247 {const void*data;const void*indices;u16 width,height;};
namespace Api247 {extern "C" bool func_080ABAA8(u8*,u16*); inline bool call(const Map247* m,const Box247& b){ return (bool)func_080ABAA8((u8*)m,(u16*)&b); }}
extern "C" Vec247 func_080244B8(const Map247*map,const Box247&box){
 i32 yn,ynb,ypb,yp,xn,xnb,xp,xpb; {const i32&rq=ynb; const i32&r1=ypb; const i32&r2=yp; const i32&r3=xnb; const i32&r4=xpb;}
 if(!(u8)Api247::call(map,box))return Vec247(0,0);
 yn=~((box.y2-1)&7); do{do{ynb=yn+HZ(yn);}while(0);}while(0); yp=8-(box.y1&7); ypb=yp+HZ(yp); xn=~((box.x2-1)&7); do{do{xnb=xn+HZ(xn);}while(0);}while(0); xp=8-(box.x1&7); do{xpb=xp+HZ(xp);}while(0);
 if (!(Api247::call(map,box.Moved(0,yn))))return Vec247(0,yn);
 if (!(Api247::call(map,box.Moved(0,yp))))return Vec247(0,yp);
 if (!(Api247::call(map,box.Moved(xn,0))))return Vec247(xn,0);
 if (!(Api247::call(map,box.Moved(xp,0))))return Vec247(xp,0);
 if (!(Api247::call(map,box.Moved(xn,yn))))return Vec247(xn,yn);
 if (!(Api247::call(map,box.Moved(xp,ynb))))return Vec247(xp,ynb);
 if (!(Api247::call(map,box.Moved(xnb,yp))))return Vec247(xnb,yp);
 if (!(Api247::call(map,box.Moved(xpb,ypb))))return Vec247(xpb,ypb);
 return Vec247(0,0); }
