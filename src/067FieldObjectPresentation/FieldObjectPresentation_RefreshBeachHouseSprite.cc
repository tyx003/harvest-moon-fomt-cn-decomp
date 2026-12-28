#include "prelude.h"
#define FieldObjectPresentation_RefreshBeachHouseSprite func_0801F070

typedef struct {u8 pad[18];u8 mode:5;u8 x:3;} B12;
extern "C" {
i32 _call_via_r1(void*,void*);
void _call_via_r2(void*,i32,void*);
void *__builtin_new(i32);
void *sub_080A4A30(void*,void*,i32,void*,i32,i32,bool);
}
static inline void AssignRegion(void **slot, void *nw) {if(nw!=*slot){void *old=*slot;if(old)_call_via_r2(old,3,*(void**)(*(u8**)((u8*)old+36)+8));}*slot=nw;}
extern "C" void FieldObjectPresentation_RefreshBeachHouseSprite(u8 *obj){u32 b;void *z;
if(_call_via_r1(obj,(*(void***)obj)[5])==35){
b=((B12*)*(void**)(obj+0x1038))->mode;
if(b>3){if(b<=8){AssignRegion((void**)(obj+0x1064),sub_080A4A30(__builtin_new(64),obj+0xFF4,0,obj,5,27,false));}else if(b<=15){AssignRegion((void**)(obj+0x1064),sub_080A4A30(__builtin_new(64),obj+0xFF4,1,obj,5,27,false));}else if(b<=18){AssignRegion((void**)(obj+0x1064),sub_080A4A30(__builtin_new(64),obj+0xFF4,2,obj,5,27,false));}else{AssignRegion((void**)(obj+0x1064),sub_080A4A30(__builtin_new(64),obj+0xFF4,3,obj,5,27,false));}}else{AssignRegion((void**)(obj+0x1064),sub_080A4A30(__builtin_new(64),obj+0xFF4,3,obj,5,27,false));}
}else{void **slot2=(void**)(obj+0x1064);z=0;if(z!=*slot2){void *old=*slot2;if(old)_call_via_r2(old,3,*(void**)(*(u8**)((u8*)old+36)+8));}*slot2=z;}}
