#define CLIENT_ONLY

void onInit(CBlob@ this)
{
    this.getCurrentScript().runFlags |= Script::tick_myplayer;
}

void onChangeTeam(CBlob@ this, const int oldTeam)
{
    CSteamAchievements@ ach = getSteamAchievements();
    CBlob@ local = getLocalPlayerBlob();
    if (ach is null || local is null || oldTeam == getRules().getSpectatorTeamNum())
        return;

    if (this.getTeamNum() == local.getTeamNum() && local.isOverlapping(this))
        ach.IncrementStat(Steam::hallCaps);
}