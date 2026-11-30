void onCatapultFireAch(CBlob@ this, CBlob@ firedBlob) {
    CSteamAchievements@ ach = getSteamAchievements();
    if (ach is null)
        return;

    print("1");
    CBlob@ local = getLocalPlayerBlob();
    if (firedBlob is local) {
        print("somehow we're local");
        ach.IncrementStat(Steam::catapultSelf);

        if (firedBlob.getCarriedBlob() !is null 
            && firedBlob.getCarriedBlob().getName() == 'chicken')
                ach.Unlock(Steam::CATAPULT_LAUNCH_SELF_CHICKEN);

        return;
    }

    print("2");
    bool localGunner = local.isAttachedToPoint("GUNNER") && local.isAttachedTo(this);
    if (!localGunner)
        return;

    print("3");
    
    if (firedBlob.getPlayer() !is null)
        ach.IncrementStat(Steam::catapultOther);
    else if (firedBlob.getName() == 'shark')
        ach.Unlock(Steam::CATAPULT_LAUNCH_SHARK);
}