#define SavedActorPresentation_ApplyPoseState func_08020F78
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
i32 SavedActorPresentation_ApplyPoseState(void *object, i32 arg1, u8 arg2);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef unsigned char u8;typedef unsigned short u16;typedef int i32;
struct FamilyActor {u8 base[32];u8 facing;u8 unknown21;u16 animation;u8 rest[28];u8 locked;u8 state;};
extern "C" {
i32 func_08020EA0(FamilyActor&,i32);
i32 func_08020EC4(FamilyActor&,i32);
void func_08031F44(FamilyActor&,i32);
void func_08031F2C(FamilyActor&,i32);
void func_0801FE14(FamilyActor&,i32);
void func_08032118(FamilyActor&,i32,i32);
void func_0803215C(FamilyActor&);
void SavedActorPresentation_ApplyPoseState(FamilyActor& object,i32 a,i32 facing){
 i32 n;
 if(a!=12 && object.locked)a=12;
 n=func_08020EA0(object,a);
 if(object.animation!=n)func_08031F44(object,n);
 if(object.facing!=facing)func_08031F2C(object,facing);
 func_0801FE14(object,func_08020EC4(object,a));
 if(a!=object.state){n=-1;if(a==8)n=8;if(n>=0)func_08032118(object,n,1);else func_0803215C(object);}
 object.state=a;
}
}
