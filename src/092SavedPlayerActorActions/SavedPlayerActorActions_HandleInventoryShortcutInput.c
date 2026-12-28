/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_HandleInventoryShortcutInput func_0802D984
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
i32 IsRecordEmpty();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Handles inventory actions from the current key state and updates the UI and feedback sound. */
static inline u8 *keyBytes(void *ui){return ui;}
u8 SoundManager_Unresolved_08008CD8(void*); void SoundManager_PlaySongById(void*,i32);
i32 func_0800DCE8(void*); i32 func_0800DD1C(void*); i32 func_0800DD8C(void*);
i32 func_0800F1E4(void*); void func_0800F1EC(void*,void*); u8 func_0800F368(void*); void func_0800F370(void*);
void func_08025564(void*,i32); void func_080255CC(void*,i32); void func_080257D4(void*,i32); void func_0802A56C(void*);
typedef struct {void **first, **last;} SoundPlayerRange;
static inline void *findAvailableSoundPlayer(u8 *ui) { SoundPlayerRange *r; void **i, **end; void *root; root=*(void**)ui; r=((SoundPlayerRange *(*)(void*))(*(void **)(*(u8**)root+0x14c)))(root); i=r->first; end=r->last; while(i!=end) {if(!SoundManager_Unresolved_08008CD8(*i)) return *i; i++;} return end[-1]; }
void SavedPlayerActorActions_HandleInventoryShortcutInput(u8 *ui,u8 *keyInput) {
union KeyFlags {u32 word; struct {u32 a:1,b:1,c:1,d:1,e:1,f:1,g:1,h:1,i:1,j:1;} bits; u8 bytes[4];};
struct {u32 record; union KeyFlags held,pressed;} locals;
locals.held.word=0; locals.pressed.word=0;
if(keyInput){locals.held.word=*(u16*)keyInput; locals.pressed.word=*(u16*)(keyInput+4);}
if(ui[0xc3]) ui[0x3c]=0;
else if(keyBytes(&locals.held)[1]&2) {
 if(((locals.pressed.word<<25)>>31)|((locals.pressed.word<<26)>>31)) {
 if((u8)IsRecordEmpty(*(u8**)(ui+0x38)+0x54)){ui[0x3c]=0x16;ui[0x79]=1;SoundManager_PlaySongById(findAvailableSoundPlayer(ui),0x67);} else ui[0x3c]=0;
 } else if(((locals.pressed.word<<24)>>31)|((locals.pressed.word<<27)>>31)) {
 if((u8)IsRecordEmpty(*(u8**)(ui+0x38)+0x54)){ui[0x3c]=0x16;ui[0x79]=2;SoundManager_PlaySongById(findAvailableSoundPlayer(ui),0x67);} else ui[0x3c]=0;
 } else if(keyBytes(&locals.pressed)[0]&1) {
 if((u8)IsRecordEmpty(*(u8**)(ui+0x38)+0x54)) func_080255CC(ui,1); else func_08025564(ui,1);
 } else if(keyBytes(&locals.pressed)[0]&2) {
 if((u8)IsRecordEmpty(*(u8**)(ui+0x38)+0x54)) func_080257D4(ui,0);
 else if(!func_0800F368(*(u8**)(ui+0x38)+0x54)&&!func_0800F1E4(*(u8**)(ui+0x38)+0x54)) {
 u8 *actionTarget; i32 foodStatA,foodStatB; func_0800F1EC(&locals.record,*(u8**)(ui+0x38)+0x54); actionTarget=*(u8**)(ui+0x14); foodStatA=func_0800DCE8(&locals.record); foodStatB=func_0800DD1C(&locals.record);
 ((void(*)(void*,i32,i32))(*(void**)(actionTarget+0x64)))(ui,foodStatA,foodStatB);
 if(!func_0800DD8C(&locals.record)){ui[0x3c]=0xf;SoundManager_PlaySongById(findAvailableSoundPlayer(ui),0x65);} else {ui[0x3c]=0x10;SoundManager_PlaySongById(findAvailableSoundPlayer(ui),0x66);}
 func_0802A56C(ui); func_0800F370(*(u8**)(ui+0x38)+0x54);
 } else ui[0x3c]=0;
 } else if(keyBytes(&locals.pressed)[1]&1) ui[0x3c]=0;
} else {
 if((u8)IsRecordEmpty(*(u8**)(ui+0x38)+0x54)){ui[0x3c]=0x16;ui[0x79]=3;SoundManager_PlaySongById(findAvailableSoundPlayer(ui),0x67);} else ui[0x3c]=0;
}
}
