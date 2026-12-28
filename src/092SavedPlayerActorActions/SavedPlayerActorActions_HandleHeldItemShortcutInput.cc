/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_HandleHeldItemShortcutInput func_0802D740
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* u16 view of a key word (keeps &held as a halfword pointer for codegen). */
static inline u16 *heldHalf(void *p){return (u16 *)p;}
/* u8 view of a key word (byte-wise key tests). */
static inline u8 *keysBytesDC(void *p){return (u8 *)p;}
extern "C" {
u8 SoundManager_Unresolved_08008CD8(void*); void SoundManager_PlaySongById(void*,i32);
/* Item-table stat: D_080EDD24[id] byte 5 + (i8)rec[1], -100 if id > 0xAA. */
i32 func_0800DCE8(void*);
/* Item-table stat: byte 6 + (i8)rec[2], 100 if invalid. */
i32 func_0800DD1C(void*);
/* Item-table flag bit (byte 4 bit 0), 0 if invalid. */
i32 func_0800DD8C(void*);
/* Record predicates: func_0800F1E4/func_0800F368 = "cannot act on it". */
i32 func_0800F1E4(void*); void func_0800F1EC(void*,void*); u8 func_0800F368(void*); void func_0800F370(void*);
/* Tab/cursor scroll handlers (arg 1 = up/left repeat, 0 = down/right). */
void func_08025564(void*,i32); void func_080255CC(void*,i32); void func_080257D4(void*,i32); void func_0802A56C(void*);
/* Empty/invalid record check (predicate of 0x0800F1A4). */
i32 IsRecordEmpty(void*);
}
typedef struct {void **first, **last;} RangeDC;
/* Picks a music player: the first idle one in the root's player list
 * (vtable slot +0x14c returns the list), or the last entry. */
static inline void *findDC(u8 *p) { RangeDC *r; void **i, **end; void *root; root=*(void**)p; r=((RangeDC *(*)(void*))(*(void **)(*(u8**)root+0x14c)))(root); i=r->first; end=r->last; while(i!=end) {if(!SoundManager_Unresolved_08008CD8(*i)) return *i; i++;} return end[-1]; }


/* Fills a 2-word event record {0x3ce, 0} for the root's event slot +0x140. */
static inline void *eventD9(u32 *p){u32 *q=p;q[0]=0x3ce;q[1]=0;return q;}
/* Action input handler for the scene. scene[0xc3] forces result 0.
 * With A or L held (held bits 0/9) plus a direction repeat (up/left =
 * repeat bits 6/5, down/right = 7/4) it scrolls the selection through
 * func_08025564/func_080255CC, choosing by whether the record slot at
 * (*(scene+0x38))+0x54 is empty. With B held (keys bit 1): A+L or A alone
 * posts event {0x3ce,0} through the root's vtable slot +0x140; L alone
 * acts on the record in the slot - copies it (func_0800F1EC), computes its
 * two item-table stats (func_0800DCE8/func_0800DD1C), calls the handler at
 * *(*(scene+0x14))+0x64 with them, then sets result byte scene[0x3c] to
 * 0xF or 0x10 depending on the item-table flag (func_0800DD8C) and plays
 * song 0x65 or 0x66 accordingly, refreshes the scene (func_0802A56C) and
 * clears the record (func_0800F370); with no record it calls func_080257D4.
 * With R held (keys bit 8) the result byte becomes the B-held flag 2,
 * otherwise 0. */
extern "C" void SavedPlayerActorActions_HandleHeldItemShortcutInput(u8 *scene,u8 *input){
struct {u32 record;u32 eventA[2],eventB[2];u32 held,keys;} locals;
u16 repeat;u32 flags;u8 active;
locals.held=0;locals.keys=0;repeat=0;
if(input){locals.held=*(u16*)input;locals.keys=*(u16*)(input+4);repeat=*(u16*)(input+8);}
if(scene[0xc3]){scene[0x3c]=0;}
else if((((locals.held<<31)>>31)|((locals.held<<22)>>31))){
if((((u32)repeat<<25)>>31)|(((u32)repeat<<26)>>31)){
if(!(u8)IsRecordEmpty(*(u8**)(scene+0x38)+0x54))func_08025564(scene,1);else func_080255CC(scene,1);return;}
flags=(((u32)repeat<<24)>>31)|(((u32)repeat<<27)>>31);
{u32 t;t=((locals.keys<<31)>>31)|flags;flags=((locals.keys<<22)>>31)|t;}
if(flags){if(!(u8)IsRecordEmpty(*(u8**)(scene+0x38)+0x54))func_08025564(scene,0);else func_080255CC(scene,0);return;}
if((active=keysBytesDC(&locals.keys)[0]&2)){
if((*heldHalf(&locals.held)&0x201)==0x201){void *root;root=*(void**)scene;((void(*)(void*,void*,i32))(*(void**)(*(u8**)root+0x140)))(root,eventD9(locals.eventA),0);scene[0x3c]=0;}
else if(keysBytesDC(&locals.held)[0]&1){void *root;root=*(void**)scene;((void(*)(void*,void*,i32))(*(void**)(*(u8**)root+0x140)))(root,eventD9(locals.eventB),0);scene[0x3c]=0;}
else if(keysBytesDC(&locals.held)[1]&2){
if(!(u8)IsRecordEmpty(*(u8**)(scene+0x38)+0x54)){
if(!func_0800F368(*(u8**)(scene+0x38)+0x54)&&!func_0800F1E4(*(u8**)(scene+0x38)+0x54)) {
 u8 *rec; i32 stat1,stat2; func_0800F1EC(&locals.record,*(u8**)(scene+0x38)+0x54); rec=*(u8**)(scene+0x14); stat1=func_0800DCE8(&locals.record); stat2=func_0800DD1C(&locals.record);
 ((void(*)(void*,i32,i32))(*(void**)(rec+0x64)))(scene,stat1,stat2);
 if(!func_0800DD8C(&locals.record)){scene[0x3c]=0xf;SoundManager_PlaySongById(findDC(scene),0x65);} else {scene[0x3c]=0x10;SoundManager_PlaySongById(findDC(scene),0x66);}
 func_0802A56C(scene); func_0800F370(*(u8**)(scene+0x38)+0x54);
 } else {scene[0x3c]=0;}
}else func_080257D4(scene,0);
}
}else if(keysBytesDC(&locals.keys)[1]&1)scene[0x3c]=active;
}else scene[0x3c]=0;
}
