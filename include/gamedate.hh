#ifndef GAMEDATE_HH
#define GAMEDATE_HH

#include "prelude.h"

enum Season
{
    SEASON_SPRING,
    SEASON_SUMMER,
    SEASON_AUTUMN,
    SEASON_WINTER,
};

#define NUM_SEASONS 4u

struct PACKED GameDate
{
    Season season : 2;
    u8 day : 5;
    Season GetSeason() const { return season; }
    unsigned int GetDay() const { return day; }
};

struct PACKED ALIGN(2) GameTime
{
    u16 clock_hour : 5;
    u16 clock_minute : 6;
    unsigned int GetHour() const { return clock_hour; }
};

struct GameDateTime
{
    u8 calendarDay; // Low three bits: weekday; high five bits: week count.
    GameDate date;
    GameTime time;
};

extern char const gSeasonNames[][3];
extern char const gSeasonNameNone[];
extern char const gWeekdayNames[][3];

EC char const *GameDate_GetSeasonName(Season season);
EC char const *GameDate_GetWeekdayName(unsigned int week_day);
EC u32 GameDate_GetEffectiveSeason(GameDateTime const &date_time);

#endif // GAMEDATE_HH
