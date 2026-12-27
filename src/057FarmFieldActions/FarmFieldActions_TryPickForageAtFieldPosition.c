/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_TryPickForageAtFieldPosition func_0801C944
#include "prelude.h"

typedef struct { i32 id; i32 b; u16 c; u16 d; i32 kind; } S1CEC;
typedef struct { u8 flag; u8 pad[3]; i32 kind; i32 x; i32 y; u8 ok; u8 pad2[3]; } PickOut;
typedef struct { i32 cmd; i32 arg; } CmdRec;
typedef struct __attribute__((packed)) { u8 v; } Flag174;
extern u8 D_080F0060[];
u32 D_0800A240(void *p, i32 v);
i32 GetSeason(u8 *p);
u8 sub_080A1F04(u8 *p, i32 a, i32 b);
S1CEC GetForageItem(u8 *p,i32 idx);
void func_0801725C(i32 a, i32 b, i32 c, i32 d, i32 e, Flag174 f, u8 *out);

static inline CmdRec* MakeCmd7(CmdRec*p,i32 id,i32 arg) {p->cmd=id;p->arg=arg;return p;}
i32 FarmFieldActions_TryPickForageAtFieldPosition(u8 *object, i32 id, i32 idx) {
    S1CEC local;
    PickOut out;
    CmdRec cmd;
    i32 found;
    u32 ret;
    i32 stage;
    i32 normalized;
    u32 r8v;
    u32 i;
    u32 j;
    u32 work;
    u32 off;
    u8 *p;
    PickOut *outp;

    found = 0;
    if (id == 2) {
        i = 0;
        r8v = (u32)D_080F0060 + idx;
        do {
            j = 0;
            work = i + 1;
            off = i * 0xAC;
            do {
                p = *(u8 **)(object + 0x1038) + 0x9DC;
                ret=D_0800A240(p+off,*(u8*)r8v);
                normalized=0;
                stage=found;
                if(ret) stage=1|found;
                if(stage) normalized=1;
                found=normalized;
                off += 4;
                j++;
            } while (j <= 0x2A);
            i = work;
        } while (i <= 0x18);
    } else {
        r8v = GetSeason(*(u8 **)(object + 0x1038) + 0x10);
        work = (u32)*(u8 **)(object + 0x1038) + 0x34C8;
        j = 0x60;
        outp = &out;
        do {
            if (sub_080A1F04((u8*)work, j, r8v)) {
                local=GetForageItem((u8*)work,j);
                if (local.b == id) {
                    outp->flag = 0;
                    outp->ok = 1;
                    func_0801725C((i32)*(u8 **)(object + 0x1038) + 0x14,
                                 (i32)*(u8 **)(object + 0x1038) + 0x34C8,
                                 j, r8v, D_080F0060[idx],
                                 (*(Flag174 *)&(Flag174){0}).v ? (Flag174){1} : (Flag174){1}, (u8 *)outp);
                    found = ((u32)(-found | found) >> 31) | (outp->ok ^ 1);
                }
            }
            j++;
        } while (j <= 0x73);
    }
    if (found != 0) {
        u32 *method=(u32*)((u32)*(u32*)object+0x140);
        (*(void (*)(u8 *, CmdRec *, i32))*method)(object, MakeCmd7(&cmd,0x3DD,0), 0);
    }
    return found;
}
