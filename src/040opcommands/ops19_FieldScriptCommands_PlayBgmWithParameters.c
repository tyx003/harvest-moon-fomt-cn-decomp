/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops19_PlayBgmWithParameters func_0801229C
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"

void SoundManager_PlaySongById(void *, u16);
void D_08008B90(void *, u16);
void D_08008BB8(void *, u16);
void D_08008C30(void *, u16);
void D_08008C40(void *, u16, u16);
void D_08008C5C(void *, i16, u16);
void D_08008C78(void *, i8, u16);
void D_08008C94(void *, u8, u16);
void D_08008CB0(void *, u8, u16);
void D_08008CCC(void *);
static inline void setC4(void *p,u16 x) { D_08008C40(p,x,0xFFFF); }
static inline void setC68(void *p,i16 x) { D_08008C5C(p,x,0xFFFF); }
static inline void setC84(void *p,i8 x) { D_08008C78(p,x,0xFFFF); }
static inline void setCA0(void *p,u8 x) { D_08008C94(p,x,0xFFFF); }
static inline void setCBC(void *p,u8 x) { D_08008CB0(p,x,0xFFFF); }
typedef struct { u16 f0, f2; i16 f4; i8 f6; u8 f7, f8; } Data080123E0;
void FieldScriptCommands_ops19_PlayBgmWithParameters(u8 *obj, i32 type, u32 color, Data080123E0 *data) {
    u8 *base;
    u8 *p;
    u16 n;
    base = *(u8 **)(obj + 4);
    n = color;
    p = base + 0xBC;
    switch (type) {
    case 0: SoundManager_PlaySongById(p, n); break;
    case 1: D_08008B90(p, n); break;
    case 2: D_08008BB8(p, n); break;
    }
    base += 0xBC;
    D_08008CCC(base);
    D_08008C30(base, data->f0);
    setC4(base, data->f2);
    setC68(base, data->f4);
    setC84(base, data->f6);
    setCA0(base, data->f7);
    setCBC(base, data->f8);
}
