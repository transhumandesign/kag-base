#define CLIENT_ONLY

void onCommand(CBlob@ this, u8 cmd, CBitStream @params)
{
	if (cmd == this.getCommandID("shop made item client") && isClient())
	{
        CSteamAchievements@ ach = getSteamAchievements();
        CBlob@ local = getLocalPlayerBlob();

        if (ach is null || local is null)
            return;
        
        u16 this_id, caller_id, item_id;
		string name;

		if (!params.saferead_u16(this_id) || !params.saferead_u16(caller_id) || !params.saferead_u16(item_id) || !params.saferead_string(name))
			return;

		CBlob@ caller = getBlobByNetworkID(caller_id);
        
        if (local !is caller)
            return;
        
        if (this.getTeamNum() != caller.getTeamNum())
            ach.Unlock(Steam::BUY_AT_ENEMY_SHOP);
        
    }    
}