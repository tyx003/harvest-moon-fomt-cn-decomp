/* HMcn semantic names: generated ABI aliases */
#define SaveData_InitAndLoadRecord func_08011630
#include "prelude.h"
#include "gbaio.h"
typedef struct { u32 f0 : 10; u32 f1 : 6; u32 f2 : 10; u32 f3 : 6; u32 f4 : 10; u32 f5 : 6; } AnimDesc0809;


typedef struct {u32 a:2,b:17,c:1,d:1,e:1,f:1,g:1,rest:8;} Flags116;
typedef struct {u8 pad[44]; Flags116 f;} Big116;
typedef struct __attribute__((packed)){u8 a:2,b:5,c:1;} Byte116;
extern u8 D_080F05D8[];
typedef struct InitBits116 { u32 a,b; u8 c; u8 d:2; u8 e:5; u8 f:1; u16 g:5; u16 h:6; u16 i:5; } InitBits116;
/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

i32 D_080006E4(i32, i32 *, i32, i32);             /* extern */
void *D_08009A50(u8 *, void *);                  /* extern */
void *D_0800E334(u8 *, const char *, u8 *);            /* extern */
M2C_UNK D_0800FF6C(void *);                       /* extern */
M2C_UNK D_080114D8(void *);                       /* extern */
M2C_UNK D_080114F0(void *);                       /* extern */
i32 D_08011568(i32 *, i32);                       /* extern */
M2C_UNK D_0809A2E4(void *);                       /* extern */
M2C_UNK D_0809A5C4(void *);                       /* extern */
M2C_UNK D_0809B40C(void *, i32);                  /* extern */
M2C_UNK D_0809BA20(void *);                       /* extern */
M2C_UNK D_0809BB7C(void *);                       /* extern */
M2C_UNK D_0809BF1C(void *);                       /* extern */
M2C_UNK D_0809C0F4(void *);                       /* extern */
M2C_UNK D_0809C7B0(void *);                       /* extern */
M2C_UNK D_0809C8C4(void *);                       /* extern */
M2C_UNK D_0809E920(void *);                       /* extern */
M2C_UNK D_080A1480(void *);                       /* extern */

static inline void SetErr116(u16 *r, i32 *e, i32 k){*e = *e | k | *r;}
static inline void SetErrA116(u16 *r, i32 *e){i32 v = *e; i32 kk = 0x10000; *e = v | kk | *r;}
static inline void SetErrB116(u16 *r, i32 *e){i32 v = *e; i32 kk = 0x20000; *e = v | kk | *r;}
static inline void SetErrC116(u16 *r, i32 *e){i32 v = *e; i32 kk = 0x30000; *e = v | kk | *r;}
static inline void Fill116(i8*p,i32 n,const i32*v){do{*p=*v;n--;p++;}while(n>0);}
u8 *SaveData_InitAndLoadRecord(u8 *arg0, i32 arg1, i32 arg2, i32 *arg3) {
    Byte116 loc_b; i32 loc_a,loc_c,loc_d,loc_e;
    i32 sp14; i32 zz;
    i32 var_r1;
    i32 var_r1_2;
    i32 var_r1_3;
    i32 var_r1_4;
    i32 var_r3;
    i8 *var_r0;
    i8 *var_r0_2;
    u8 *var_r2;
    i32 temp_r4; Byte116 *bp;
    void *temp_r1;
    void *temp_r1_2;
    void *temp_r2;
    void *temp_r2_2;
    void *var_r0_3;

    
    temp_r1 = arg0 + 8;
    ((InitBits116*)temp_r1)->a=0;
    ((InitBits116*)temp_r1)->b=0;
    ((InitBits116*)temp_r1)->c=0;
    ((InitBits116*)temp_r1)->d=0;
    ((InitBits116*)temp_r1)->e=0;
    ((InitBits116*)temp_r1)->g=0;
    ((InitBits116*)temp_r1)->h=0;
    D_08009A50(arg0 + 0x14, D_080F05D8);
    D_0809A5C4(arg0 + 0x1AA8);

    D_0800E334(arg0 + 0x1BD8, D_080F05D8, (loc_b.a=0,loc_b.b=0,(u8*)&loc_b));
    D_0809B40C(arg0 + 0x1C70, (i32)D_080F05D8);
    D_0800FF6C(arg0 + 0x1CA0);
    temp_r1_2 = arg0 + 0x1CCC;
    {u32 id=0x234;i16 zero;((AnimDesc0809*)temp_r1_2)->f0=id;zero=0;((AnimDesc0809*)temp_r1_2)->f1=zero;((AnimDesc0809*)temp_r1_2)->f2=zero;((AnimDesc0809*)temp_r1_2)->f3=zero;((AnimDesc0809*)temp_r1_2)->f4=zero;}
    D_0809E920(arg0 + 0x1CD4);
    D_0809C0F4(arg0 + 0x214C);
    temp_r2 = arg0 + 0x21CC;
    M2C_FIELD(arg0, i32 *, 0x21CC) = 1;
    M2C_FIELD(temp_r2, i32 *, 4) = 0;
    M2C_FIELD(arg0, i8 *, 0x21E0) = 0;
    M2C_FIELD(arg0, i8 *, 0x21F0) = 0;
    M2C_FIELD(arg0, i8 *, 0x2200) = 0;
    loc_a = 0;
    Fill116((i8*)arg0+0x21D4,8,&loc_a);loc_c=0;Fill116((i8*)temp_r2+16,4,&loc_c);
    D_080114D8(arg0 + 0x2210);
    D_0809A2E4(arg0 + 0x2214);
    temp_r2_2 = arg0 + 0x2C1C;
    {Big116*q=(Big116*)temp_r2_2;q->f.a=3;q->f.b=0;q->f.c=0;q->f.d=0;q->f.e=0;q->f.f=0;q->f.g=0;}
    {struct Entry116 {u8 byte;u16 half;} *entry=(void*)(arg0+0x2C4C);
    var_r1_3 = 9;
    do {
        entry->byte=0;
        entry->half=0;
        entry++;
        var_r1_3 -= 1;
    } while (var_r1_3 != -1); }
    D_080114F0(arg0 + 0x2C74);
    D_0809C7B0(arg0 + 0x2C80);
    D_0809C8C4(arg0 + 0x2E58);
    D_0809BB7C(arg0 + 0x3480);
    var_r2 = arg0 + 0x3494;
    var_r3 = 2;
    do {
        *(i8*)var_r2 &= -0x10;
        var_r2 += 0x10;
        var_r3 -= 1;
    } while (var_r3 != -1);
    D_080A1480(arg0 + 0x34C8);
    D_0809BF1C(arg0 + 0x34D8);
    D_0809BA20(arg0 + 0x34DC);
    zz = 0; do{*arg3 = zz;}while(0);
    loc_d = zz;
    if ((u8)D_080006E4(arg1, &loc_d, arg2, 4) && (temp_r4 = loc_d) == 0x34F4) {
        if (!(u8)D_080006E4(arg1, (i32 *)arg0, arg2 + 4, temp_r4)) {
            SetErrB116((u16 *)(MEM_IWRAM + 0x400), arg3);
            return arg0;
        }
        {i32 off = arg2 + 0x34F8; loc_e = zz; if (!(u8)D_080006E4(arg1, &loc_e, off, 4)) {
            SetErrC116((u16 *)(MEM_IWRAM + 0x400), arg3);
            return arg0;
        }}
        if (D_08011568((i32 *)arg0, temp_r4) == loc_e)
            return arg0;
    }
    SetErrA116((u16 *)(MEM_IWRAM + 0x400), arg3);
    return arg0;
}
