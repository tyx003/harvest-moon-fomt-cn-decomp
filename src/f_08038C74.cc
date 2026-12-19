#include "prelude.h"

extern "C" {
typedef struct MenuEntry38 {u32 head[9]; void *vt; u32 words[5]; u8 bytes[4];} MenuEntry38;
/* A list of up to five menu entries (owned at obj+16); destroying it runs
 * the virtual destructor (vtable+8) on every live entry. */
typedef struct MenuList38 {u32 count; MenuEntry38 entries[5]; u8 flags[5]; MenuEntry38*begin(){return entries;} MenuEntry38*end(){return entries+count;} ~MenuList38(); static void operator delete(void*);} MenuList38;
typedef struct __attribute__((packed)) Flag38 {u8 v;} Flag38;
extern u8 D_080E6868[];                             /* menu entry vtable */
void *__builtin_new(u32); void func_08000608(void*); void sub_080DC88C(void*,void*); void sub_080A47E4(void*,i32); void sub_080A4A30(void*,i32,i32,void*,i32,i32,Flag38);
/* copy constructor of the 36-byte entry header (head[]) */
/* Appends a copy of src to the list (count <= 5): copy-constructs the
 * header, installs the entry vtable, then copies the payload words/bytes. */
static inline void AppendEntry(MenuList38 *list,MenuEntry38 *src) {MenuEntry38 *dst; if(list->count<=4) {dst=&list->entries[list->count]; if(dst) {sub_080DC88C(dst,src);dst->vt=D_080E6868; *(struct Copy38 {u32 words[5];}*)dst->words=*(struct Copy38*)src->words;dst->bytes[0]=src->bytes[0];dst->bytes[1]=src->bytes[1];dst->bytes[2]=src->bytes[2];dst->bytes[3]=src->bytes[3];}list->count++;}}
static inline void DestroyEntries(MenuEntry38*last,MenuEntry38*first){for(;first!=last;++first)(*(void(**)(void*,i32))((u8*)first->vt+8))(first,2);}
inline MenuList38::~MenuList38(){DestroyEntries(end(),begin());}
inline void MenuList38::operator delete(void*p){func_08000608(p);}
/* Stores *source into *slot, destroying the previous list if it differs. */
static inline MenuList38 * AssignOwnedList(MenuList38 **slot,MenuList38 **source){MenuList38*list=*source;MenuList38*old=*slot;if(list!=old&&old){old->~MenuList38();func_08000608(old);}*slot=list;return list;}
/* Builds this object's five-entry menu list (owned at obj+16): allocates a
 * MenuList38 and appends five entries constructed by sub_080A4A30 around
 * the root object's vtable+0x78 getter - mode 2 for the first entry, mode 1
 * for the next two, mode 0 for the last two, each with flag byte 0 and the
 * scratch entry destroyed afterwards - then swaps the new list into
 * obj+16, destroying any previous one. */
void func_08038C74(u8 *obj) {
MenuList38 *menu; MenuList38 *allocated; void *root; void **owner; u32 i; MenuList38 **slot; Flag38 flag; MenuEntry38 item;
allocated=(MenuList38*)__builtin_new(0x14c);owner=*(void***)obj;menu=allocated;root=*owner;menu->count=0;
for(i=0;i<=4;i++) {
switch(i){
case 0: sub_080A4A30(&item,(*(i32(**)(void*))(*(u8**)root+0x78))(root),2 ,root,4,28,(flag.v=0,flag));AppendEntry(menu,&item);sub_080A47E4(&item,2);break;
case 1:case 2: sub_080A4A30(&item,(*(i32(**)(void*))(*(u8**)root+0x78))(root),1 ,root,4,28,(flag.v=0,flag));AppendEntry(menu,&item);sub_080A47E4(&item,2);break;
case 3:case 4: sub_080A4A30(&item,(*(i32(**)(void*))(*(u8**)root+0x78))(root),0 ,root,4,28,(flag.v=0,flag));AppendEntry(menu,&item);sub_080A47E4(&item,2);break;
}
menu->flags[i]=0;
}
AssignOwnedList((MenuList38**)(obj+16),&menu);
}

}
