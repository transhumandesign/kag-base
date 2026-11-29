void onEatAch(CBlob@ this, CBlob@ ate) {
    CSteamAchievements@ ach = getSteamAchievements();
    CBlob@ local = getLocalPlayerBlob();
    if (local is null || ach is null)
        return;
    
    if (local is this) {
        if (ate.getName() == 'flowers')
            ach.Unlock(Steam::USE_FLOWER);
        else if (ate.getName() == 'fishy') {
            ach.SetStat(Steam::usedFishy, 1);
            ach.Unlock(Steam::USE_FISHY);

            ach.SetStat(Steam::usedAnimalTypes, 
                ach.GetStat(Steam::usedChicken) +
                ach.GetStat(Steam::usedBison) +
                ach.GetStat(Steam::usedBison) +
                ach.GetStat(Steam::usedFishy)
            );
        }
    } else if (ate.getDamageOwnerPlayer() is getLocalPlayer()) {
        if (ate.getName() == 'food' && this.getTeamNum() == local.getTeamNum())
            ach.Unlock(Steam::USE_BURGER_ALLY);
        else if (ate.getName() == 'heart' && this.getTeamNum() != local.getTeamNum())
            ach.Unlock(Steam::USE_HEART_ENEMY);
    }
}