#include "prelude.h"
#define FieldObjectPresentation_SetVaseArticleId func_0801F384
#define FieldObjectPresentation_RefreshFieldObjectPresentation func_0801F178
#define FarmHouse_SetVaseArticleId sub_0800C1B4

void FarmHouse_SetVaseArticleId(void *,u32);
void FieldObjectPresentation_RefreshFieldObjectPresentation(void *);
void FieldObjectPresentation_SetVaseArticleId(u8 *p,u32 value) {
 FarmHouse_SetVaseArticleId(*(u8 **)(p+0x1038)+0x1f4,value);
 FieldObjectPresentation_RefreshFieldObjectPresentation(p);
}
