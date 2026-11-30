void onPlayerCapAch(CBlob@ responsible)
{
    CBlob@ localBlob = getLocalPlayerBlob();
    CSteamAchievements@ ach = getSteamAchievements();

    if (localBlob !is responsible || ach is null)
        return;

    ach.IncrementStat(Steam::flagCaps);
}

void onPlayerReturnAch(CBlob@ responsible)
{
    CBlob@ localBlob = getLocalPlayerBlob();
    CSteamAchievements@ ach = getSteamAchievements();

    if (localBlob !is responsible || ach is null)
        return;

    ach.IncrementStat(Steam::flagReturns);
}

