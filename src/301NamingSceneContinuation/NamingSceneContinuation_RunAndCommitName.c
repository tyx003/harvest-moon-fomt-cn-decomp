/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputSceneCtor func_08007080
#define EntryName_InputSceneDtor func_080070AC
#define EntryName_InputSceneRun func_080070DC
#define EntryName_GetName func_08007118
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* func_080A372C: commit step of the naming screen for animals, the child and
 * the player. self->type selects the possessive title string (D_08104958:
 * "Horse's", D_08104960 "Cow's", D_08104968 "Sheep's", D_08104970
 * "Chicken's", D_08104978 "Child's", D_08104980 "Your"); any other type only
 * moves the owned object out to *out. Builds the title text object
 * (func_08007080), moves it (func_080070DC) and releases the moved-out
 * temporary (sub_080D3960, flags 3 via its vtable slot 2). Then locates the
 * target in the save/game-state block at self->base: 0 the horse
 * (func_08009C44, farm at base+20), 1/2 cow/sheep number self->index in
 * the barn list at base+1520 (func_0800D3B0/func_0800D3D8), 3 chicken
 * self->index in the coop at base+1040 (func_0800C874), 4 the child
 * (func_080A043C at base+7380), 5 the player record at base+7128, and stores
 * the entered name from func_08007118 (func_0809AC78 / func_0809E558 /
 * func_0800E988). Finally ownership of the dialog object moves to *out
 * (TakeOwnedOut) and the title object is destroyed (func_080070AC, flags 2). */
typedef struct { u32 vtable; void *owned; u8 *base; u32 type; u8 index; } Obj3D;
extern u8 D_08104958[], D_08104960[], D_08104968[], D_08104970[], D_08104978[], D_08104980[];
void *EntryName_InputSceneCtor(void*,i32,i32); void **EntryName_InputSceneRun(void**,void**); void EntryName_InputSceneDtor(void*,i32);
void *EntryName_GetName(void*); void *func_08009C44(void*); void *func_0800D3B0(void*,i32); void *func_0800D3D8(void*,i32); void *func_0800C874(void*,i32); void *func_080A043C(void*);
void func_0809AC78(void*,void*); void func_0809E558(void*,void*); void func_0800E988(void*,void*);
void sub_080D3960(void*,i32,void*);
static inline void TakeOwnedOut(void **out, Obj3D *p) { void *v = p->owned; p->owned = 0; *out = v; }
void **func_080A372C(void **out, Obj3D *self) {
    i32 titleText;
    void *title[2];
    void *moved;
    void *named;
    titleText = 0;
    switch (self->type) {
    case 0: titleText = (i32)D_08104958; break;
    case 1: titleText = (i32)D_08104960; break;
    case 2: titleText = (i32)D_08104968; break;
    case 3: titleText = (i32)D_08104970; break;
    case 4: titleText = (i32)D_08104978; break;
    case 5: titleText = (i32)D_08104980; break;
    default: TakeOwnedOut(out, self); return out;
    }
    EntryName_InputSceneCtor(title, titleText, 0);
    EntryName_InputSceneRun(&moved, title);
    if (moved) ((void (*)(void *, i32))((*(void ***)moved)[2]))(moved, 3);
    switch (self->type) {
    case 0: named = func_08009C44(self->base + 20); goto status;
    case 1: named = func_0800D3B0(self->base + 1520, self->index); goto status;
    case 2: named = func_0800D3D8(self->base + 1520, self->index); goto status;
    case 3: named = func_0800C874(self->base + 1040, self->index);
    status: if (named) func_0809AC78(named, EntryName_GetName(title)); break;
    case 4: named = func_080A043C(self->base + 7380); if (named) func_0809E558(named, EntryName_GetName(title)); break;
    case 5: named = self->base; named = (u8*)named + 7128; func_0800E988(named, EntryName_GetName(title)); break;
    default: { void *v; v = self->owned; self->owned = 0; *out = v; ((i32 (*)(void*,i32))EntryName_InputSceneDtor)(title, 2); return out; }
    }
    TakeOwnedOut(out, self); EntryName_InputSceneDtor(title, 2);
    return out;
}
