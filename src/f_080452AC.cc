#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

enum Season4564 { SEASON_SPRING = 0, SEASON_SUMMER = 1, SEASON_AUTUMN = 2, SEASON_WINTER = 3 };

struct __attribute__((packed)) GameDate {
    Season4564 season:2;
    u8 day:5;
    GameDate() {}
    GameDate(Season4564 s, u32 d) {
        season = s;
        day = d;
    }
    bool operator==(GameDate o) const {
        return season == o.season && day == o.day;
    }
    GameDate &operator++() {
        u32 d = day;
        d++;
        if (d == 30) {
            GameDate tmp;
            tmp.season = season;
            tmp.season = (Season4564)(tmp.season + 1);
            season = tmp.season;
            d = 0;
        }
        day = d;
        return *this;
    }
};

static inline GameDate AddDays(GameDate d, u32 n) {
    u32 wrap = 0;
    u32 day = d.day + n;
    if (day > 29) {
        wrap = 1;
        day -= 30;
    }
    GameDate tmp;
    tmp.season = d.season;
    tmp.season = (Season4564)(tmp.season + wrap);
    d.season = tmp.season;
    d.day = day;
    return d;
}

struct __attribute__((packed)) Cal4564 {
    u32 cycle:3;
    u32 day:5;
    void NextYear() {
        u32 n = cycle + 1;
        if (n > 6) {
            n = 0;
            if (day <= 28)
                day = day + 1;
        }
        cycle = n;
    }
};

struct Rec4564 {
    Cal4564 calendar;
    GameDate when;
    u8 pad[2];
    Rec4564(const Cal4564 &cal, const GameDate &date) {
        calendar = cal;
        when = date;
    }
};

extern "C" {
void *func_080A02B0(void *, i32);
u32 func_0809DED4(void *);
u32 func_0809DEE4(void *);
void func_0809DF30(void *);
void func_0809DF58(void *);
GameDate func_0800E4C8(void *);
i32 func_0809C0CC(void *, u16);
void func_0809C0E4(void *, u16);
void func_0809C0E8(void *, u16);
i32 func_0809FEC8(void *);
GameDate func_0809F8AC(void *, u32, const GameDate &);
void func_080A0EB0(void *, const Rec4564 &);
i32 func_080AD5EC(const GameDate &);
}

// Handles festival/request scheduling for one item: enable/disable by mode 0,
// check/create a schedule by mode 1, or grow the item until done by mode 2.
void func_080452AC(void *save, u16 id, i32 itemIndex, i32 mode, u32 threshold, bool alternate) {
    void *schedule = (void *)((u8 *)*(i32 *)((u8 *)save + 0x350) + 0x214C);
    void *item = func_080A02B0((void *)((u8 *)*(i32 *)((u8 *)save + 0x350) + 0x1CD4), itemIndex);
    if (item == 0)
        return;
    switch (mode) {
    case 0:
        if ((u8)func_0809C0CC(schedule, id) != 0)
            func_0809C0E8(schedule, id);
        return;
    case 1: {
        u32 count;
        if (alternate == 0)
            count = func_0809DED4(item);
        else
            count = func_0809DEE4(item);
        if (count < threshold)
            func_0809C0E4(schedule, id);
        return;
    }
    case 2: {
        for (;;) {
            u32 count;
            if (alternate == 0)
                count = func_0809DED4(item);
            else
                count = func_0809DEE4(item);
            if (count >= threshold)
                break;
            if (alternate == 0)
                func_0809DF30(item);
            else
                func_0809DF58(item);
        }
        if ((u8)func_0809C0CC(schedule, id) != 0)
            func_0809C0E8(schedule, id);
        if (alternate)
            return;
        if (func_0809DED4(item) != 5)
            return;
        u8 *p = (u8 *)*(i32 *)((u8 *)save + 0x350);
        GameDate candidate = AddDays(*(GameDate *)(p + 0x11), 7);
        Cal4564 calendar = *(Cal4564 *)(p + 0x10);
        if ((*(GameDate *)(p + 0x11)).season == SEASON_WINTER && candidate.season == SEASON_SPRING) {
            calendar.NextYear();
        }
        void *farm = (void *)((u8 *)*(i32 *)((u8 *)save + 0x350) + 0x1CD4);
        i32 kind = func_0809FEC8(farm);
        if (kind != 0) {
            GameDate today = func_0800E4C8((void *)((u8 *)*(i32 *)((u8 *)save + 0x350) + 0x1BD8));
            GameDate festival = func_0809F8AC(farm, kind, today);
            if (candidate == festival) {
                Season4564 prev = candidate.season;
                ++candidate;
                Season4564 next = candidate.season;
                if (prev == SEASON_WINTER && next == SEASON_SPRING) {
                    calendar.NextYear();
                }
            }
        }
        GameDate today = func_0800E4C8((void *)((u8 *)*(i32 *)((u8 *)save + 0x350) + 0x1BD8));
        if (candidate == today) {
            Season4564 prev = candidate.season;
            ++candidate;
            Season4564 next = candidate.season;
            if (prev == SEASON_WINTER && next == SEASON_SPRING) {
                calendar.NextYear();
            }
        }
        if ((u8)func_080AD5EC(candidate)) {
            u8 prev = candidate.season;
            ++candidate;
            u8 next = candidate.season;
            if (prev == SEASON_WINTER && next == SEASON_SPRING) {
                calendar.NextYear();
            }
        }
        if ((u8)func_080AD5EC(candidate)) {
            u8 prev = candidate.season;
            ++candidate;
            u8 next = candidate.season;
            if (prev == SEASON_WINTER && next == SEASON_SPRING) {
                calendar.NextYear();
            }
        }
        func_080A0EB0((void *)((u8 *)*(i32 *)((u8 *)save + 0x350) + 0x1CD4), Rec4564(calendar, candidate));
        return;
    }
    }
}
