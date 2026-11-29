void onPrincessSaved(bool alive)
{
    CSteamAchievements@ ach = getSteamAchievments();
    if (ach is null)
        return;

    ach.Unlock(alive ? Steam::SAVE_PRINCESS : Steam::KILL_PRINCESS);
}