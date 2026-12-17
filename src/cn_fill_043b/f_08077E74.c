#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 id,n; u32 payload[5];} SpriteQueueEntry;
typedef struct { SpriteQueueEntry *begin; SpriteQueueEntry *end; i32 pad; SpriteQueueEntry *cap; } SpriteQueue;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
static inline const u32 *LargerCount(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *AllocateSpriteStorage(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline SpriteQueueEntry *AllocateSpriteEntries(u32 n) { return n != 0 ? (SpriteQueueEntry *)AllocateSpriteStorage(n * 28) : 0; }
static inline SpriteQueueEntry *CopySpriteEntries(SpriteQueueEntry *first, SpriteQueueEntry *last, SpriteQueueEntry *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline SpriteQueueEntry *FillSpriteEntries(u32 n, SpriteQueueEntry *first, const SpriteQueueEntry *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void DestroySpriteEntries(SpriteQueueEntry *first, SpriteQueueEntry *last) { for (; first != last; first++) { } }
static inline void FreeSpriteStorage(SpriteQueueEntry *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void GrowAndInsertSpriteEntries(SpriteQueue *v, SpriteQueueEntry *pos, u32 n, const SpriteQueueEntry *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *LargerCount(&old_size, &n);
    SpriteQueueEntry *new_start = AllocateSpriteEntries(len);
    SpriteQueueEntry *new_finish;
    new_finish = new_start;
    new_finish = CopySpriteEntries(v->begin, pos, new_finish);
    if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; }
    else { new_finish = FillSpriteEntries(n, new_finish, x); }
    { SpriteQueueEntry *l = v->end; DestroySpriteEntries(v->begin, l); }
    FreeSpriteStorage(v->begin);
    { SpriteQueueEntry *ec = (SpriteQueueEntry *)(len * 28 + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline void QueueSpriteEntry(SpriteQueue *v, const SpriteQueueEntry *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else { GrowAndInsertSpriteEntries(v, v->end, 1, x); }
}
typedef struct {u32 a[5];} SpritePayload;
typedef struct __attribute__((packed,aligned(2))) {u32 id:10; i32 x:16; i32 y:16;} SpriteRecord;
typedef struct {u8 data[32];u16 count;} AnimationList;
static inline AnimationList*GetAnimationList(u8*p){return (AnimationList*)(p+0x19C);}
typedef struct SpriteKeyNode {u32 color;struct SpriteKeyNode *parent,*left,*right;u8 key[4];u8 count;} SpriteKeyNode;
typedef struct {u32 pad;SpriteKeyNode *header;u32 count;} SpriteKeyTree;
typedef struct {u16 x0,y0,x1,y1;u8 data[4];} SpriteRegion;
typedef struct {u8 key[4];SpriteRegion *regions;} SpriteRule;
typedef struct {u8 key[4];u8 value;} SpriteKeyValue;
extern SpriteRule D_080FCB08[];
extern u8 D_080FCCA8[],D_080FCCB0[];
void func_080E27F4(SpriteKeyNode **,SpriteKeyTree*,SpriteKeyNode**,SpriteKeyValue*);
void func_0805E568(void*,void*,u32,i32);
static inline i32 SpriteKeyLess(u8*a,u8*b){i32 r=0;if(a[0]<b[0] || (!(b[0]<a[0]) && a[1]<b[1]))r=1;return r;}
static inline i32 SpriteNodeEqual(SpriteKeyNode**a,SpriteKeyNode**b){i32 r=0;if(*a==*b)r=1;return r;}
static inline void FindSpriteKeyLowerBound(SpriteKeyNode **out,SpriteKeyTree *tree,u8*key){SpriteKeyNode *lower,*node; i32 less;lower=tree->header;node=lower->parent;while(node){less=SpriteKeyLess(node->key,key);if(!less){lower=node;node=lower->left;}else node=node->right;}*out=lower;}
/* Selects a sprite rule, counts its uses, and queues an animation entry. */
void func_08077E74(u8 *renderer,u8 *spriteRecord,u32 animationIndex){
struct {SpriteQueueEntry entry; union {u32 transfer[5]; struct {SpriteKeyNode *lowerNode,*end,*result,*copy;SpriteKeyValue pair;SpriteKeyNode *hint;} t;} u;} scratch;
u8 *key; u32 id; u32 queueId; SpriteRule *spriteRule; SpriteRegion *matchingRegion,*regionCursor; i32 x,y; SpriteKeyTree *keyTree; SpriteKeyNode *keyNode,*lowerNode; i32 isLess,keyMissing; u8 count,variant; u32 spriteKind; SpriteQueue *queue; SpriteQueueEntry *entry; 
if(animationIndex>=GetAnimationList(renderer)->count)return;
key=0;id=((SpriteRecord*)spriteRecord)->id;
if(id<=51){
spriteRule=&D_080FCB08[id];matchingRegion=spriteRule->regions;
if(matchingRegion){x=(i16)((SpriteRecord*)spriteRecord)->x;y=(i16)((SpriteRecord*)spriteRecord)->y;regionCursor=matchingRegion;
while(regionCursor->x0<regionCursor->x1 && regionCursor->y0<regionCursor->y1){if(regionCursor->x0<=x && x<regionCursor->x1 && regionCursor->y0<=y && y<regionCursor->y1){key=regionCursor->data;break;}regionCursor++;}}
if(!key)key=spriteRule->key;
}else if(id-52<=255)key=D_080FCCA8;
else if(id-308<=255)key=D_080FCCB0;
if(!key)return;
entry=&scratch.entry;keyTree=(SpriteKeyTree*)(renderer+0x1DC);
FindSpriteKeyLowerBound((SpriteKeyNode**)scratch.u.transfer,keyTree,key);
keyMissing=0;
scratch.u.t.end=keyTree->header;
if(SpriteNodeEqual((SpriteKeyNode**)scratch.u.transfer,&scratch.u.t.end) || SpriteKeyLess(key,(*(SpriteKeyNode**)scratch.u.transfer)->key))keyMissing=1;
if(keyMissing){scratch.u.t.copy=*(SpriteKeyNode**)scratch.u.transfer;{i32 zero=0;SpriteKeyValue *pair=&scratch.u.t.pair; *(u32*)pair->key=*(u32*)key;pair->value=zero;}{SpriteKeyNode **hint=&scratch.u.t.hint;scratch.u.t.hint=scratch.u.t.copy;func_080E27F4(&scratch.u.t.result,keyTree,hint,&scratch.u.t.pair);}*(SpriteKeyNode**)scratch.u.transfer=scratch.u.t.result;}
keyNode=*(SpriteKeyNode**)scratch.u.transfer;
spriteKind=key[0];count=keyNode->count++;variant=key[1];queueId=(u8)count*8+spriteKind;
func_0805E568(scratch.u.transfer,renderer+0x19C,animationIndex,256);
entry->id=queueId;entry->n=variant;*(SpritePayload*)entry->payload=*(SpritePayload*)scratch.u.transfer;
queue=(SpriteQueue*)(renderer+0x1CC);QueueSpriteEntry(queue,&scratch.entry);
}
