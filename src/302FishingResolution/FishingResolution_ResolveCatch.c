/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit4 func_08010EE4
#include "prelude.h"
#undef EC

typedef struct { u8 kind:1, wrapped:1, rest:6; u8 id, x, y; } Record;
typedef struct {
    void *name;
    u16 length;
    u16 pad06;
    Record item;
    u8 special;
    u8 king;
    u16 pad0E;
    i32 kingId;
    u8 newRecord;
    u8 pad15[3];
} LocalFishEvent;
typedef struct __attribute__((packed)) { u8 id; i8 stamina, fatigue; struct { u8 q[3]; } z[0]; } Food3;
typedef struct __attribute__((packed)) { u16 a; u16 arr[8]; u16 c:12; i8 e:1; } ItemRec;

extern void func_0800EFCC(Record *);
extern void *func_0800EFE4(Record *, i32);
extern void *func_0800F020(Record *, u32);
extern void func_0800DF30(u8 *, i32);
extern i32 func_0800DF38(u8 *);
extern void *func_0800DC88(Food3 *, u32);
extern u32 func_0809C854(u32, i32);
extern i32 func_0809C85C(u8 *, i32);
extern i32 func_0809C8B4(void *, i32);
typedef struct { u8 pad[0x11]; u8 season:2; } FarmSeason;
typedef struct { u8 pad[0x12]; u8 hour:5; } FarmHour;
extern u8 func_0809C7D0(void *, i32, u32);
extern void func_0809A3A8(u8 *, u8 *, i32);
extern u8 func_0800B104(i32, i32);
extern i32 func_0800B120(i32, i32);
extern u8 GameState_GetFlagBit4(u8 *);
extern i32 func_080D099C(void);
extern i32 func_080D0688(i32, i32);
extern u8 D_08104994[];
extern u32 D_0810499C[];
extern u8 D_081049F4[];
typedef struct { u8 minLen; u8 maxLen; u8 pad[30]; } FishEntry;
extern FishEntry D_08104A18[];
extern u8 D_08104A1A[], D_08104A21[], D_08104A28[], D_08104A2F[];

static inline i32 join3(u8 *p, i32 v, i32 shift) { return (*p << shift) | v; }
static inline void InitEv(LocalFishEvent *e, i32 id) {
    e->name = D_08104994;
    e->length = (u16)id;
    func_0800EFCC(&e->item);
    e->special = 0;
    e->king = 0;
    e->kingId = 59;
    e->newRecord = 0;
}

LocalFishEvent func_080A3984(i32 location, u8 rod, u8 *farm)
{
    i32 id;
    LocalFishEvent result;
    i8 kind, roll, cum, negCount, posCount;
    i32 i, j, t, count, diff, sizeClass, v, total, prev, noRecord, updated, start, last;
    u8 article, article2;
    u8 *base;
    u8 *slot;
    i8 *list;
    u8 p;
    id = 0;
    InitEv(&result, id);
    kind = 0;
    roll = func_080D0688(func_080D099C() >> 8, 100);
    cum = 0;
    {
        i32 m;
        for (m = 0; m <= 4; m++) {
            p = D_081049F4[5 * location + m];
            if ((i8)p > 0) {
                t = (i8)cum + p;
                cum = t;
                if (roll < (i8)t) {
                    kind = m;
                    break;
                }
            }
        }
    }
    start = 0;
    last = 0;
    switch (kind) {
    case 1:
        last = 3;
        break;
    case 2:
        start = 4;
        last = 7;
        break;
    case 3:
        start = 8;
        last = 0x34;
        break;
    case 4:
        start = 0x35;
        last = 0x3A;
        break;
    default:
        do { id = -1; } while (0);
        break;
    }
    if (id == -1) {
        result.length = 0;
        goto finish;
    }
    {
    i8 negList[45], posList[45];
    ItemRec rec;
    negCount = 0;
    do { do { do { do { do { do { do { do { posCount = 0; } while (0); } while (0); } while (0); } while (0); } while (0); } while (0); } while (0); } while (0);
    base = 0;
    {
        i32 k;
        for (k = 0; k <= 0x2C; k++) {
            negList[k] = 0;
            posList[k] = 0;
        }
    }
    i = start;
    if (i < last + 1) {
        u8 season = ((FarmSeason *)farm)->season;
        for (; i < last + 1; i++) {
        u8 v8;
        i8 sv;
        switch (season) {
        case 0:
            base = D_08104A1A + 32 * i;
            break;
        case 1:
            base = D_08104A21 + 32 * i;
            break;
        case 2:
            base = D_08104A28 + 32 * i;
            break;
        case 3:
            base = D_08104A2F + 32 * i;
            break;
        }
        v8 = base[location];
        sv = (i8)base[location];
        if (sv == 0)
            continue;
        if (sv < 0)
            v8 = -sv;
        v8 = ((u32)(v8 << 24) + (255u << 24)) >> 24;
        if (rod == 6 || v8 == 7)
            v8 = rod;
        if (rod != (i8)v8)
            continue;
        if ((i8)base[location] > 0) {
            posList[posCount] = i;
            posCount = posCount + 1;
        } else if ((i8)base[location] < 0) {
            negList[negCount] = i;
            negCount = negCount + 1;
        }
    }
    }
    if (posCount == 0 && negCount == 0) {
        do { id = -1; } while (0);
    } else {
        if (posCount > 0 && negCount > 0) {
            if (func_080D0688(func_080D099C() >> 8, 100) <= 0x45)
                negCount = 0;
            else
                posCount = 0;
        }
        if (posCount > negCount) {
            id = posCount;
            base = (u8 *)posList;
        } else {
            id = negCount;
            base = (u8 *)negList;
        }
        if (id > 1)
            id = func_080D0688(func_080D099C() >> 8, id);
        else
            id = 0;
        id = (i8)base[id];
        switch (id) {
        case 2:
            if (func_0809C854((u32)(farm + 0x2C80), 2) != 0)
                id = -1;
            break;
        case 3:
            if (func_0809C854((u32)(farm + 0x2C80), 3) != 0)
                id = -1;
            break;
        case 0x35: {
            if (func_0809C854((u32)(farm + 0x2C80), 0x35) != 0) {
                id = -1;
                break;
            }
            rec.a = 0;
            rec.c = 0;
            rec.e = 0;
            {
                i32 end = (i32)rec.arr;
                u16 zero = 0;
                i32 q = (i32)(rec.arr + 7);
                do { *(u16 *)q = zero; q -= 2; } while (q >= end);
            }
            total = 0;
            for (j = 0; j < farm[0x2C1A]; j++) {
                func_0809A3A8(farm + 0x2214, (u8 *)&rec, j);
                switch (rec.a) {
                case 0x7A: case 0x80: case 0x81:
                    if (rec.e)
                        total++;
                    break;
                }
            }
            if (total <= 2)
                id = -1;
            break;
        }
        case 0x36:
            if (func_0809C854((u32)(farm + 0x2C80), 0x36) != 0) {
                id = -1;
                break;
            }
            if ((u8)(((FarmHour *)farm)->hour - 8) <= 0xB)
                id = -1;
            break;
        case 0x37:
            if (func_0809C854((u32)(farm + 0x2C80), 0x37) == 0)
                break;
            id = -1;
            break;
        case 0x38: {
            i32 have;
            if (func_0809C854((u32)(farm + 0x2C80), 0x38) != 0) {
                id = -1;
                break;
            }
            have = 0;
            if (func_0800B104((i32)(farm + 0x54), 0x3D))
                have = func_0800B120((i32)(farm + 0x54), 0x3D);
            if (func_0800B104((i32)(farm + 0x54), 0x3E))
                have = have + func_0800B120((i32)(farm + 0x54), 0x3E);
            if (func_0800B104((i32)(farm + 0x54), 0x3F))
                have = have + func_0800B120((i32)(farm + 0x54), 0x3F);
            if ((u32)have <= 0xC7)
                id = -1;
            break;
        }
        case 0x39: {
            u8 owned;
            if (func_0809C854((u32)(farm + 0x2C80), 0x39) != 0) {
                id = -1;
                break;
            }
            owned = func_0809C854((u32)(farm + 0x2C80), 0x35) != 0;
            if (func_0809C854((u32)(farm + 0x2C80), 0x36))
                owned = owned + 1;
            if (func_0809C854((u32)(farm + 0x2C80), 0x37))
                owned = owned + 1;
            if (func_0809C854((u32)(farm + 0x2C80), 0x38))
                owned = owned + 1;
            if (func_0809C854((u32)(farm + 0x2C80), 0x3A))
                owned = owned + 1;
            if (owned <= 4)
                id = -1;
            break;
        }
        case 0x3A:
            if (func_0809C854((u32)(farm + 0x2C80), 0x3A) != 0) {
                id = -1;
                break;
            }
            if (GameState_GetFlagBit4(farm) == 0)
                id = -1;
            break;
        }
    }
    }
    if (id == -1) {
        result.length = 0;
        goto finish;
    }
    {
    struct { Record r; struct { u8 q[3]; } z[0]; } itemB;
    Food3 food;
    if (id <= 7) {
        if (id != 2) {
            u8 *ap = &article;
            u32 aid = D_0810499C[id];
            func_0800DF30(ap, aid);
            func_0800F020(&itemB.r, article);
            result.item = itemB.r;
            func_0800DF30(&article2, aid);
            result.name = (void *)func_0800DF38(&article2);
            result.length = 0;
        } else {
            result.special = 1;
            result.name = (void *)func_0809C8B4(farm + 0x2C80, 2);
            result.length = 0;
        }
    } else {
        result.length = D_08104A18[id].minLen;
        diff = D_08104A18[id].maxLen - result.length;
        if (diff > 0) {
            i32 r = func_080D099C();
            LocalFishEvent *e1 = &result, *e2 = &result;
            e1->length = e2->length + func_080D0688(r >> 8, diff + 1);
        }
        sizeClass = 0xA2;
        if (result.length <= 0x19)
            sizeClass = 0xA0;
        else if (result.length <= 0x31)
            sizeClass = 0xA1;
        func_0800DC88(&food, sizeClass);
        v = join3((u8 *)&food.stamina, food.id, 8);
        v = join3((u8 *)&food.fatigue, v, 16);
        func_0800EFE4(&itemB.r, v);
        result.item = itemB.r;
        result.name = (void *)func_0809C8B4(farm + 0x2C80, id);
        if (id > 0x34) {
            result.king = 1;
            result.kingId = id;
        }
    }
    }
finish:
    if (id != -1 + (i32)(((u32)(u16)(u32)(rod + id)) >> 16)) {
        noRecord = (func_0809C85C(farm + 0x2C80, id) == 0);
        updated = func_0809C7D0(farm + 0x2C80, id, result.length);
        if (noRecord == 0 && updated != 0)
            result.newRecord = 1;
    }
    return result;
}
