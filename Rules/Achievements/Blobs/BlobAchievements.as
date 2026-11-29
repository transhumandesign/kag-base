#define CLINET_ONLY

#include "AnimalConsts.as";

void onInit(CBlob@ this)
{
    this.getCurrentScript().runFlags |= Script::tick_myplayer;
}

void onTick(CBlob@ this)
{
    CSteamAchievements@ ach = getSteamAchievements();
    if (ach is null)
        return;

    if (getLocalPlayer().getCoins() >= 500)
        ach.Unlock(Steam::COINS_500);
}

void onAddToInventory(CBlob@ this, CBlob@ blob) {
    CSteamAchievements@ ach = getSteamAchievements();
    CBlob@ localBlob = getLocalPlayerBlob();
    if (ach is null || localBlob is null || this !is localBlob)
        return;

    if (blob.getName() == 'food') {
        int burgerCount = this.getInventory().getCount("food");

        if (burgerCount >= 4)
            ach.Unlock(Steam::CARRY_BURGER_4);
    }
    else if (this.getName() == 'archer') {
        CInventory@ inv = this.getInventory();
        if (inv.getCount("mat_arrows") > 0
            && inv.getCount("mat_firearrows") > 0
            && inv.getCount("mat_waterarrows") > 0
            && inv.getCount("mat_bombarrows") > 0
        )
            ach.Unlock(Steam::CARRY_ARROW_TYPES_4);
    }
}


void onAttach(CBlob@ this, CBlob@ attached, AttachmentPoint@ attachedPoint) {
    CSteamAchievements@ ach = getSteamAchievements();
    CBlob@ localBlob = getLocalPlayerBlob();

    if (localBlob is null || ach is null)
        return;

    string name = attached.getName();
    string apName = attachedPoint.name;

    if (attachedPoint.getBlob() is localBlob) {
        if (name == 'quarters' && apName == 'BED') {
            ach.Unlock(Steam::USE_QUARTERS);
        } else if (name == 'mine' && apName == 'PICKUP' && localBlob.getTeamNum() != attached.getTeamNum()) {
            ach.Unlock(Steam::STEAL_MINE);
        }

        HandleAnimalTypes(ach, localBlob, attached, name, apName);
        HandleVehicleTypes(ach, localBlob, attached, name, apName);
    }

    if (apName == 'ROWER' || apName == 'SAIL') {
        int rowerCount = 0;
        bool myPlayerRowing = false;
        
        const int count = this.getAttachmentPointCount();
		for (int i = 0; i < count; i++) {
			AttachmentPoint @ap = this.getAttachmentPoint(i);
            if (ap.getOccupied() is null)
                continue;

            if (ap.name == 'ROWER' || ap.name == 'SAIL')
                ++rowerCount;
            
            if (ap.getOccupied() is localBlob)
                myPlayerRowing = true;
        }

        if (myPlayerRowing && rowerCount >= 3)
            ach.Unlock(Steam::ROWER);
    }
}


// TODO: Future improvement?
// Keep track of amount of times a ballista has been entered instead of setting to 1
// And just bitwise the results (not touching it as its steam settings)
void HandleVehicleTypes(CSteamAchievements@ ach, CBlob@ localBlob, CBlob@ attached, string name, string apName) {
    bool hasChanged = false;
    if (name == "ballista" && apName == 'DRIVER') {
        hasChanged = true;
        ach.SetStat(Steam::usedBallista, 1);
    } else if (name == "catapult" && apName == 'DRIVER') {
        hasChanged = true;
        ach.SetStat(Steam::usedCatapult, 1);
    } else if (name == "warboat" && apName == 'ROWER') {
        hasChanged = true;
        ach.SetStat(Steam::usedWarboat, 1);
    } else if (name == "longboat" && (apName == 'ROWER' || apName == 'SAIL')) {
        hasChanged = true;
        ach.SetStat(Steam::usedLongboat, 1);
    } else if (name == "dinghy" && apName == 'ROWER') {
        hasChanged = true;
        ach.SetStat(Steam::usedDinghy, 1);
    }

    if (hasChanged) {
        ach.SetStat(Steam::usedVehicleTypes, 
            ach.GetStat(Steam::usedBallista) +
            ach.GetStat(Steam::usedCatapult) +
            ach.GetStat(Steam::usedWarboat) +
            ach.GetStat(Steam::usedLongboat) +
            ach.GetStat(Steam::usedDinghy)
        );
    }
}

void HandleAnimalTypes(CSteamAchievements@ ach, CBlob@ localBlob, CBlob@ attached, string name, string apName) {
    bool hasChanged = false;
    if (name == "bison" && apName == 'DRIVER') {
        ach.SetStat(Steam::usedBison, 1);
        hasChanged = true;

        if (attached.get_u16(friend_property) == localBlob.getNetworkID())
            ach.Unlock(Steam::RIDE_BISON);
    } else if (name == "shark" && apName == 'DRIVER') {
        hasChanged = true;
        ach.SetStat(Steam::usedShark, 1);
    } else if (name == 'chicken' && apName == 'PICKUP') {
        hasChanged = true;
        ach.SetStat(Steam::usedChicken, 1);
    }

    if (hasChanged) {
        ach.SetStat(Steam::usedAnimalTypes, 
            ach.GetStat(Steam::usedChicken) +
            ach.GetStat(Steam::usedBison) +
            ach.GetStat(Steam::usedBison) +
            ach.GetStat(Steam::usedFishy)
        );
    }
}
