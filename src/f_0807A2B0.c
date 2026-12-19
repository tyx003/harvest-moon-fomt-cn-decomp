#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 *func_0800E4C0(void *); /* identity: returns save-buffer string pointer */
u8 *func_08009AFC(void *); /* identity: returns its argument */
typedef struct { u32 unk_00; u32 unk_04; u8 *saveData; } TextTemplateOwner;
typedef struct { u8 first, second, third; struct { u8 q[3]; } e[0]; } TemplateToken;
inline static void ReadTemplateToken(TemplateToken *t, u8 *s) { t->first = s[0]; t->second = s[1]; }

/* func_0807A2B0 "ExpandTextTemplate": expands a dialogue text template into
 * dest. Plain text is copied 2 bytes at a time (full-width encoding). Escape
 * tokens starting with '<': a digit ("<0".."<9") is a 5-byte control token
 * dropped from the output; "<p" copies the player name (saveData+0x1BD8,
 * max 13 chars); "<f" copies the farm name (saveData+0x14, max 13); "<cp",
 * "<cf", "<cs" copy 17-char name buffers at saveData+0x21F0/0x21E0/0x2200.
 * At most 14 tokens are expanded; dest is NUL-terminated. */
void func_0807A2B0(TextTemplateOwner *self, u8 *src, u8 *dest)
{
  TemplateToken token;
  u32 cmd;
  i32 tokenCount;
  i32 nameIndex;
  u8 *namePtr;
  tokenCount = 0;
  token.first = src[0]; token.second = src[1];
  if (!token.first) goto finish;
  while (token.first)
  {
    u32 first = token.first;
    if (first == '<')
    {
      u32 second = token.second;
      if (((u8) (second - '0')) <= 9) { src += 5; }
      else {
      cmd = second;
      if (cmd == 'p')
      {
        for (nameIndex = 0; (nameIndex <= 12) && func_0800E4C0(self->saveData + 0x1BD8)[nameIndex]; nameIndex++)
          *(dest++) = func_0800E4C0(self->saveData + 0x1BD8)[nameIndex];
        src += 3;
      }
      else if (cmd == 'f')
      {
        for (nameIndex = 0; (nameIndex <= 12) && func_08009AFC(self->saveData + 20)[nameIndex]; nameIndex++)
          *(dest++) = func_08009AFC(self->saveData + 20)[nameIndex];
        src += 3;
      }
      else if (cmd == 'c')
      {
        token.third = src[2];
        namePtr = 0;
        if (token.third == 'p') namePtr = self->saveData + 0x21F0;
        else if (token.third == 'f') namePtr = self->saveData + 0x21E0;
        else if (token.third == 's') namePtr = self->saveData + 0x2200;
        if (namePtr) { i32 copyIndex; for (copyIndex = 0; copyIndex <= 16 && namePtr[copyIndex]; copyIndex++) *dest++ = namePtr[copyIndex]; }
        src += 4;
      }
      }
    }
    else
    {
      dest[0] = first;
      dest[1] = token.second;
      dest += 2;
      src += 2;
    }
    tokenCount++;
    if (tokenCount > 13) break;
    token.first = src[0]; token.second = src[1];
  }
cmd = 0;
finish:
  *dest = 0;
}
