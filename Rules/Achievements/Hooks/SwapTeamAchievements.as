void onSwapTeamAch(CPlayer@ this)
{
    CSteamAchievements@ ach = getSteamAchievements();
    CPlayer@ local = getLocalPlayer();
    if (ach is null || local is null || local !is this)
       return;

    ach.Unlock(Steam::SWITCH_TEAMS);
}