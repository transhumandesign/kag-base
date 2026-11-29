void ChallengeWinAch(CRules@ this) {
    CSteamAchievements@ ach = getSteamAchievements();
    if (ach is null)
        return;
    
    ach.IncrementStat(Steam::challengesCompleted);
}
