#if defined _casino_included
	#endinput
#endif
#define _casino_included

//============================================================

new static dealerName[][24] = {
    {"Ana_Kajfes"},
    {"Marija_Markovic"},
    {"Isidora_Stankovic"},
    {"Ema_Marinkovic"},
    {"Barbara_Ivanovic"},
    {"Jovana_Zecevic"},
    {"Jelena_Popovic"},
    {"Kristina_Dukic"},
    {"Bobana_Vrbljanac"},
    {"Sara_Vidakovic"},
    {"Aleksandra_Aleksic"},
    {"Ivana_Kostic"},
    {"Iva_Vojvodic"},
    {"Olivera_Pavlovic"},
    {"Silvija_Bogicevic"},
    {"Snezana_Simic"},
    {"Sabina_Savic"},
    {"Neda_Maksic"},
    {"Radojka_Milic"},
	{"Nina_Simic"},
	{"Hana_Topic"},
	{"Jelena_Sajic"},
	{"Lorena_Delic"},
	{"Marijana_Filan"},
	{"Nela_Adams"},
	{"Marija_Vujevic"},
	{"Ana_Pajur"},
	{"Alisa_Juric"},
	{"Ema_Delic"},	
	{"Petra_Simic"},
	{"Sara_Majic"},
	{"Ivona_Majer"},
	{"Ivana_Maglov"},
	{"Ena_Pajo"},
	{"Nora_Cecic"},
	{"Lana_Saiti"},
	{"Maja_Sadak"},
	{"Tamara_Aric"}
};

new randColor[] = {
    0x00FF0055,
	0xFF353555,
	0x0080C055,
	0xFFE6E655,
	0xFF800055,
	0xFFFF8055,
	0xFF994D55,
	0xFFFF0055,
	0xFF808055,
	0xFF000055,
	0xFF00C455,
	0xFFFF8055,
	0xF2F20055,
	0x00FFFF55,
	0xFF000055,
	0xFF008055,
	0x80404055,
	0x00FF0055,
	0x40008055,
	0x5E620455,
	0x47218F55,
	0x15959B55,
	0x80400055,
	0xC1610055,
	0x0B0B6055,
	0x84004255,
	0x80000055
};

new static randomSound[][MAX_SOUNDS_PER_SLOT] = {
    {43652, 43601,  5400, 43604, 19010}, // dolazak na stol
    {43653, 43654,  5453,    -1,    -1}, // odlazak sa stola
	{43602, 43604, 43650,  5400,    -1}, // buyin
	{43607, 43606, 43605,  5823,  5825}, // nedovoljno novaca
	{ 5600,  5464,  5601,  5602,    -1}, // mjesanje djeljenje karata
	{ 5205,  5205,  5205,  5205,  5205} // izvlacenje 1,2,3 i 4 i 5 karte
};

new playerSound[] = {
	21002, // Pritisak na CHECK, FOLD... uspjesan
	21001 // Pritisak na CHECK, FOLD... neuspjesan
};

enum chatinfo
{
	chat0[48],
	chat1[48],
	chat2[48],
	chat3[48],
	chat4[48],
	chat5[48],
	chat6[48],
	chat7[48],
	chat8[48],
};
new chatInfo[MAX_POKER_TABLES][chatinfo];

new deckTextDraw[53][] = {

"LD_CARD:cd1c",   // A Clubs -  0
"LD_CARD:cd2c",   // 2 Clubs -  1
"LD_CARD:cd3c",   // 3 Clubs -  2
"LD_CARD:cd4c",   // 4 Clubs -  3
"LD_CARD:cd5c",   // 5 Clubs -  4
"LD_CARD:cd6c",   // 6 Clubs -  5
"LD_CARD:cd7c",   // 7 Clubs -  6
"LD_CARD:cd8c",   // 8 Clubs -  7
"LD_CARD:cd9c",   // 9 Clubs -  8
"LD_CARD:cd10c",  // 10 Clubs - 9
"LD_CARD:cd11c",  // J Clubs -  10
"LD_CARD:cd12c",  // Q Clubs -  11
"LD_CARD:cd13c",  // K Clubs -  12

"LD_CARD:cd1d",   // A Diamonds -  13
"LD_CARD:cd2d",   // 2 Diamonds -  14
"LD_CARD:cd3d",   // 3 Diamonds -  15
"LD_CARD:cd4d",   // 4 Diamonds -  16
"LD_CARD:cd5d",   // 5 Diamonds -  17
"LD_CARD:cd6d",   // 6 Diamonds -  18
"LD_CARD:cd7d",   // 7 Diamonds -  19
"LD_CARD:cd8d",   // 8 Diamonds -  20
"LD_CARD:cd9d",   // 9 Diamonds -  21
"LD_CARD:cd10d",  // 10 Diamonds - 22
"LD_CARD:cd11d",  // J Diamonds -  23
"LD_CARD:cd12d",  // Q Diamonds -  24
"LD_CARD:cd13d",  // K Diamonds -  25

"LD_CARD:cd1h",   // A Heats -  26
"LD_CARD:cd2h",   // 2 Heats -  27
"LD_CARD:cd3h",   // 3 Heats -  28
"LD_CARD:cd4h",   // 4 Heats -  29
"LD_CARD:cd5h",   // 5 Heats -  30
"LD_CARD:cd6h",   // 6 Heats -  31
"LD_CARD:cd7h",   // 7 Heats -  32
"LD_CARD:cd8h",   // 8 Heats -  33
"LD_CARD:cd9h",   // 9 Heats -  34
"LD_CARD:cd10h",  // 10 Heats - 35
"LD_CARD:cd11h",  // J Heats -  36
"LD_CARD:cd12h",  // Q Heats -  37
"LD_CARD:cd13h",  // K Heats -  38

"LD_CARD:cd1s",   // A Spades -  39
"LD_CARD:cd2s",   // 2 Spades -  40
"LD_CARD:cd3s",   // 3 Spades -  41
"LD_CARD:cd4s",   // 4 Spades -  42
"LD_CARD:cd5s",   // 5 Spades -  43
"LD_CARD:cd6s",   // 6 Spades -  44
"LD_CARD:cd7s",   // 7 Spades -  45
"LD_CARD:cd8s",   // 8 Spades -  46
"LD_CARD:cd9s",   // 9 Spades -  47
"LD_CARD:cd10s",  // 10 Spades - 48
"LD_CARD:cd11s",  // J Spades -  49
"LD_CARD:cd12s",  // Q Spades -  50
"LD_CARD:cd13s",  // K Spades -  51

"LD_CARD:cdback"  // CARD BACK
};

//============================================================


stock GetRandomDealerName()
{
    new rand = random(sizeof(dealerName));
    return dealerName[rand];
}


//============================================================

stock GetRandomColor()
{
    new randcolor = random(sizeof(randColor));
    return randColor[randcolor];
}

//============================================================

ShowDialog(playerid, dID, dStyle, dHead[], dText[], dConfirm[], dNotConfirm[])
{
	if(GetPVarInt(playerid, "dialog") == 1) return 1;
	
	PlayerPlaySound(playerid, 5201, 0, 0, 0);
	ShowPlayerDialog(playerid, dID, dStyle, dHead, dText, dConfirm, dNotConfirm);
	SetPVarInt(playerid, "dialog", 1);

	return 1;
}

//============================================================

stock RandomSound(slotid)
{
	new soundid = random(MAX_SOUNDS_PER_SLOT);
	
	while(randomSound[slotid][soundid] == -1) soundid = random(MAX_SOUNDS_PER_SLOT);
	
	return randomSound[slotid][soundid];
}


//============================================================

PlaySound(playerid, slotid)
{	
	PlayerPlaySound(playerid, playerSound[slotid], 0, 0, 0);
}

//============================================================

strtok(const string[], &index)
{
	new length = strlen(string);
	
	while ((index < length) && (string[index] <= ' '))
	{
		index++;
	}
	new offset = index;
	new result[20];
	
	while ((index < length) && (string[index] > ' ') && ((index - offset) < (sizeof(result) - 1)))
	{
		result[index - offset] = string[index];
		index++;
	}
	result[index - offset] = EOS;
	return result;
}
//============================================================

GlobalPlaySound(soundid, tableid)
{
	new Float:x = tableInfo[tableid][posX];
	new Float:y = tableInfo[tableid][posY];
	new Float:z = tableInfo[tableid][posZ];

	for(new i=0;i<MAX_PLAYERS;i++)
	{
		if(IsPlayerInRangeOfPoint(i, 15.0, x, y, z) || playerInfo[i][pokerTable] == tableid)
		{
			PlayerPlaySound(i, soundid, x, y, z);
		}
	}
}
//============================================================

stock pName(playerid)
{
	new name[MAX_PLAYER_NAME];
	GetPlayerName(playerid,name,sizeof(name));
	return name;
}

//============================================================

stock FormatPokerName(playerid)
{
	new pname[MAX_PLAYER_NAME];
	GetPlayerName(playerid,pname,sizeof(pname));
	new del = strfind(pname, "_", true);
	if(del != -1) strdel(pname, del, 24);
	return pname;
}

//============================================================

stock FormatChips(amount) {

	new str[32];

	if(amount == 0)
	{
	    format(str, sizeof(str), "~w~ 0$");
	    return str;
	}
	else if(amount < 1000)
	{
		format(str, sizeof(str), "~w~ %d$", amount);
		return str;
	}
	else if(amount < 1000000)
	{
	    format(str, sizeof(str), "~w~ %d,%03d$", amount/1000, amount%1000);
	    return str;
	}
	else if(amount < 1000000000)
	{
	    format(str, sizeof(str), "~w~ %d,%03d,%03d$", amount/1000000, amount%1000000/1000, amount%1000000%1000);
	    return str;
	}
    else
	{
	    format(str, sizeof(str), "~w~ %d$", amount);
	    return str;
	}
}

//============================================================

PreloadAnimLibs(playerid)
{
    ApplyAnimation(playerid,"CASINO","null",0.0,0,0,0,0,0);
}

//============================================================

stock GetPokerTable(playerid)
{
	for(new i=0;i<MAX_POKER_TABLES;i++)
	{
	    if(IsPlayerInRangeOfPoint(playerid, 5.0, tableInfo[i][posX], tableInfo[i][posY], tableInfo[i][posZ]))
	    {
			return i;
		}
	}
	return INVALID_POKER_ID;
}

//============================================================

stock GetFreePokerSeat(pokerID)
{
	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		if(tableInfo[pokerID][playerID][i] == INVALID_PLAYER_ID)
		{
		    return i;
		}
	}
	return INVALID_POKER_ID;
}

//============================================================

stock GetTableRandomSlot(tableid)
{
	// Dobivamo broj praznih slotova
	new slots = 0;
	
	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
	    if(tableInfo[tableid][playerID][i] == INVALID_PLAYER_ID)
	    {
	        slots++;
		}
	}
	
	// Ako je broj manji od 3 slazemo ga na prvo slobodno mjesto
	if(slots < 3)
	{
		for(new i=0;i<MAX_POKER_PLAYERS;i++)
		{
		    if(tableInfo[tableid][playerID][i] == INVALID_PLAYER_ID) return i;
		}
	}
	
	// Ako ima 3 ili vise slobodnih mjesta smjestamo ga random
	else
	{
		new slot = random(MAX_POKER_PLAYERS);
		
		while(tableInfo[tableid][playerID][slot] != INVALID_PLAYER_ID) slot = random(MAX_POKER_PLAYERS);

		return slot;
	}

	return INVALID_PLAYER_ID;
}

//============================================================

CreatePlayerAnimator(playerid)
{
	new str[24];

	new skin = GetPlayerSkin(playerid);
	new slot = playerInfo[playerid][pokerSlot];
	new table = playerInfo[playerid][pokerTable];

    playerInfo[playerid][actorID] = CreateActor(skin, tableInfo[table][posX]-pokerOffset[slot][0], tableInfo[table][posY]-pokerOffset[slot][1], tableInfo[table][posZ]+0.1, pokerOffset[slot][2]);

	format(str, sizeof(str), ""WHITE"%s", pName(playerid));
	playerInfo[playerid][poker3D] = CreateDynamic3DTextLabel(str, -1, tableInfo[table][posX]-pokerOffset[slot][0], tableInfo[table][posY]-pokerOffset[slot][1], tableInfo[table][posZ]+1.5, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, tableInfo[table][vw], tableInfo[table][interior]);

}

//============================================================

DestroyPokerTD(playerid)
{
	for(new i=0;i<POKER_TEXTDRAWS;i++)
	{
		PlayerTextDrawHide(playerid, PlayerPokerTD[playerid][i]);
		PlayerTextDrawDestroy(playerid, PlayerPokerTD[playerid][i]);
	}
	for(new i=0;i<CARDS_TEXTDRAWS;i++)
	{
		PlayerTextDrawHide(playerid, CardsPokerTD[playerid][i]);
		PlayerTextDrawDestroy(playerid, CardsPokerTD[playerid][i]);
	}
	for(new i=0;i<BUTTON_TEXTDRAWS;i++)
	{
		PlayerTextDrawHide(playerid, ButtonPokerTD[playerid][i]);
		PlayerTextDrawDestroy(playerid, ButtonPokerTD[playerid][i]);
	}
}

//============================================================

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
    // Ako klikne na esc a igra poker
	if(playerInfo[playerid][pokerState] != POKER_STATE_INVALID)
	{
	    if(clickedid == Text:INVALID_TEXT_DRAW)
		{
	        SelectTextDraw(playerid, 0xFFFFFFFF);
	        return 1;
		}
	}
	//--------------------------------------------------------------------------

    return 0; }

//============================================================

stock GetTablePlayers(tableid, stateid)
{
	new players = 0;
			
	if(stateid == POKER_STATE_INVALID)
	{
		for(new i=0;i<MAX_POKER_PLAYERS;i++)
		{
		    new playerid = tableInfo[tableid][playerID][i];
		    if(playerid != INVALID_PLAYER_ID) players++;
		}
		return players;
	}


	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
	    new playerid = tableInfo[tableid][playerID][i];
	    if(playerid != INVALID_PLAYER_ID && playerInfo[playerid][pokerState] == stateid) players++;
	}
	return players;
}

//============================================================

LoadDefaultUserData(playerid)
{
	playerInfo[playerid][actorID] = INVALID_ACTOR_ID;
	playerInfo[playerid][pokerState] = POKER_STATE_INVALID;
	playerInfo[playerid][pokerTable] = INVALID_POKER_ID;
	playerInfo[playerid][pokerSlot] = INVALID_POKER_ID;
	playerInfo[playerid][poker3D] = Text3D:INVALID_3DTEXT_ID;
 	playerInfo[playerid][pokerColor] = INVALID_POKER_ID;
 	playerInfo[playerid][pokerCards][0] = INVALID_POKER_ID;
 	playerInfo[playerid][pokerCards][1] = INVALID_POKER_ID;
	playerInfo[playerid][pokerPoints] = INVALID_POKER_ID;

	strmid(playerInfo[playerid][pokerString], "_", 0, strlen("_"), 255);
	
	SetPVarInt(playerid, "chips", 0);
	
}

//============================================================

ResetPokerStatistic(tableid)
{
	tableInfo[tableid][timer] = INVALID_POKER_ID;

    tableInfo[tableid][pot] = 0;
   	tableInfo[tableid][gameState] = POKER_GAME_WAITING;
	tableInfo[tableid][timeout] = POKER_MAX_TIME;

	tableInfo[tableid][startSlot]++;
	if(tableInfo[tableid][startSlot] >= MAX_POKER_PLAYERS) tableInfo[tableid][startSlot] = 0;
		
   	for(new i2=0;i2<MAX_POKER_PLAYERS;i2++)
	{
		tableInfo[tableid][playerID][i2] = INVALID_PLAYER_ID;
		tableInfo[tableid][called][i2] = 0;
		tableInfo[tableid][checked][i2] = false;
   	}
   	
}

//============================================================

LoadPoker()
{
	// Loadamo defaultnu statistiku
    for(new i=0;i<MAX_POKER_TABLES;i++)
	{

	    tableInfo[i][active] = false;
		tableInfo[i][posX] = 0.0;
		tableInfo[i][posY] = 0.0;
		tableInfo[i][posZ] = 0.0;
		tableInfo[i][interior] = 0;
		tableInfo[i][vw] = 0;
		tableInfo[i][startBet] = 0;
		tableInfo[i][minChip] = 0;
		tableInfo[i][maxChip] = 0;
		tableInfo[i][timer] = INVALID_POKER_ID;

		tableInfo[i][tableObject] = INVALID_OBJECT_ID;
	   	tableInfo[i][tableText] = Text3D:INVALID_3DTEXT_ID;
	   	tableInfo[i][actorDealer] = INVALID_ACTOR_ID;
	   	tableInfo[i][dealerText] = Text3D:INVALID_3DTEXT_ID;

	   	tableInfo[i][pot] = 0;
	   	tableInfo[i][gameState] = POKER_GAME_WAITING;
	   	tableInfo[i][startSlot] = random(MAX_POKER_PLAYERS);
     	tableInfo[i][activeSlot] = INVALID_POKER_ID;
     	tableInfo[i][timeout] = POKER_MAX_TIME;

	   	for(new i2=0;i2<MAX_POKER_PLAYERS;i2++)
		{
			tableInfo[i][playerID][i2] = INVALID_PLAYER_ID;
			tableInfo[i][called][i2] = 0;
			tableInfo[i][checked][i2] = false;
	   	}
	   	
		format(chatInfo[i][chat0], 48, "_");
		format(chatInfo[i][chat1], 48, "_");
		format(chatInfo[i][chat2], 48, "_");
		format(chatInfo[i][chat3], 48, "_");
		format(chatInfo[i][chat4], 48, "_");
	   	
   		PreloadAnimLibs(i);
	}
   	//--------------------------------------------------------------------------

	// Ucitavamo stolove
	for(new i=0;i<sizeof(tableSet);i++)
	{
		tableInfo[i][active] = true;
		tableInfo[i][posX] = tableSet[i][posX];
		tableInfo[i][posY] = tableSet[i][posY];
		tableInfo[i][posZ] = tableSet[i][posZ];
		tableInfo[i][interior] = tableSet[i][interior];
		tableInfo[i][vw] = tableSet[i][vw];
		tableInfo[i][startBet] = tableSet[i][startBet];
		tableInfo[i][minChip] = tableSet[i][minChip];
		tableInfo[i][maxChip] = tableSet[i][maxChip];
		
		tableInfo[i][tableObject] = CreateDynamicObject(OBJECT_POKER_TABLE, tableInfo[i][posX], tableInfo[i][posY], tableInfo[i][posZ], 0.0, 0.0, 0.0, tableInfo[i][vw], tableInfo[i][interior]);
 		tableInfo[i][actorDealer] = CreateActor(POKER_DEALER_SKIN, tableInfo[i][posX]-1, tableInfo[i][posY], tableInfo[i][posZ]+0.1, 270.0);

		new str[128];
		format(str, sizeof(str), ""CASINO"Poker stol\n~ %d ~\n\n"WHITE"\"/joinpoker\"\n\nMIN BET: %d\nMIN BUYIN: %d\nMAX BUYIN: %d", i+1, tableSet[i][startBet], tableInfo[i][minChip], tableInfo[i][maxChip]);
		tableInfo[i][tableText] = CreateDynamic3DTextLabel(str, -1, tableInfo[i][posX], tableInfo[i][posY], tableInfo[i][posZ]+1, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, tableInfo[i][vw], tableInfo[i][interior]);

		format(str, sizeof(str), ""CASINO"POKER DEALER\n\n"WHITE"%s", GetRandomDealerName());
		tableInfo[i][dealerText] = CreateDynamic3DTextLabel(str, -1, tableInfo[i][posX]-1, tableInfo[i][posY], tableInfo[i][posZ]+1.5, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, tableInfo[i][vw], tableInfo[i][interior]);

		SendPokerChat(i, "GAME", "Ceka se jos igraca...", "_");
   	}
   	//--------------------------------------------------------------------------
   	
}

//============================================================

UnloadPoker()
{
	for(new i=0;i<MAX_POKER_TABLES;i++)
	{
	    if(tableInfo[i][tableObject] != INVALID_STREAMER_ID) DestroyDynamicObject(tableInfo[i][tableObject]);
		if(tableInfo[i][tableText] != Text3D:INVALID_3DTEXT_ID) DestroyDynamic3DTextLabel(tableInfo[i][tableText]);
        if(tableInfo[i][actorDealer] != INVALID_ACTOR_ID) DestroyActor(tableInfo[i][actorDealer]);
        if(tableInfo[i][dealerText] != Text3D:INVALID_3DTEXT_ID) DestroyDynamic3DTextLabel(tableInfo[i][dealerText]);
	}
   	
   	for(new i=0;i<MAX_PLAYERS;i++)
   	{
   	    if(playerInfo[i][pokerState] != POKER_STATE_INVALID)
   	    {
   	        OnPlayerLeavePokerTable(i);
		}
	}
}

//============================================================

ShuffleCards(tableid)
{
	GlobalPlaySound(RandomSound(4), tableid);

	// poredamo karte
	for(new i=0;i<52;i++) tableInfo[tableid][pokerDeck][i] = i;

	// shuffle algoritam
	new rand, tmp, i;
	
	for(i=52;i>1;i--)
	{
		rand = random(52) % i;
		tmp = tableInfo[tableid][pokerDeck][rand];
		tableInfo[tableid][pokerDeck][rand] = tableInfo[tableid][pokerDeck][i-1];
		tableInfo[tableid][pokerDeck][i-1] = tmp;
	}
	//--------------------------------------------------------------------------

}

//============================================================

DealCards(tableid)
{
	new tmp = 5;
	GlobalPlaySound(RandomSound(4), tableid);

	for(new i=0;i<6;i++)
	{
		new playerid = tableInfo[tableid][playerID][i];

		if(playerid != INVALID_PLAYER_ID && playerInfo[playerid][pokerState] == POKER_STATE_INGAME)
		{
			playerInfo[playerid][pokerCards][0] = tableInfo[tableid][pokerDeck][tmp];
			playerInfo[playerid][pokerCards][1] = tableInfo[tableid][pokerDeck][tmp+1];
			tmp += 2;
		}
	}
}

//============================================================

UpdateTableSlotForAll(tableid, slotid)
{
	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		if(tableInfo[tableid][playerID][i] != INVALID_PLAYER_ID)
		{
		    UpdatePlayerTableSlotTD(tableInfo[tableid][playerID][i], tableid, slotid);
		}
	}
}

//============================================================

SendPokerChat(tableid, actiontext[], text[], extra[])
{
	format(chatInfo[tableid][chat8], 48, "%s", chatInfo[tableid][chat7]);
	format(chatInfo[tableid][chat7], 48, "%s", chatInfo[tableid][chat6]);
	format(chatInfo[tableid][chat6], 48, "%s", chatInfo[tableid][chat5]);
	format(chatInfo[tableid][chat5], 48, "%s", chatInfo[tableid][chat4]);
	format(chatInfo[tableid][chat4], 48, "%s", chatInfo[tableid][chat3]);
	format(chatInfo[tableid][chat3], 48, "%s", chatInfo[tableid][chat2]);
	format(chatInfo[tableid][chat2], 48, "%s", chatInfo[tableid][chat1]);
	format(chatInfo[tableid][chat1], 48, "%s", chatInfo[tableid][chat0]);
	format(chatInfo[tableid][chat0], 48, "~w~%s  ~w~%s ~w~%s", actiontext, text, extra);

	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
	    new playerid = tableInfo[tableid][playerID][i];
	    if(playerid != INVALID_PLAYER_ID)
		{
		    new str[48*8+12];
		    format(str, sizeof(str), "%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s~n~%s",
		    chatInfo[tableid][chat8],chatInfo[tableid][chat7],chatInfo[tableid][chat6],chatInfo[tableid][chat5],chatInfo[tableid][chat4], chatInfo[tableid][chat3], chatInfo[tableid][chat2], chatInfo[tableid][chat1], chatInfo[tableid][chat0]);
		    PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][8], str);
	    }
	}
	
}

//============================================================

stock FindNextPokerPlayer(tableid, slotid)
{
    new checkslot = slotid;
    new igrac = INVALID_PLAYER_ID;
    
	while(igrac == INVALID_PLAYER_ID)
	{
	    checkslot++;
	    if(checkslot >= 6) checkslot = 0;
	    
	    new playerid = tableInfo[tableid][playerID][checkslot];
	    
	    if(playerid != INVALID_PLAYER_ID && playerInfo[playerid][pokerState] == POKER_STATE_INGAME)
	    {
	        igrac = playerid;
	        printf("nextigrac = %d", igrac);
			return checkslot;
		}
	}
	return 1;
}

//============================================================

AntiDeAMX()
{
    new a[][] =
    {
        "Unarmed (Fist)",
        "Brass K"
    };
    #pragma unused a
}

//==============================================================================

AntiDeAMX2()
{
	new a[][15] = { "?","?" };
	#pragma unused a
	return 1;
}

//==============================================================================

AntiDeAMX3()
{
    new xyz[][] = { "Muha", "lol xD" };
    #pragma unused xyz
	return 1;
}

//==============================================================================

AntiDeAMX4()
{
    new b;
    #emit load.pri b
    #emit stor.pri b
}

//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================
//============================================================


CreatePokerTDS(playerid)
{
	PlayerPokerTD[playerid][0] = CreatePlayerTextDraw(playerid,289,323,"~w~BalkanNation");
	PlayerTextDrawLetterSize(playerid,PlayerPokerTD[playerid][0],0.399999,0.799999);
	PlayerTextDrawAlignment(playerid,PlayerPokerTD[playerid][0],0);
	PlayerTextDrawBackgroundColor(playerid,PlayerPokerTD[playerid][0],0xFF008000);
	PlayerTextDrawFont(playerid,PlayerPokerTD[playerid][0],0);
	PlayerTextDrawUseBox(playerid,PlayerPokerTD[playerid][0],0);
	PlayerTextDrawSetOutline(playerid,PlayerPokerTD[playerid][0],0);
	PlayerTextDrawSetProportional(playerid,PlayerPokerTD[playerid][0],1);
	PlayerTextDrawSetShadow(playerid,PlayerPokerTD[playerid][0],0);

	PlayerPokerTD[playerid][1] = CreatePlayerTextDraw(playerid,351,154,"_");

	PlayerPokerTD[playerid][2] = CreatePlayerTextDraw(playerid,320,239," ");
	PlayerTextDrawLetterSize(playerid,PlayerPokerTD[playerid][2],0.249999,0.699999);
	PlayerTextDrawAlignment(playerid,PlayerPokerTD[playerid][2],2);
	PlayerTextDrawBackgroundColor(playerid,PlayerPokerTD[playerid][2],0x000000FF);
	PlayerTextDrawFont(playerid,PlayerPokerTD[playerid][2],1);
	PlayerTextDrawUseBox(playerid,PlayerPokerTD[playerid][2],1);
	PlayerTextDrawBoxColor(playerid,PlayerPokerTD[playerid][2],0x00000066);
	PlayerTextDrawTextSize(playerid,PlayerPokerTD[playerid][2],410.000000,104.000000);
	PlayerTextDrawSetOutline(playerid,PlayerPokerTD[playerid][2],0);
	PlayerTextDrawSetProportional(playerid,PlayerPokerTD[playerid][2],1);
	PlayerTextDrawSetShadow(playerid,PlayerPokerTD[playerid][2],0);

    // 5 KARATA NA SREDINI
	PlayerPokerTD[playerid][3] = CreatePlayerTextDraw(playerid, 266.000000, 200.000000, " ");
	PlayerTextDrawAlignment(playerid, PlayerPokerTD[playerid][3], 2);
	PlayerTextDrawBackgroundColor(playerid, PlayerPokerTD[playerid][3], 255);
	PlayerTextDrawFont(playerid, PlayerPokerTD[playerid][3], 4);
	PlayerTextDrawLetterSize(playerid, PlayerPokerTD[playerid][3], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid, PlayerPokerTD[playerid][3], -1);
	PlayerTextDrawSetOutline(playerid, PlayerPokerTD[playerid][3], 0);
	PlayerTextDrawSetProportional(playerid, PlayerPokerTD[playerid][3], 1);
	PlayerTextDrawSetShadow(playerid, PlayerPokerTD[playerid][3], 1);
	PlayerTextDrawUseBox(playerid, PlayerPokerTD[playerid][3], 1);
	PlayerTextDrawBoxColor(playerid, PlayerPokerTD[playerid][3], 255);
	PlayerTextDrawTextSize(playerid, PlayerPokerTD[playerid][3], 20.000000, 33.000000);

	PlayerPokerTD[playerid][4] = CreatePlayerTextDraw(playerid, 288.000000, 200.000000, " ");
	PlayerTextDrawAlignment(playerid, PlayerPokerTD[playerid][4], 2);
	PlayerTextDrawBackgroundColor(playerid, PlayerPokerTD[playerid][4], 255);
	PlayerTextDrawFont(playerid, PlayerPokerTD[playerid][4], 4);
	PlayerTextDrawLetterSize(playerid, PlayerPokerTD[playerid][4], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid, PlayerPokerTD[playerid][4], -1);
	PlayerTextDrawSetOutline(playerid, PlayerPokerTD[playerid][4], 0);
	PlayerTextDrawSetProportional(playerid, PlayerPokerTD[playerid][4], 1);
	PlayerTextDrawSetShadow(playerid, PlayerPokerTD[playerid][4], 1);
	PlayerTextDrawUseBox(playerid, PlayerPokerTD[playerid][4], 1);
	PlayerTextDrawBoxColor(playerid, PlayerPokerTD[playerid][4], 255);
	PlayerTextDrawTextSize(playerid, PlayerPokerTD[playerid][4], 20.000000, 33.000000);

	PlayerPokerTD[playerid][5] = CreatePlayerTextDraw(playerid, 310.000000, 200.000000, " ");
	PlayerTextDrawAlignment(playerid, PlayerPokerTD[playerid][5], 2);
	PlayerTextDrawBackgroundColor(playerid, PlayerPokerTD[playerid][5], 255);
	PlayerTextDrawFont(playerid, PlayerPokerTD[playerid][5], 4);
	PlayerTextDrawLetterSize(playerid, PlayerPokerTD[playerid][5], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid, PlayerPokerTD[playerid][5], -1);
	PlayerTextDrawSetOutline(playerid, PlayerPokerTD[playerid][5], 0);
	PlayerTextDrawSetProportional(playerid, PlayerPokerTD[playerid][5], 1);
	PlayerTextDrawSetShadow(playerid, PlayerPokerTD[playerid][5], 1);
	PlayerTextDrawUseBox(playerid, PlayerPokerTD[playerid][5], 1);
	PlayerTextDrawBoxColor(playerid, PlayerPokerTD[playerid][5], 255);
	PlayerTextDrawTextSize(playerid, PlayerPokerTD[playerid][5], 20.000000, 33.000000);

	PlayerPokerTD[playerid][6] = CreatePlayerTextDraw(playerid, 332.000000, 200.000000, " ");
	PlayerTextDrawAlignment(playerid, PlayerPokerTD[playerid][6], 2);
	PlayerTextDrawBackgroundColor(playerid, PlayerPokerTD[playerid][6], 255);
	PlayerTextDrawFont(playerid, PlayerPokerTD[playerid][6], 4);
	PlayerTextDrawLetterSize(playerid, PlayerPokerTD[playerid][6], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid, PlayerPokerTD[playerid][6], -1);
	PlayerTextDrawSetOutline(playerid, PlayerPokerTD[playerid][6], 0);
	PlayerTextDrawSetProportional(playerid, PlayerPokerTD[playerid][6], 1);
	PlayerTextDrawSetShadow(playerid, PlayerPokerTD[playerid][6], 1);
	PlayerTextDrawUseBox(playerid, PlayerPokerTD[playerid][6], 1);
	PlayerTextDrawBoxColor(playerid, PlayerPokerTD[playerid][6], 255);
	PlayerTextDrawTextSize(playerid, PlayerPokerTD[playerid][6], 20.000000, 33.000000);

	PlayerPokerTD[playerid][7] = CreatePlayerTextDraw(playerid, 354.000000, 200.000000, " ");
	PlayerTextDrawAlignment(playerid, PlayerPokerTD[playerid][7], 2);
	PlayerTextDrawBackgroundColor(playerid, PlayerPokerTD[playerid][7], 255);
	PlayerTextDrawFont(playerid, PlayerPokerTD[playerid][7], 4);
	PlayerTextDrawLetterSize(playerid, PlayerPokerTD[playerid][7], 0.500000, 1.000000);
	PlayerTextDrawColor(playerid, PlayerPokerTD[playerid][7], -1);
	PlayerTextDrawSetOutline(playerid, PlayerPokerTD[playerid][7], 0);
	PlayerTextDrawSetProportional(playerid, PlayerPokerTD[playerid][7], 1);
	PlayerTextDrawSetShadow(playerid, PlayerPokerTD[playerid][7], 1);
	PlayerTextDrawUseBox(playerid, PlayerPokerTD[playerid][7], 1);
	PlayerTextDrawBoxColor(playerid, PlayerPokerTD[playerid][7], 255);
	PlayerTextDrawTextSize(playerid, PlayerPokerTD[playerid][7], 20.000000, 33.000000);

	PlayerPokerTD[playerid][8] = CreatePlayerTextDraw(playerid,268,147," ");
	PlayerTextDrawLetterSize(playerid,PlayerPokerTD[playerid][8],0.199999,0.599999);
	PlayerTextDrawAlignment(playerid,PlayerPokerTD[playerid][8],0);
	PlayerTextDrawBackgroundColor(playerid,PlayerPokerTD[playerid][8],0x000000FF);
	PlayerTextDrawFont(playerid,PlayerPokerTD[playerid][8],1);
	PlayerTextDrawUseBox(playerid,PlayerPokerTD[playerid][8],1);
	PlayerTextDrawBoxColor(playerid,PlayerPokerTD[playerid][8],0x00000066);
	PlayerTextDrawTextSize(playerid,PlayerPokerTD[playerid][8],372.000000,168.000000);
	PlayerTextDrawSetOutline(playerid,PlayerPokerTD[playerid][8],0);
	PlayerTextDrawSetProportional(playerid,PlayerPokerTD[playerid][8],1);
	PlayerTextDrawSetShadow(playerid,PlayerPokerTD[playerid][8],1);

	// Slotovi
	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
	    //*slika skina
	    new id = i*7;
        CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0], textdrawPos[i][1], "");
		PlayerTextDrawLetterSize(playerid,CardsPokerTD[playerid][id], 0.000000, 0.000000);
		PlayerTextDrawTextSize(playerid,CardsPokerTD[playerid][id], 50.000000, 50.000000);
		PlayerTextDrawAlignment(playerid,CardsPokerTD[playerid][id], 1);
		PlayerTextDrawColor(playerid,CardsPokerTD[playerid][id], -1);
		PlayerTextDrawSetShadow(playerid,CardsPokerTD[playerid][id], 0);
		PlayerTextDrawSetOutline(playerid,CardsPokerTD[playerid][id], 0);
		PlayerTextDrawBackgroundColor(playerid,CardsPokerTD[playerid][id], GetRandomColor());
		PlayerTextDrawFont(playerid,CardsPokerTD[playerid][id], 5);
		PlayerTextDrawSetProportional(playerid,CardsPokerTD[playerid][id], 0);
		PlayerTextDrawSetShadow(playerid,CardsPokerTD[playerid][id], 0);
		PlayerTextDrawSetPreviewModel(playerid,CardsPokerTD[playerid][id], 0);
		PlayerTextDrawSetPreviewRot(playerid,CardsPokerTD[playerid][id], 300.000000, 20.000000, 45.000000, 0.700000);
		PlayerTextDrawSetPreviewVehCol(playerid,CardsPokerTD[playerid][id], 1, 1);

		if(i < 3)
		{
			//*1. karta u ruci
			id++;
	        CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid, textdrawPos[i][0]+40, textdrawPos[i][1]+10, " ");
			PlayerTextDrawAlignment(playerid, CardsPokerTD[playerid][id], 2);
			PlayerTextDrawBackgroundColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawFont(playerid, CardsPokerTD[playerid][id], 4);
			PlayerTextDrawLetterSize(playerid, CardsPokerTD[playerid][id], 0.500000, 1.000000);
			PlayerTextDrawColor(playerid, CardsPokerTD[playerid][id], -1);
			PlayerTextDrawSetOutline(playerid, CardsPokerTD[playerid][id], 0);
			PlayerTextDrawSetProportional(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawSetShadow(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawUseBox(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawBoxColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawTextSize(playerid, CardsPokerTD[playerid][id], 20.000000, 33.000000);

			//*2. karta u ruci
			id++;
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid, textdrawPos[i][0]+50, textdrawPos[i][1]+12, " ");
			PlayerTextDrawBackgroundColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawFont(playerid, CardsPokerTD[playerid][id], 4);
			PlayerTextDrawLetterSize(playerid, CardsPokerTD[playerid][id], 0.500000, 1.000000);
			PlayerTextDrawColor(playerid, CardsPokerTD[playerid][id], -1);
			PlayerTextDrawSetOutline(playerid, CardsPokerTD[playerid][id], 0);
			PlayerTextDrawSetProportional(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawSetShadow(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawUseBox(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawBoxColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawTextSize(playerid, CardsPokerTD[playerid][id], 20.000000, 33.000000);
		}
		else
		{
		    //*2. karta u ruci
			id+=2;
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid, textdrawPos[i][0]-22, textdrawPos[i][1]+12, " ");
			PlayerTextDrawBackgroundColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawFont(playerid, CardsPokerTD[playerid][id], 4);
			PlayerTextDrawLetterSize(playerid, CardsPokerTD[playerid][id], 0.500000, 1.000000);
			PlayerTextDrawColor(playerid, CardsPokerTD[playerid][id], -1);
			PlayerTextDrawSetOutline(playerid, CardsPokerTD[playerid][id], 0);
			PlayerTextDrawSetProportional(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawSetShadow(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawUseBox(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawBoxColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawTextSize(playerid, CardsPokerTD[playerid][id], 20.000000, 33.000000);

			//*1. karta u ruci
			id--;
	        CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid, textdrawPos[i][0]-12, textdrawPos[i][1]+10, " ");
			PlayerTextDrawAlignment(playerid, CardsPokerTD[playerid][id], 2);
			PlayerTextDrawBackgroundColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawFont(playerid, CardsPokerTD[playerid][id], 4);
			PlayerTextDrawLetterSize(playerid, CardsPokerTD[playerid][id], 0.500000, 1.000000);
			PlayerTextDrawColor(playerid, CardsPokerTD[playerid][id], -1);
			PlayerTextDrawSetOutline(playerid, CardsPokerTD[playerid][id], 0);
			PlayerTextDrawSetProportional(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawSetShadow(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawUseBox(playerid, CardsPokerTD[playerid][id], 1);
			PlayerTextDrawBoxColor(playerid, CardsPokerTD[playerid][id], 255);
			PlayerTextDrawTextSize(playerid, CardsPokerTD[playerid][id], 20.000000, 33.000000);

			id++;
		}
		
		//*nick
		id++;
		CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+25,textdrawPos[i][1]-9,"Nick");
		PlayerTextDrawLetterSize(playerid,CardsPokerTD[playerid][id],0.249999,0.799999);
		PlayerTextDrawAlignment(playerid,CardsPokerTD[playerid][id],2);
		PlayerTextDrawBackgroundColor(playerid,CardsPokerTD[playerid][id],0x000000aa);
		PlayerTextDrawFont(playerid,CardsPokerTD[playerid][id],3);
		PlayerTextDrawUseBox(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawBoxColor(playerid,CardsPokerTD[playerid][id],0x000000FF);
		PlayerTextDrawTextSize(playerid,CardsPokerTD[playerid][id],249.000000,46.000000);
		PlayerTextDrawSetOutline(playerid,CardsPokerTD[playerid][id],0);
		PlayerTextDrawSetProportional(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawSetShadow(playerid,CardsPokerTD[playerid][id],1);

		//*novac
        id++;
		CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+25,textdrawPos[i][1]+41,"~g~1,293,321");
		PlayerTextDrawLetterSize(playerid,CardsPokerTD[playerid][id],0.249999,0.799999);
		PlayerTextDrawAlignment(playerid,CardsPokerTD[playerid][id],2);
		PlayerTextDrawBackgroundColor(playerid,CardsPokerTD[playerid][id],0x000000aa);
		PlayerTextDrawFont(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawColor(playerid,CardsPokerTD[playerid][id], 0xFF00FFFF);
		PlayerTextDrawUseBox(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawBoxColor(playerid,CardsPokerTD[playerid][id],0x000000FF);
		PlayerTextDrawTextSize(playerid,CardsPokerTD[playerid][id],249.000000,46.000000);
		PlayerTextDrawSetOutline(playerid,CardsPokerTD[playerid][id],0);
		PlayerTextDrawSetProportional(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawSetShadow(playerid,CardsPokerTD[playerid][id],1);

		//*timeout
        id++;
		if(i == 0 || i == 1 || i == 2)
		{
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-14,textdrawPos[i][1]-13,"-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~");
		}
		else
		{
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+52,textdrawPos[i][1]-13,"-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~-~n~");
		}
		PlayerTextDrawLetterSize(playerid, CardsPokerTD[playerid][id],0.900000,0.499999);
		PlayerTextDrawAlignment(playerid, CardsPokerTD[playerid][id],0);
		PlayerTextDrawBackgroundColor(playerid, CardsPokerTD[playerid][id],0x000000FF);
		PlayerTextDrawFont(playerid, CardsPokerTD[playerid][id],3);
		PlayerTextDrawUseBox(playerid, CardsPokerTD[playerid][id],0);
		PlayerTextDrawSetOutline(playerid, CardsPokerTD[playerid][id],0);
		PlayerTextDrawSetProportional(playerid, CardsPokerTD[playerid][id],1);
		PlayerTextDrawSetShadow(playerid, CardsPokerTD[playerid][id],1);

        //*called
		id++;
		if(i == 0 || i == 5)
		{
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+20,textdrawPos[i][1]+60," ");
		}
		else if(i == 1)
		{
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+60,textdrawPos[i][1]-20," ");
		}
		else if(i == 2 || i == 3)
		{
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+15,textdrawPos[i][1]-30," ");
		}
		else if(i == 4)
		{
			CardsPokerTD[playerid][id] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-30,textdrawPos[i][1]+20," ");
        }
		PlayerTextDrawLetterSize(playerid,CardsPokerTD[playerid][id],0.249999,0.899999);
		PlayerTextDrawAlignment(playerid,CardsPokerTD[playerid][id],0);
		PlayerTextDrawBackgroundColor(playerid,CardsPokerTD[playerid][id],0x000000FF);
		PlayerTextDrawFont(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawUseBox(playerid,CardsPokerTD[playerid][id],0);
		PlayerTextDrawSetOutline(playerid,CardsPokerTD[playerid][id],0);
		PlayerTextDrawSetProportional(playerid,CardsPokerTD[playerid][id],1);
		PlayerTextDrawSetShadow(playerid,CardsPokerTD[playerid][id],0);
		PlayerTextDrawAlignment(playerid, CardsPokerTD[playerid][id],2);

		// Namjestamo gumbove prema slotu
		if(playerInfo[playerid][pokerSlot] == i)
		{
		    if(i < 3)
			{
				ButtonPokerTD[playerid][0] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-40,textdrawPos[i][1]+39,"~r~FOLD");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][0],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][0],2);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][0],0x000000FF);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][0], 1650);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][0],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][0],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][0],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][0],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][0],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][0],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][0],0);
	            PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][0], true);

				ButtonPokerTD[playerid][1] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-40,textdrawPos[i][1]+23,"~w~RAISE");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][1],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][1],2);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][1], 1650);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][1],0x000000FF);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][1],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][1],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][1],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][1],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][1],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][1],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][1],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][1], true);

				ButtonPokerTD[playerid][2] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-40,textdrawPos[i][1]+7,"~w~CALL");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][2],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][2],2);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][2], 1650);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][2],0x000000FF);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][2],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][2],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][2],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][2],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][2],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][2],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][2],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][2], true);

	   			ButtonPokerTD[playerid][3] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-40,textdrawPos[i][1]-9,"~g~CHECK");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][3],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][3],2);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][3],255);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][3], 1650);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][3],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][3],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][3],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][3],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][3],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][3],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][3],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][3], true);

	            ButtonPokerTD[playerid][4] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]-40,textdrawPos[i][1]-9,"~g~BUY IN");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][4],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][4],2);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][4], 1650);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][4],1650);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][4],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][4],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][4],1650);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][4],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][4],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][4],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][4],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][4], true);
			}
			else
			{
			    ButtonPokerTD[playerid][0] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+90,textdrawPos[i][1]+39,"~r~FOLD");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][0],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][0],2);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][0],0x000000FF);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][0], 1650);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][0],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][0],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][0],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][0],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][0],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][0],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][0],0);
	            PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][0], true);

				ButtonPokerTD[playerid][1] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+90,textdrawPos[i][1]+23,"~w~RAISE");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][1],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][1],2);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][1], 1650);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][1],0x000000FF);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][1],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][1],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][1],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][1],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][1],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][1],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][1],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][1], true);

				ButtonPokerTD[playerid][2] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+90,textdrawPos[i][1]+7,"~w~CALL");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][2],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][2],2);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][2], 1650);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][2],0x000000FF);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][2],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][2],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][2],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][2],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][2],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][2],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][2],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][2], true);

	   			ButtonPokerTD[playerid][3] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+90,textdrawPos[i][1]-9,"~g~CHECK");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][3],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][3],2);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][3],255);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][3], 1650);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][3],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][3],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][3],0x00000066);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][3],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][3],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][3],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][3],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][3], true);

	            ButtonPokerTD[playerid][4] = CreatePlayerTextDraw(playerid,textdrawPos[i][0]+90,textdrawPos[i][1]-9,"~g~BUY IN");
				PlayerTextDrawLetterSize(playerid,ButtonPokerTD[playerid][4],0.249999,1.000000);
				PlayerTextDrawAlignment(playerid,ButtonPokerTD[playerid][4],2);
				PlayerTextDrawColor(playerid,ButtonPokerTD[playerid][4], 1650);
				PlayerTextDrawBackgroundColor(playerid,ButtonPokerTD[playerid][4],1650);
				PlayerTextDrawFont(playerid,ButtonPokerTD[playerid][4],1);
				PlayerTextDrawUseBox(playerid,ButtonPokerTD[playerid][4],1);
				PlayerTextDrawBoxColor(playerid,ButtonPokerTD[playerid][4],1650);
				PlayerTextDrawTextSize(playerid,ButtonPokerTD[playerid][4],15.000000,40.000000);
				PlayerTextDrawSetOutline(playerid,ButtonPokerTD[playerid][4],0);
				PlayerTextDrawSetProportional(playerid,ButtonPokerTD[playerid][4],1);
				PlayerTextDrawSetShadow(playerid,ButtonPokerTD[playerid][4],0);
				PlayerTextDrawSetSelectable(playerid, ButtonPokerTD[playerid][4], true);
			}
		}
	}
}

//============================================================

