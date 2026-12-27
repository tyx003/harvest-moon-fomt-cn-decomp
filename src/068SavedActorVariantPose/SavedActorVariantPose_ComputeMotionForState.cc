#define SavedActorVariantPose_ComputeMotionForState func_08021D40
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef unsigned char u8;
typedef short i16;
typedef int i32;
typedef unsigned int u32;
struct FamilyBox { i16 x1,y1,x2,y2; };
struct FamilyMapBox:FamilyBox { FamilyMapBox(FamilyBox const& b):FamilyBox(b){} };
struct FamilyBase {
 u8 data[20];
 virtual ~FamilyBase();
 virtual FamilyBox GetBox() const;
};
struct FamilyEntity:FamilyBase {
 i32 xspeed,yspeed;u8 facing;
};
extern "C" i32 SavedActorVariantPose_ComputeMotionForState(FamilyEntity& object,u32 index) {
 switch(index){default:case 0:case 3:case 4:case 5:return 0;case 1:return 0x8000;case 2:return 0x10000;case 6:break;}
 FamilyBox box_a=FamilyMapBox(object.GetBox());
 FamilyBox& box=box_a;
 i32 size=16;
 switch(object.facing){default:break;case 0:case 1:size+=box.y2-box.y1;break;case 2:case 3:size+=box.x2-box.x1;break;}
 return (size<<16)/12;
}
