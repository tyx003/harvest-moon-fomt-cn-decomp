#include "gamedate.hh"

// The translated ROM supplies these encoded strings at 0x080EFD52,
// 0x080EFD60 and 0x080EFD63 respectively.
EC char const * GameDate_GetSeasonName(Season season)
{
    if (season < NUM_SEASONS)
    {
        return gSeasonNames[season];
    }

    return gSeasonNameNone;
}

EC char const * GameDate_GetWeekdayName(unsigned int week_day)
{
    if (week_day < 7)
    {
        return gWeekdayNames[week_day];
    }

    return gSeasonNameNone;
}

EC u32 GameDate_GetEffectiveSeason(GameDateTime const & date_time)
{
    GameDate const & date = date_time.date;
    GameTime const & time = date_time.time;

    if (date.GetDay() == 0 && time.GetHour() < 6)
    {
        /* Before 06:00 on the first day, use the previous season. */
        return (date.GetSeason() % NUM_SEASONS - 1u) % NUM_SEASONS;
    }

    return date.GetSeason();
}
