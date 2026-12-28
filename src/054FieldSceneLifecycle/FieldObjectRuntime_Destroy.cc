#define FieldSceneUtilities_QueueScriptRequest sub_0801D9BC
/* HMcn semantic names: generated ABI aliases */
#define FieldObjectRuntime_Destroy func_08017760
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"

/* Field-world object destructor (installs the derived vtable during teardown, then the base vtable):
 * while a farm session is live (byte +0x10C8) it winds the farm down first -
 * unless byte +0x10C9, pick a song (id 0x6D) and either tear down the farm day
 * state (farm+0x1CD4/+0x214C) or hand off {0x23B,0} - then releases everything
 * the manager owns: the object at +0x1050, the six slot pointers
 * +0x10B0..+0x10C8, the four 12-byte records +0x1080..+0x10B0 (owned pointer
 * at +8), the owned pointers at +0x107C, +0x1074..+0x107C, +0x106C..+0x1074 and
 * +0x1058..+0x1068, and the embedded object at +4 (flags 2). flags&1 frees. */
typedef struct {i32 a,b;} PairAB;
extern "C" {
extern u8 D_080E5304[],D_080E55E0[];
void func_08000608(void*); void sub_08000628(void*);
void SoundManager_PlaySongById(void*,i32); i32 D_08008CD8(void*);
void sub_0800ED40(void*); void FieldSceneUtilities_QueueScriptRequest(void*,void*,i32);
void *sub_0801DB58(void*); void D_0803AE3C(void*,i32);
void sub_080A14B4(void*,void*,void*); i32 sub_080A45D8(void*);
void sub_080AC88C(void*,i32); void _call_via_r2(void*,i32,void*);

static inline void DestroyOwnedObj(void *obj) {if(obj) _call_via_r2(obj,3,*(void**)(*(u8**)((u8*)obj+0x24)+8));}
static inline void *firstAvailable(void **it,void **end){if(it!=end)do {if(!(u8)D_08008CD8(*it))return *it;it++;}while(it!=end);return end[-1];}
static inline void DestroyOwnedRange(u8 *first,u8 *last,i32 stride,i32 off) {u8 *cur;u8 *stop;if(first) {cur=last;if(first!=cur) {stop=last-(off?48:8);do {cur-=stride;DestroyOwnedObj(*(void**)(cur+off));}while(stop!=cur);}}}

void FieldObjectRuntime_Destroy(u8 *game,i32 flags) {
    PairAB pair;
    void **it,**v;
    u8 *start;
    void *obj,*farm,*state;

    *(void**)game=D_080E5304;
    if(game[0x10c8]) {
        sub_0800ED40(*(u8**)(game+0x1038)+0x1bd8);
        state=*(u8**)(game+0x1038)+0x1ccc;
        if(!game[0x10c9]) {
            v=(void**)sub_0801DB58(game);
            obj=firstAvailable((void**)v[0],(void**)v[1]);
            SoundManager_PlaySongById(obj,0x6d);
            if(sub_080A45D8(state)!=2) {
                farm=*(void**)(game+0x1038);
                sub_080A14B4((u8*)farm+0x1cd4,state,(u8*)farm+0x214c);
            }
            else {
                {PairAB *out=&pair;i32 value=0x23b,zero=0;out->a=value;out->b=zero;}
                FieldSceneUtilities_QueueScriptRequest(game,&pair,0);
            }
        }
    }
    obj=*(void**)(game+0x1050);if(obj)sub_08000628(obj);
    start=game+0x10b0;
    if(start) {it=(void**)(game+0x10c8);while((void**)start!=it){--it;DestroyOwnedObj(*it);}}
    if(game+0x1080) DestroyOwnedRange(game+0x1080,game+0x10b0,12,8);
    it=(void**)(game+0x107c);obj=*it;if(obj)D_0803AE3C(obj,3);
    DestroyOwnedRange(game+0x1074,(u8*)it,4,0);
    if(game+0x106c) DestroyOwnedRange(game+0x106c,game+0x1074,4,0);
    DestroyOwnedObj(*(void**)(game+0x1068));
    DestroyOwnedObj(*(void**)(game+0x1064));
    DestroyOwnedObj(*(void**)(game+0x105c));
    DestroyOwnedObj(*(void**)(game+0x1058));
    sub_080AC88C(game+4,2);
    *(void**)game=D_080E55E0;
    if(flags&1)func_08000608(game);
}
}
