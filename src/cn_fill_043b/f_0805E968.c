#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0680(i32,i32);
/* Transform a fixed-point point by the inverse of a 16.16-ish 2x2 matrix in `mat`. */
void func_0805E968(i32 *x,i32 *y,u32 w,u32 h,i16 *mat) {
i32 fx,fy,t,det,dx,dy,nx,ny; u16 m00,m01,m10,m11;
fx=(*x+(w>>1))<<8;fy=(*y+(h>>1))<<8;
t=mat[0]*0x110;if(t<0)t+=255;m00=(u16)((u32)(t<<8)>>16);
t=mat[1]*0x110;if(t<0)t+=255;m01=(u16)((u32)(t<<8)>>16);
t=mat[2]*0x110;if(t<0)t+=255;m10=(u16)((u32)(t<<8)>>16);
t=mat[3]*0x110;if(t<0)t+=255;m11=(u16)((u32)(t<<8)>>16);
det=((i16)m00*(i16)m11-(i16)m01*(i16)m10)/256;
if(det!=0){
dx=(i16)m11*fx-fy*(i16)m01;dy=fy*(i16)m00-(i16)m10*fx;
if(det==256){nx=dx/256;ny=dy/256;}else if(det==-256){nx=dx/256;nx=-nx;ny=dy/256;ny=-ny;}else{nx=func_080D0680(dx,det);ny=func_080D0680(dy,det);}
*x+=(nx-fx)>>8;*y+=(ny-fy)>>8;}}
