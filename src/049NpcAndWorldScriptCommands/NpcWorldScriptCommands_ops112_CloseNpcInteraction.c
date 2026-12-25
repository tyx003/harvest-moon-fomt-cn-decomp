/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops112_CloseNpcInteraction func_08015150
/* HMcn semantic names: generated ABI aliases */
#define AnimalNameText_BuildFilteredNames func_08011914
#include "prelude.h"

extern u8 D_080F06A0[], D_080F06A4[], D_080F06AC[], D_080EFEB0[], D_080F06D0[],
    D_080EFF28[], D_080F06E8[], D_080F0700[], D_080EFF0C[];
extern u32 func_080D3330(const void *);
extern void *memcpy_(void *, const void *, u32) asm("memcpy");
extern void func_080D32E0(void *, void *);
extern void func_08000608(void *);
extern u8 *func_08009AFC(void *);
extern void AnimalNameText_BuildFilteredNames(void *, i32, void *);
extern void fn_08050B54(void *, void *, i32, i32);
extern void *__builtin_new(u32);

typedef struct {
    u8 data[900];
} TextBuffer14;

static inline TextBuffer14 *append14(TextBuffer14 *buf, const u8 *src) {
    u32 len, remaining, n;
    u8 *end;
    len = func_080D3330(buf->data);
    end = buf->data + len;
    remaining = 899 - len;
    if (remaining) {
        n = func_080D3330(src);
        if (n > remaining) n = remaining;
        memcpy_(end, src, n);
        end[n] = 0;
    }
    return buf;
}

static inline TextBuffer14 *appendDynamic(TextBuffer14 *buf, const u8 *src) {
    u32 len, remaining, n;
    u8 *end;
    u8 *s;
    s = (u8 *)src;
    len = func_080D3330(buf->data);
    end = buf->data + len;
    remaining = 899 - len;
    if (remaining) {
        n = func_080D3330(s);
        if (n > remaining) n = remaining;
        memcpy_(end, src, n);
        s = end;
        s[n] = 0;
    }
    return buf;
}

static inline void show14(i32 flags, void *display, void *text) {
    fn_08050B54(display, text, 0x100, flags);
}

static inline void copy14(const void *src, void *dst, u32 n) {
    memcpy_(dst, src, n);
}

void NpcWorldScriptCommands_ops112_CloseNpcInteraction(u8 *arg) {
    TextBuffer14 buf;
    u8 a[4], b[4], c[4];
    u32 zero;
    u8 *obj;
    void *fresh;

    obj = *(u8 **)(arg + 4);
    {
        u32 *slot = (u32 *)(obj + 0xF0);
        zero = 0;
        if (zero != *slot) func_08000608((void *)*slot);
        *slot = zero;
    }
    buf.data[0] = (u8)zero;
    copy14(D_080F06A0, a, 3);
    copy14(D_080F06A4, b, 2);
    copy14(D_080F06AC, c, 2);
    append14(append14(append14(append14(append14(append14(append14(append14(appendDynamic(append14(&buf, D_080EFEB0), func_08009AFC(*(u8 **)(obj + 0x8C) + 0x14)), D_080F06D0), D_080F06A0), D_080EFF28), D_080F06A0), D_080F06E8), D_080F06A4), D_080F06A0), D_080F06AC);
    AnimalNameText_BuildFilteredNames(obj, 1, &buf);
    append14(append14(append14(append14(append14(&buf, D_080F06AC), D_080F0700), D_080F06A0), D_080EFF0C), D_080F06A4);
    fresh = __builtin_new(900);
    func_080D32E0(fresh, &buf);
    {
        u32 *slot = (u32 *)(obj + 0xF0);
        if ((u32)fresh != *slot) func_08000608((void *)*slot);
        *slot = (u32)fresh;
    }
    if (*(u32 *)(obj + 0xAC) != 0) {
        show14(*(i32 *)(obj + 0xB0), *(void **)(obj + 0xAC), fresh);
        *(u32 *)(obj + 0x9C) = 0x10;
    }
}
