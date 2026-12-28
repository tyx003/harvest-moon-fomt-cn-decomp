#include "prelude.h"
#define ActorMotion_SelectAnimation func_0802B9DC
#define ActorMotion_StartForwardMotion func_0802BBFC
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef unsigned char u8;typedef unsigned short u16;typedef unsigned int u32;typedef int i32;
struct MotionBE7C {
 u32 unknown[3];i32 x,y;u32 unknown14;i32 z;
 void Set(i32 vx,i32 vy,i32 vz){x=vx;y=vy;z=vz;}
};
struct ActorBE7C {
 u32 unknown0[8];u8 facing;u8 unknown21[0x13];u8 state;
 MotionBE7C motion;u8 refresh;u8 unknown55[3];u8 active;
 i32 GetFacing()const{return facing;}
};
extern "C" u16 ActorMotion_SelectAnimation(ActorBE7C*);
extern "C" void func_08031F44(void*,u32);
extern "C" void ActorMotion_StartForwardMotion(ActorBE7C*const obj){
 switch(obj->GetFacing()){
 case 2: obj->motion.Set(-0x1AAAA,0,0);break;
 case 3: obj->motion.Set(0x1AAAA,0,0);break;
 case 1: obj->motion.Set(0,-0x1AAAA,0);break;
 case 0: obj->motion.Set(0,0x1AAAA,0);break;
 }
 obj->state=1;obj->active=1;
 func_08031F44(obj,ActorMotion_SelectAnimation(obj));obj->refresh=1;
}
