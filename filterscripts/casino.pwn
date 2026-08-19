//AddPlayerClass(7,,130.9790,0,0,0,0,0,0); // pozicija za igraca stavit
//ApplyActorAnimation(tableInfo[i][actorDealer], "CASINO", "dealone", 1.0, 1, 0, 0, 0, 1000);

#define FILTERSCRIPT

#include <a_samp>
#include <streamer>

#undef MAX_PLAYERS
#define MAX_PLAYERS 100

#define MAX_POKER_TABLES 		50
#define OBJECT_POKER_TABLE		19474
#define POKER_DEALER_SKIN       11
#define POKER_MAX_TIME          14
#define POKER_TIMEOUT_SPEED     1000

#define INVALID_POKER_ID        -1
#define MAX_POKER_PLAYERS       6
#define MAX_SOUNDS_PER_SLOT     5
#define POKER_TEXTDRAWS         9
#define CARDS_TEXTDRAWS         42
#define BUTTON_TEXTDRAWS        5

#define POKER_STATE_INVALID     -1
#define POKER_STATE_WATCHING    0
#define POKER_STATE_WAIT        1
#define POKER_STATE_INGAME      2

#define POKER_GAME_WAITING      0 // poker stol ceka igrace za pocet
#define POKER_GAME_PREPARE      1 // poker stol provjerava dali imaju novaca za pocetak
#define POKER_GAME_SHUFFLE      2 // poker stol djeli 5 karti na stol
#define POKER_GAME_DEAL         3 // poker stol dijeli svim igracima karte
#define POKER_GAME_START        4 // zapocinje runda pokera
#define POKER_GAME_FIRST        5 // prvi krug karata
#define POKER_GAME_BET1        	6 // cekamo da igraci raise/fold
#define POKER_GAME_BET2         7 // cekamo ga igraci raise/fold
#define POKER_GAME_BET3         8 // cekamo da igraci raise/fold
#define POKER_GAME_FINDWINNER   9 // pronalazimo pobjednika
#define POKER_GAME_GIVEWINNER   10 // dajemo pobjedniku chipove
#define POKER_GAME_RESET        11 // priprema za reset runde

#define POKER_BUYIN_DIALOG      1500
#define POKER_RAISE_DIALOG      1501

#define CASINO					"{5ECBFF}"
#define WHITE                   "{FFFFFF}"
#define RED 					"{FF4040}"

#define private%0(%1)		forward%0(%1); \
                  			public%0(%1)


//==============================================================================

new PlayerText:PlayerPokerTD[MAX_PLAYERS][POKER_TEXTDRAWS];
new PlayerText:CardsPokerTD[MAX_PLAYERS][CARDS_TEXTDRAWS];
new PlayerText:ButtonPokerTD[MAX_PLAYERS][BUTTON_TEXTDRAWS];

enum tableinfo
{
	bool:active,
	Float:posX,
	Float:posY,
	Float:posZ,
	interior,
	vw,
	
	tableObject,
	Text3D:tableText,
	actorDealer,
	Text3D:dealerText,
	timer,
	
	startBet,
	minChip,
	maxChip,
	pot,
	gameState,
	startSlot,
	pokerDeck[52],
	
	playerID[MAX_POKER_PLAYERS],
	called[MAX_POKER_PLAYERS],
	bool:checked[MAX_POKER_PLAYERS],
	activeSlot,
	timeout,

};
new tableInfo[MAX_POKER_TABLES][tableinfo];

enum playerinfo
{
	actorID,
	pokerState,
	pokerTable,
	pokerSlot,
	Text3D:poker3D,
	pokerColor,
	pokerCards[2],
	pokerString[24],
	pokerPoints,
};
new playerInfo[MAX_PLAYERS][playerinfo];

enum tableset
{
	Float:posX,
	Float:posY,
	Float:posZ,
	interior,
	vw,
	startBet,
	minChip,
	maxChip,
};
new tableSet[][tableset] = {
    {1887.0432, -1422.7559, 9.9, 0, 0, 5, 1000, 20000},
	{1906.9243, -1389.0123, 9.9, 0, 0, 5, 1000, 20000},
	{1946.7177, -1424.7570, 9.9, 0, 0, 5, 1000, 20000} };
	
new Float:pokerOffset[MAX_POKER_PLAYERS][3] = {
	{1.250, 0.7000, 270.0},
	{0.010, 1.8501, 0.000},
	{-1.25, 0.7000, 90.00},
	{-1.25, -0.700, 90.00},
	{-0.01, -1.850, 180.0},
	{1.250, -0.700, 270.0}
};

new Float:textdrawPos[MAX_POKER_PLAYERS][2] = {
	{210.0, 110.0},
	{100.0, 210.0},
	{210.0, 330.0},
	{380.0, 330.0},
	{490.0, 210.0},
	{380.0, 110.0}
};

#include <casino>

//===========================================================================================================
//===========================================================================================================
//===========================================================================================================

public OnFilterScriptInit()
{
    AntiDeAMX();
    AntiDeAMX2();
    AntiDeAMX3();
    AntiDeAMX4();

	LoadPoker();
	
	for(new i=0;i<MAX_PLAYERS;i++)
	{
	    if(IsPlayerConnected(i)) OnPlayerConnect(i);
	}

	return 1;
}

//==============================================================================

public OnFilterScriptExit()
{
	UnloadPoker();
    
	return 1;
}

//==============================================================================

public OnPlayerDisconnect(playerid)
{
	if(playerInfo[playerid][pokerState] != POKER_STATE_INVALID)
	{
	    OnPlayerLeavePokerTable(playerid);
	}
	
	return 1;
}

//==============================================================================

public OnPlayerConnect(playerid)
{
	LoadDefaultUserData(playerid);
	
	return 1;
}

//==============================================================================

public OnPlayerCommandText(playerid, cmdtext[])
{
    new cmd[128], idx;
	cmd = strtok(cmdtext, idx);

	if(strcmp(cmd,"/sound", true)==0) {
	    new tmp[128];
		tmp = strtok(cmdtext,idx);
		new br = strval(tmp);
		PlayerPlaySound(playerid, br, 0.0, 0.0, 0.0);
		return 1; }


	// Komanda za portati se na poker stol
	if(!strcmp(cmdtext,"/gotopoker",true))
	{
	    SetPlayerPos(playerid, tableSet[0][posX],tableSet[0][posY],tableSet[0][posZ]+5);
	    SetPlayerInterior(playerid, tableSet[0][interior]);
	    SetPlayerVirtualWorld(playerid, tableSet[0][vw]);

		return 1;
	}
	//--------------------------------------------------------------------------

	// Komanda za uci u stol
	if(!strcmp(cmdtext,"/joinpoker",true))
	{
	    if(playerInfo[playerid][pokerState] != POKER_STATE_INVALID) return SendClientMessage(playerid, -1, ""CASINO"POKER"WHITE": Prvo napusti trenutnu poker igru ! (/leavepoker) !");

	    new tableID = GetPokerTable(playerid);
	    if(tableID == INVALID_POKER_ID) return 1;

	    new slotID = GetFreePokerSeat(tableID);
	    if(slotID == INVALID_POKER_ID) return 1;

	    new slot = GetTableRandomSlot(tableID);
	    OnPlayerJoinPokerTable(playerid, tableID, slot);

	    return 1;
	}
	//--------------------------------------------------------------------------

	// Komanda za napustiti stol
	if(!strcmp(cmdtext,"/leavepoker",true))
	{
	    if(playerInfo[playerid][pokerState] == POKER_STATE_INVALID) return SendClientMessage(playerid, -1, ""CASINO"POKER"WHITE": Nisi u Poker igri !");

	    OnPlayerLeavePokerTable(playerid);

	    return 1;
	}
	//--------------------------------------------------------------------------

	return 0;
}

//==============================================================================

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
	if(playertextid == ButtonPokerTD[playerid][0])
	{
	    OnPlayerFold(playerid);
	}
	else if(playertextid == ButtonPokerTD[playerid][1])
	{
	    OnPlayerRaise(playerid);
	}
	else if(playertextid == ButtonPokerTD[playerid][2])
	{
	    OnPlayerCall(playerid);
	}
	else if(playertextid == ButtonPokerTD[playerid][3])
	{
	    OnPlayerCheck(playerid);
	}
	else if(playertextid == ButtonPokerTD[playerid][4])
	{
	    new str[256];
	    new table = playerInfo[playerid][pokerTable];
	    format(str, sizeof(str), ""CASINO"Poker stol: ~ %d ~"WHITE"\n\nInfo:\nMIN BET: %d\nMIN BUYIN: %d\nMAX BUYIN: %d\n\nUpisi s koliko novaca\nzelis krenuti u igru:", table+1, tableInfo[table][startBet], tableInfo[table][minChip], tableInfo[table][maxChip]);
	    ShowDialog(playerid, POKER_BUYIN_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"BUY IN", str, "Izaberi", "Odusani");
 	}

	return 1;
}

//==============================================================================

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	// Provjera da ne prikazujemo 2 dialoga
	SetPVarInt(playerid, "dialog", 0);
	
    if(!response) PlayerPlaySound(playerid, 1084, 0, 0, 0);
	else if(response || (listitem > 0 || listitem < 100)) PlayerPlaySound(playerid, 1083, 0, 0, 0);
	//--------------------------------------------------------------------------

	switch(dialogid)
	{
	    // dialog za uzeti chipove
	    case POKER_BUYIN_DIALOG:
	    {
			OnPlayerBuyIn(playerid, response, inputtext);
		}
		//----------------------------------------------------------------------

		// Dialog kada klikne na raise
		case POKER_RAISE_DIALOG:
		{
   			if(!response) return true;
		   	
   			new tableid = playerInfo[playerid][pokerTable];
   			new slotid = playerInfo[playerid][pokerSlot];
   			new lowest = GetLowestBet(tableid);
   			new biggest = GetBiggestBet(playerid, tableid);
   			new chips = strval(inputtext);
   			
   			// Debug ako mu istekne vrijeme
   			if(tableInfo[tableid][activeSlot] != playerInfo[playerid][pokerSlot]) return true;
   			// Ako ne napise nista
			if(!inputtext[0])
			{
  				new str[128];
				format(str, sizeof(str), ""WHITE"MIN: %d\n\nMAX: %d"RED"Upisi iznos !", lowest, biggest);
				ShowDialog(playerid, POKER_RAISE_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"RAISE", str, "Raise", "Odustani");
				return true;
			}
			// Ako napise premali iznos
			if(chips < lowest)
			{
  				new str[128];
				format(str, sizeof(str), ""WHITE"MIN: %d\n\nMAX: %d\n\n"RED"Premali iznos !", lowest, biggest);
				ShowDialog(playerid, POKER_RAISE_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"RAISE", str, "Raise", "Odustani");
				return true;
			}
			// Ako napise prevelik iznos
			if(chips > biggest)
			{
  				new str[128];
				format(str, sizeof(str), ""WHITE"MIN: %d\n\nMAX: %d\n\n"RED"Prevelik iznos !", lowest, biggest);
				ShowDialog(playerid, POKER_RAISE_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"RAISE", str, "Raise", "Odustani");
				return true;
			}
			
			SendPokerChat(tableid, "~b~RAISE", pName(playerid), FormatChips(chips));
			
			for(new i=0;i<MAX_POKER_PLAYERS;i++) tableInfo[tableid][checked][i] = false;
			tableInfo[tableid][checked][slotid] = true;
			tableInfo[tableid][timeout] = POKER_MAX_TIME;
			
			SetPVarInt(playerid, "chips", GetPVarInt(playerid, "chips")-chips+tableInfo[tableid][called][slotid]);
			tableInfo[tableid][called][slotid] = chips;

			UpdatePokerTableTD(tableid);

			tableInfo[tableid][activeSlot] = FindNextPokerPlayer(tableid, slotid);
			return 1;

		}
		//----------------------------------------------------------------------
	}

	return 0;
}

//===========================================================================================================
//===========================================================================================================
//===========================================================================================================

stock OnPlayerJoinPokerTable(playerid, tableid, slotid)
{
	// Namjestamo mu postavke
    playerInfo[playerid][pokerState] = POKER_STATE_WATCHING;
    playerInfo[playerid][pokerTable] = tableid;
    playerInfo[playerid][pokerSlot] = slotid;
    playerInfo[playerid][pokerColor] = GetRandomColor();
    tableInfo[tableid][playerID][slotid] = playerid;
    tableInfo[tableid][called][slotid] = 0;

    CreatePokerTDS(playerid);
	CreatePlayerAnimator(playerid);
	GlobalPlaySound(RandomSound(0), tableid);
   	SelectTextDraw(playerid, 0xFFFFFFFF);
   
	SendPokerChat(tableid, "~w~JOIN", pName(playerid), "_");
	
	SetPlayerPos(playerid, 1871.9772, -1380.1731, 13.5330);
	SetPlayerCameraPos(playerid, tableInfo[tableid][posX]+0.2, tableInfo[tableid][posY], tableInfo[tableid][posZ]+4);
	SetPlayerCameraLookAt(playerid, tableInfo[tableid][posX]-1, tableInfo[tableid][posY], tableInfo[tableid][posZ]-10);

	for(new i=0;i<POKER_TEXTDRAWS;i++) PlayerTextDrawShow(playerid, PlayerPokerTD[playerid][i]);
    
 	UpdatePokerTableTD(tableid);

	return 1;
}

//==============================================================================

stock OnPlayerLeavePokerTable(playerid)
{
    new slot = playerInfo[playerid][pokerSlot];
	new table = playerInfo[playerid][pokerTable];

	DestroyActor(playerInfo[playerid][actorID]);
 	DestroyDynamic3DTextLabel(playerInfo[playerid][poker3D]);
 	SendPokerChat(table, "~w~LEAVE", pName(playerid), "_");
	GlobalPlaySound(RandomSound(1), table);
	
	SetPlayerPos(playerid, tableInfo[table][posX]-pokerOffset[slot][0], tableInfo[table][posY]-pokerOffset[slot][1], tableInfo[table][posZ]);
	SetPlayerFacingAngle(playerid, pokerOffset[slot][2]);
	SetCameraBehindPlayer(playerid);
    CancelSelectTextDraw(playerid);
    
	GivePlayerMoney(playerid, GetPVarInt(playerid, "chips"));
	SetPVarInt(playerid, "chips", 0);
	tableInfo[table][playerID][slot] = INVALID_PLAYER_ID;
	
	LoadDefaultUserData(playerid);
   	DestroyPokerTD(playerid);
	UpdateTableSlotForAll(table, slot);

    // Provjera ako je zadnji na stolu
    new players = GetTablePlayers(table, POKER_STATE_INVALID);
    if(players == 0)
    {
		ResetPokerStatistic(table);
	}
	
	return 1;
}

//==============================================================================

stock OnPlayerBuyIn(playerid, response, inputtext[])
{
    if(!response || !strlen(inputtext)) return 1;

	new cash = strval(inputtext);
	new table = playerInfo[playerid][pokerTable];

	if(cash > GetPlayerMoney(playerid))
	{
	    new str[256];
   		format(str, sizeof(str), ""CASINO"Poker stol: ~ %d ~"WHITE"\n\nInfo:\nMIN BET: %d\nMIN BUYIN: %d\nMAX BUYIN: %d\n\n"RED"Nemas toliko novaca !"WHITE"\n\nUpisi s koliko novaca\nzelis krenuti u igru:", table+1, tableInfo[table][startBet], tableInfo[table][minChip], tableInfo[table][maxChip]);
   		ShowDialog(playerid, POKER_BUYIN_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"BUY IN", str, "Izaberi", "Odusani");
        GlobalPlaySound(RandomSound(3), playerInfo[playerid][pokerTable]);
		return 1;
	}
	if(cash > tableInfo[table][maxChip])
	{
	    new str[256];
		format(str, sizeof(str), ""CASINO"Poker stol: ~ %d ~"WHITE"\n\nInfo:\nMIN BET: %d\nMIN BUYIN: %d\nMAX BUYIN: %d\n\n"RED"Odabrani je iznos prevelik\nza ovaj stol !"WHITE"\n\nUpisi s koliko novaca\nzelis krenuti u igru:", table+1, tableInfo[table][startBet], tableInfo[table][minChip], tableInfo[table][maxChip]);
		ShowDialog(playerid, POKER_BUYIN_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"BUY IN", str, "Izaberi", "Odusani");
        GlobalPlaySound(RandomSound(3), playerInfo[playerid][pokerTable]);
		return 1;
	}
	if(cash < tableInfo[table][minChip])
	{
		new str[256];
	    format(str, sizeof(str), ""CASINO"Poker stol: ~ %d ~"WHITE"\n\nInfo:\nMIN BET: %d\nMIN BUYIN: %d\nMAX BUYIN: %d\n\n"RED"Odabrani je iznos premalen\nza ovaj stol !"WHITE"\n\nUpisi s koliko novaca\nzelis krenuti u igru:", table+1, tableInfo[table][startBet], tableInfo[table][minChip], tableInfo[table][maxChip]);
	    ShowDialog(playerid, POKER_BUYIN_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"BUY IN", str, "Izaberi", "Odusani");
        GlobalPlaySound(RandomSound(3), playerInfo[playerid][pokerTable]);
		return 1;
	}

	GivePlayerMoney(playerid, -cash);
	SetPVarInt(playerid, "chips", cash);

	GlobalPlaySound(RandomSound(2), playerInfo[playerid][pokerTable]);
    playerInfo[playerid][pokerState] = POKER_STATE_WAIT;
    UpdateTableSlotForAll(playerInfo[playerid][pokerTable], playerInfo[playerid][pokerSlot]);

	PlayerTextDrawHide(playerid, ButtonPokerTD[playerid][4]);
	PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][0]);
	PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][1]);
	PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][2]);
	PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][3]);

 	SendPokerChat(table, "~g~BUYIN", pName(playerid), FormatChips(cash));

	new tableid = playerInfo[playerid][pokerTable];

	// Ako igra vec traje
	if(tableInfo[tableid][gameState] != POKER_GAME_WAITING)
	{
    	SendClientMessage(playerid, -1, ""CASINO"POKER"WHITE": Pricekaj pocetak nove runde pokera !");
		SendClientMessage(playerid, -1, ""WHITE"POKER: Za napustiti poker koristi /leavepoker !");
	}
	// Ako igra ceka igrace
	else if(tableInfo[tableid][gameState] == POKER_GAME_WAITING)
	{
		new players = GetTablePlayers(tableid, POKER_STATE_WAIT);
		if(players >= 2)
		{
		    tableInfo[tableid][gameState] = POKER_GAME_PREPARE;
			OnPokerRoundUpdate(tableid);
		}
		else
		{
		    SendClientMessage(playerid, -1, ""CASINO"POKER"WHITE": Pricekaj jos igraca kako bi zapocela runda !");
            SendClientMessage(playerid, -1, ""WHITE"POKER: Za napustiti poker koristi /leavepoker !");
		}
	}
	return 1;
}
	
//==============================================================================

stock OnPlayerCall(playerid)
{
    new tableid = playerInfo[playerid][pokerTable];
	new slotid = playerInfo[playerid][pokerSlot];
    new activeslot = tableInfo[tableid][activeSlot];
	new activeplayer = tableInfo[tableid][playerID][activeslot];

	// Provjeravamo dali je igrac na redu za igru
	if(playerid != activeplayer) return false;
	//--------------------------------------------------------------------------
	
	new biggestpot = 0;
	new chips = GetPVarInt(playerid, "chips");
	new playerbet = tableInfo[tableid][called][slotid];

	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		if(tableInfo[tableid][called][i] > biggestpot) biggestpot = tableInfo[tableid][called][i];
	}
	if(chips >= biggestpot)
	{
		new addbet = biggestpot - playerbet;
		SetPVarInt(playerid, "chips", GetPVarInt(playerid, "chips")-addbet);
		tableInfo[tableid][called][slotid] += addbet;
		SendPokerChat(tableid, "~g~CALL", pName(playerid), FormatChips(biggestpot));
		tableInfo[tableid][checked][slotid] = true;
		tableInfo[tableid][timeout] = POKER_MAX_TIME;
        UpdatePokerTableTD(tableid);
		
		if(!CheckPokerRound(playerid, tableid, slotid)) return 1;
		
		tableInfo[tableid][activeSlot] = FindNextPokerPlayer(tableid, slotid);

		UpdatePokerTableTD(tableid);
	}
	return 1;
}

//==============================================================================

stock OnPlayerRaise(playerid)
{
    new tableid = playerInfo[playerid][pokerTable];
	//new slotid = playerInfo[playerid][pokerSlot];
    new activeslot = tableInfo[tableid][activeSlot];
	new activeplayer = tableInfo[tableid][playerID][activeslot];

	// Provjeravamo dali je igrac na redu za igru
	if(playerid != activeplayer) return false;
	//--------------------------------------------------------------------------

	// Prikazujemo igracu dialog
	new str[128];
	format(str, sizeof(str), ""WHITE"MIN: %d\n\nMAX: %d", GetLowestBet(tableid), GetBiggestBet(playerid, tableid));
	ShowDialog(playerid, POKER_RAISE_DIALOG, DIALOG_STYLE_INPUT, ""CASINO"RAISE", str, "Raise", "Odustani");
	//--------------------------------------------------------------------------
	return 1;
}

//==============================================================================

stock OnPlayerCheck(playerid)
{

    new tableid = playerInfo[playerid][pokerTable];
	new slotid = playerInfo[playerid][pokerSlot];
    new activeslot = tableInfo[tableid][activeSlot];
	new activeplayer = tableInfo[tableid][playerID][activeslot];

	// Provjeravamo dali je igrac na redu za igru
	if(playerid != activeplayer)
	{
	    PlaySound(playerid, 1);
		return false;
	}
	//--------------------------------------------------------------------------

	// Provjeravamo ako mu je call dovoljno velik
	new biggestcall = 0;

	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
	    if(tableInfo[tableid][called][i] > biggestcall) biggestcall = tableInfo[tableid][called][i];
	}

	if(biggestcall > tableInfo[tableid][called][slotid])
	{
	    PlaySound(playerid, 1);
		return false;
	}
	//--------------------------------------------------------------------------

	// Ako je igrac na redu za igru i stisne check
	
	SendPokerChat(tableid, "~g~CHECK", pName(playerid), "_");
	tableInfo[tableid][checked][slotid] = true;
	tableInfo[tableid][timeout] = POKER_MAX_TIME;
	
	UpdatePokerTableTD(tableid);
	PlaySound(playerid, 0);
	
	if(!CheckPokerRound(playerid, tableid, slotid)) return 1;
	
	tableInfo[tableid][activeSlot] = FindNextPokerPlayer(tableid, slotid);
 	//--------------------------------------------------------------------------
	

	return 1;
}

//==============================================================================

stock CheckPokerRound(playerid, tableid, slotid)
{
	new biggestpot = -1;
	new count = 0;
	new count1 = 0;

	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		if(tableInfo[tableid][called][i] > biggestpot) biggestpot = tableInfo[tableid][called][i];
	}

	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		new slotplayer = tableInfo[tableid][playerID][i];

	    if(slotplayer != INVALID_PLAYER_ID)
		{
        	if(playerInfo[slotplayer][pokerState] == POKER_STATE_INGAME && tableInfo[tableid][checked][i])
			{
				count++;
			}
			if(tableInfo[tableid][called][i] == biggestpot)
			{
				count1++;
			}
	    }
	}
	if(count == count1)
	{
	    for(new i=0;i<MAX_POKER_PLAYERS;i++)
	    {
			if(tableInfo[tableid][gameState] == POKER_GAME_BET3) break;
	        tableInfo[tableid][checked][i] = false;
			tableInfo[tableid][pot] += tableInfo[tableid][called][i];
			tableInfo[tableid][called][i] = 0;
		}
	    
        tableInfo[tableid][activeSlot] = tableInfo[tableid][startSlot];
		KillTimer(tableInfo[tableid][timer]);

		if(tableInfo[tableid][gameState] == POKER_GAME_BET1) tableInfo[tableid][gameState] = POKER_GAME_BET2;
		else if(tableInfo[tableid][gameState] == POKER_GAME_BET2) tableInfo[tableid][gameState] = POKER_GAME_BET3;
        else if(tableInfo[tableid][gameState] == POKER_GAME_BET3) tableInfo[tableid][gameState] = POKER_GAME_FINDWINNER;

		OnPokerRoundUpdate(tableid);
		GlobalPlaySound(RandomSound(5), tableid);
		UpdatePokerTableTD(tableid);

		return false;
	}
	return true;
}

//==============================================================================

stock OnPlayerFold(playerid)
{
    new tableid = playerInfo[playerid][pokerTable];
	new slotid = playerInfo[playerid][pokerSlot];
	new activeslot = tableInfo[tableid][activeSlot];
	new activeplayer = tableInfo[tableid][playerID][activeslot];

	// Provjeravamo dali je igrac na redu za igru
	if(playerid != activeplayer) return false;
	//--------------------------------------------------------------------------
	
	// Folda
	playerInfo[playerid][pokerState] = POKER_STATE_WAIT;
 	playerInfo[playerid][pokerCards][0] = INVALID_POKER_ID;
 	playerInfo[playerid][pokerCards][1] = INVALID_POKER_ID;
	tableInfo[tableid][timeout] = POKER_MAX_TIME;
	
    UpdatePokerTableTD(tableid);
    SendPokerChat(tableid, "~r~FOLD", pName(playerid), "_");
	//--------------------------------------------------------------------------

    // Provjera ako ima jos igraca
    new players = GetTablePlayers(tableid, POKER_STATE_INGAME);
    if(players < 2)
    {
		tableInfo[tableid][gameState] = POKER_GAME_FINDWINNER;
		OnPokerRoundUpdate(tableid);
		return false;
	}
	else
	{
 		tableInfo[tableid][activeSlot] = FindNextPokerPlayer(tableid, slotid);
	}
    //--------------------------------------------------------------------------

	return true;
}

//==============================================================================

private OnPokerRoundUpdate(tableid)
{
	// Unistavamo timer ako je aktivan
	if(tableInfo[tableid][timer] != INVALID_POKER_ID)
	{
		KillTimer(tableInfo[tableid][timer]);
    	tableInfo[tableid][timer] = INVALID_POKER_ID;
	}
	//--------------------------------------------------------------------------
	
	switch(tableInfo[tableid][gameState])
	{
	
		// Provjera dali svi imaju dovoljno chipova
		case POKER_GAME_PREPARE:
		{
		    //*izbacujemo igrace koji nemaju min buy in
		    for(new i=0;i<MAX_POKER_PLAYERS;i++)
		    {
		        new playerid = tableInfo[tableid][playerID][i];
		        if(playerid != INVALID_PLAYER_ID)
		        {
			        if(GetPVarInt(playerid, "chips") < tableInfo[tableid][startBet] && playerInfo[playerid][pokerState] == POKER_STATE_WAIT)
			        {
			            SendClientMessage(playerid, -1, ""CASINO"POKER"WHITE": Nemas dovoljno chipova za nastavak igre !");
			            SendClientMessage(playerid, -1, ""WHITE"POKER: Izbacen si sa stola !");
			            OnPlayerLeavePokerTable(playerid);
					}
				}
			}
			// Provjeravamo ako ima dosta igraca
            new players = GetTablePlayers(tableid, POKER_STATE_WAIT);
		    if(players < 2)
		    {
				tableInfo[tableid][gameState] = POKER_GAME_WAITING;
				UpdatePokerTableTD(tableid);
				SendPokerChat(tableid, "WAIT", "Ceka se jos igraca...", "_");
				return false;
			}
			
			tableInfo[tableid][gameState] = POKER_GAME_SHUFFLE;
			tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 2000, false, "i", tableid);
			
			UpdatePokerTableTD(tableid);
			SendPokerChat(tableid, "GAME", "Nova runda !", "_");
		}
		//----------------------------------------------------------------------
		
		// Igrace bacamo ingame te pokrecemo rundu
		case POKER_GAME_SHUFFLE:
		{
		    ShuffleCards(tableid);

			//*pripremamo igrace za pocetak runde
			for(new i=0;i<MAX_POKER_PLAYERS;i++)
		    {
		        new playerid = tableInfo[tableid][playerID][i];

		        if(playerid != INVALID_PLAYER_ID)
		        {
		            if(playerInfo[playerid][pokerState] == POKER_STATE_WAIT)
		            {
		                playerInfo[playerid][pokerState] = POKER_STATE_INGAME;
						UpdateTableSlotForAll(tableid, i);
					}
				}
			}
            tableInfo[tableid][gameState] = POKER_GAME_DEAL;
			tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 2000, false, "i", tableid);
			
			UpdatePokerTableTD(tableid);
			SendPokerChat(tableid, "GAME", "Mjesanje karata", "_");
		}
		//----------------------------------------------------------------------
		
		// Djelimo karte
		case POKER_GAME_DEAL:
		{
			DealCards(tableid);
			
			//*pripremamo igrace za pocetak runde
			for(new i=0;i<MAX_POKER_PLAYERS;i++)
		    {
		        if(tableInfo[tableid][playerID][i] != INVALID_PLAYER_ID) UpdateTableSlotForAll(tableid, i);
			}
			
	        tableInfo[tableid][gameState] = POKER_GAME_START;
			tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 2000, false, "i", tableid);
			
			UpdatePokerTableTD(tableid);
			SendPokerChat(tableid, "GAME", "Djeljenje karata", "_");
		}
		//----------------------------------------------------------------------

		// Pripremamo igrace za pocetak runde
		case POKER_GAME_START:
		{
 	    	for(new i=0;i<MAX_POKER_PLAYERS;i++)
		    {
		        new playerid = tableInfo[tableid][playerID][i];
		        if(playerid != INVALID_PLAYER_ID) UpdateTableSlotForAll(tableid, i);
			}
            tableInfo[tableid][gameState] = POKER_GAME_FIRST;
			tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 2000, false, "i", tableid);
			
			UpdatePokerTableTD(tableid);
		}
		//----------------------------------------------------------------------

		// Dajemo igracima pocetni bet
		case POKER_GAME_FIRST:
		{
		    new startslot = tableInfo[tableid][startSlot];
		    while(tableInfo[tableid][playerID][startslot] == INVALID_PLAYER_ID)
		    {
		        tableInfo[tableid][startSlot]++;
		        if(tableInfo[tableid][startSlot] == 6) tableInfo[tableid][startSlot] = 0;
		        startslot = tableInfo[tableid][startSlot];
			}
			
		    new startplayerid = tableInfo[tableid][playerID][startslot];
			new startbet = tableInfo[tableid][startBet];
			new halfbet = startbet/2;
		
		    tableInfo[tableid][gameState] = POKER_GAME_BET1;
		    tableInfo[tableid][activeSlot] = startslot;
		    
		    // Uzimamo svim igracima pocetni bet osim onom koji prvi igra
		    for(new i=0;i<MAX_POKER_PLAYERS;i++)
		    {
			    new playerid = tableInfo[tableid][playerID][i];
		        if(playerid != INVALID_PLAYER_ID)
		        {
		            if(playerid == startplayerid)
		            {
						SetPVarInt(playerid, "chips", GetPVarInt(playerid, "chips")-halfbet);
						tableInfo[tableid][called][i] = halfbet;
					}
					else
					{
					    SetPVarInt(playerid, "chips", GetPVarInt(playerid, "chips")-startbet);
						tableInfo[tableid][called][i] = startbet;
					}
				}
			}
			// Updateamo td-ove
			for(new i=0;i<MAX_POKER_PLAYERS;i++)
			{
			    new playerid = tableInfo[tableid][playerID][i];

				if(playerid == INVALID_PLAYER_ID) continue;
				
				UpdateTableSlotForAll(tableid, i);
			}

			SendPokerChat(tableid, "GAME", "Poker krece !", "_");
			tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", POKER_TIMEOUT_SPEED, false, "i", tableid);
			
			UpdatePokerTableTD(tableid);
            print("OnPokerRoundUpdate: POKER_GAME_FIRST");

		}
		//----------------------------------------------------------------------

        // Igraci krecu u igru
		case POKER_GAME_BET1:
		{
		    
		    //*skidamo 1 timer
		    if(tableInfo[tableid][timeout] >= 2)
		    {
		        tableInfo[tableid][timeout]--;
		        UpdateTableSlotForAll(tableid, tableInfo[tableid][activeSlot]);
			}

			//*ako nema vise vremena igrac check-a ili fold-a
	        else
	        {
	            new playeridslot = tableInfo[tableid][activeSlot];
	            new playerid = tableInfo[tableid][playerID][playeridslot];
	            
	            if(!OnPlayerCheck(playerid)) OnPlayerFold(playerid);

				return 1;
	        }

            tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", POKER_TIMEOUT_SPEED, false, "i", tableid);

            UpdatePokerTableTD(tableid);
			print("OnPokerRoundUpdate: POKER_GAME_BET1");
		}
		//----------------------------------------------------------------------
		
		// Igraci krecu u igru
		case POKER_GAME_BET2:
		{

		    //*skidamo 1 timer
		    if(tableInfo[tableid][timeout] >= 2)
		    {
		        tableInfo[tableid][timeout]--;
		        UpdateTableSlotForAll(tableid, tableInfo[tableid][activeSlot]);
			}

			//*ako nema vise vremena igrac check-a ili fold-a
	        else
	        {
	            new playeridslot = tableInfo[tableid][activeSlot];
	            new playerid = tableInfo[tableid][playerID][playeridslot];

	            if(!OnPlayerCheck(playerid)) OnPlayerFold(playerid);

				return 1;
	        }

            tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", POKER_TIMEOUT_SPEED, false, "i", tableid);

            UpdatePokerTableTD(tableid);
			print("OnPokerRoundUpdate: POKER_GAME_BET2");
		}
		//----------------------------------------------------------------------

        // Igraci krecu u igru
		case POKER_GAME_BET3:
		{

		    //*skidamo 1 timer
		    if(tableInfo[tableid][timeout] >= 2)
		    {
		        tableInfo[tableid][timeout]--;
		        UpdateTableSlotForAll(tableid, tableInfo[tableid][activeSlot]);
			}

			//*ako nema vise vremena igrac check-a ili fold-a
	        else
	        {
	            new playeridslot = tableInfo[tableid][activeSlot];
	            new playerid = tableInfo[tableid][playerID][playeridslot];

	            if(!OnPlayerCheck(playerid)) OnPlayerFold(playerid);

				return 1;
	        }

            tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", POKER_TIMEOUT_SPEED, false, "i", tableid);

            UpdatePokerTableTD(tableid);
            
            print("OnPokerRoundUpdate: POKER_GAME_BET3");
		}
		//----------------------------------------------------------------------

		// Skupljamo chippove i trazimo pobjednika
		case POKER_GAME_FINDWINNER:
		{
		    // Skupljamo chipove
		    for(new i=0;i<MAX_POKER_PLAYERS;i++)
			{
				tableInfo[tableid][pot]+=tableInfo[tableid][called][i];
                tableInfo[tableid][called][i] = 0;
			}

		    tableInfo[tableid][gameState] = POKER_GAME_GIVEWINNER;
		    tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 1000, false, "i", tableid);
		
		    UpdatePokerTableTD(tableid);
		    print("OnPokerRoundUpdate: POKER_GAME_FINDWINNER");
		}
		//----------------------------------------------------------------------

		// Dajemo pobjedniku chipove
		case POKER_GAME_GIVEWINNER:
		{
		    new chips = tableInfo[tableid][pot];
		    
		    tableInfo[tableid][activeSlot] = INVALID_POKER_ID;
		    
		    // Provjera ako je zadnji na stolu
      		new players = GetTablePlayers(tableid, POKER_STATE_INGAME);
		    if(players < 2)
		    {
				new playerid = INVALID_PLAYER_ID;
				for(new i=0;i<MAX_POKER_PLAYERS;i++)
				{
				    if(tableInfo[tableid][playerID][i] != INVALID_PLAYER_ID && playerInfo[tableInfo[tableid][playerID][i]][pokerState] == POKER_STATE_INGAME)
					{
						playerid = tableInfo[tableid][playerID][i];
					}
				}
				SetPVarInt(playerid, "chips", GetPVarInt(playerid, "chips")+chips);

				playerInfo[playerid][pokerState] = POKER_STATE_WAIT;

				tableInfo[tableid][gameState] = POKER_GAME_RESET;
				tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 2000, false, "i", tableid);

                UpdatePokerTableTD(tableid);
				SendPokerChat(tableid, "~y~WIN", pName(playerid), FormatChips(chips));
                
   				return 1;
			}
			//------------------------------------------------------------------

			// Analiziramo karte
			for(new i=0;i<MAX_POKER_PLAYERS;i++)
			{
				new playerid = tableInfo[tableid][playerID][i];

			    if(playerid != INVALID_PLAYER_ID && playerInfo[playerid][pokerState] == POKER_STATE_INGAME)
				{
			    
			        new cards[7];
			        cards[0] = playerInfo[playerid][pokerCards][0];
			        cards[1] = playerInfo[playerid][pokerCards][1];
			        for(new f=2;f<7;f++) cards[f] = tableInfo[tableid][pokerDeck][f-2];

					playerInfo[playerid][pokerPoints] = AnaylzePokerHand(playerid, cards);
				}
			}
			//------------------------------------------------------------------

			// Pronalazimo pobjednike
			new winners = 0;
			new biggest = 0;
			for(new i=0;i<MAX_POKER_PLAYERS;i++)
			{
			    new playerid = tableInfo[tableid][playerID][i];
       
			    if(playerid == INVALID_PLAYER_ID) continue;
			    playerInfo[playerid][pokerState] = POKER_STATE_WAIT;
			    
			    if(playerInfo[playerid][pokerPoints] == biggest)
				{
				    winners++;
				}
			    if(playerInfo[playerid][pokerPoints] > biggest)
			    {
			        biggest = playerInfo[playerid][pokerPoints];
			        winners = 1;
				}
			}
			//------------------------------------------------------------------

			// Ako je samo jedan pobjednik
		    for(new i=0;i<MAX_POKER_PLAYERS;i++)
			{
				new playerid = INVALID_PLAYER_ID;

				if(tableInfo[tableid][playerID][i] != INVALID_PLAYER_ID && playerInfo[tableInfo[tableid][playerID][i]][pokerPoints] == biggest)
				{
					new tablechips = tableInfo[tableid][pot]/winners;
					tableInfo[tableid][pot]-=tablechips;
					playerid = tableInfo[tableid][playerID][i];

                    SetPVarInt(playerid, "chips", GetPVarInt(playerid, "chips")+tablechips);

                    SendPokerChat(tableid, "~y~WIN", pName(playerid), FormatChips(tablechips));
                    SendPokerChat(tableid, "~y~WIN", playerInfo[playerid][pokerString], "_");
            		
            		winners--;
				}
			}

            tableInfo[tableid][gameState] = POKER_GAME_RESET;
            tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 5000, false, "i", tableid);
            UpdatePokerTableTD(tableid);

            return 1;
			//------------------------------------------------------------------
		}
		//----------------------------------------------------------------------

		// Resetiramo igru
		case POKER_GAME_RESET:
		{
		    tableInfo[tableid][pot] = 0;
		    tableInfo[tableid][timeout] = POKER_MAX_TIME;
		    tableInfo[tableid][startSlot]++;
			if(tableInfo[tableid][startSlot] >= MAX_POKER_PLAYERS) tableInfo[tableid][startSlot] = 0;
			
			for(new i=0;i<MAX_POKER_PLAYERS;i++) tableInfo[tableid][called][i] = 0;

		    //*ako ima vise od 2 igraca pocinjemo sljedecu rundu
			new players = GetTablePlayers(tableid, POKER_STATE_WAIT);
			if(players >= 2)
			{
			    tableInfo[tableid][timer] = SetTimerEx("OnPokerRoundUpdate", 2000, false, "i", tableid);
				tableInfo[tableid][gameState] = POKER_GAME_PREPARE;
			}
			//*ako nema dovoljno igraca resetiramo statistiku
			else
			{
			 	tableInfo[tableid][gameState] = POKER_GAME_WAITING;
			}

            UpdatePokerTableTD(tableid);

			print("OnPokerRoundUpdate: POKER_GAME_RESET");
		}
		//----------------------------------------------------------------------

		// Ako nije u nikakvom state
		default:
		{
		    print("OnPokerRoundUpdate: default");
		}
		//----------------------------------------------------------------------
	}
	return 1;
}

//===========================================================================================================
//===========================================================================================================
//===========================================================================================================

UpdatePokerTableTD(tableid)
{
	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
	    if(tableInfo[tableid][playerID][i] != INVALID_PLAYER_ID)
	    {
	        UpdatePlayerTable(tableInfo[tableid][playerID][i], tableid);

			for(new ix=0;ix<MAX_POKER_PLAYERS;ix++)
			{
                if(tableInfo[tableid][playerID][ix] != INVALID_PLAYER_ID)
	    		{
					UpdatePlayerTableSlotTD(tableInfo[tableid][playerID][i], tableid, ix);
				}
			}
		}
	}
}

//==============================================================================

UpdatePlayerTable(playerid, tableid)
{
    PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][2], FormatChips(tableInfo[tableid][pot]));

	if(tableInfo[tableid][gameState] == POKER_GAME_WAITING)
	{
	    for(new i=0;i<5;i++) PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][i+3], " ");
	}
	else if(tableInfo[tableid][gameState] == POKER_GAME_PREPARE)
	{
	    for(new i=0;i<5;i++) PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][i+3], " ");
	}
    else if(tableInfo[tableid][gameState] == POKER_GAME_SHUFFLE)
	{
	    for(new i=0;i<5;i++) PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][i+3], deckTextDraw[52]);
	}
    else if(tableInfo[tableid][gameState] == POKER_GAME_DEAL)
	{
     	for(new i=0;i<5;i++) PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][i+3], deckTextDraw[52]);
	}
    else if(tableInfo[tableid][gameState] == POKER_GAME_START)
	{
	    for(new i=0;i<5;i++) PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][i+3], deckTextDraw[52]);

		for(new i=0;i<MAX_POKER_PLAYERS;i++)
		{
			new plid = tableInfo[tableid][playerID][i];
			if(plid != INVALID_PLAYER_ID)
			{
				if(playerInfo[plid][pokerState] == POKER_STATE_INGAME)
				{
				    new id = i*7;
				    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+1], deckTextDraw[52]);
	    			PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+2], deckTextDraw[52]);
				}
			}
		}
	}
	
	// Prikazujemo igracima karte
    else if(tableInfo[tableid][gameState] == POKER_GAME_FIRST)
	{
		PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][3], deckTextDraw[tableInfo[tableid][pokerDeck][0]]);
    	PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][4], deckTextDraw[tableInfo[tableid][pokerDeck][1]]);
    	PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][5], deckTextDraw[tableInfo[tableid][pokerDeck][2]]);
    	PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][6], deckTextDraw[52]);
    	PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][7], deckTextDraw[52]);
    	
    	new slot = playerInfo[playerid][pokerSlot]*7;
    	PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][slot+1], deckTextDraw[playerInfo[playerid][pokerCards][0]]);
    	PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][slot+2], deckTextDraw[playerInfo[playerid][pokerCards][1]]);
	}
	//--------------------------------------------------------------------------

	// Formatiramo im called td za prikaz
	else if(tableInfo[tableid][gameState] == POKER_GAME_BET2)
	{
        PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][6], deckTextDraw[tableInfo[tableid][pokerDeck][3]]);

	}
	//--------------------------------------------------------------------------

	// Formatiramo im called td za prikaz
	else if(tableInfo[tableid][gameState] == POKER_GAME_BET3)
	{
    	PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][7], deckTextDraw[tableInfo[tableid][pokerDeck][4]]);
	}
	//--------------------------------------------------------------------------

	// Ako je pokergame reset
	else if(tableInfo[tableid][gameState] == POKER_GAME_RESET)
	{
	    PlayerTextDrawSetString(playerid, PlayerPokerTD[playerid][2], "Restart runde...");
	}
	//--------------------------------------------------------------------------

}

//==============================================================================


UpdatePlayerTableSlotTD(playerid, tableid, slotid)
{
	new slotplayer = tableInfo[tableid][playerID][slotid];
	new id = slotid*7;

	// Micemo mu prvo sve tdove za taj slot
	for(new i=0;i<7;i++) PlayerTextDrawHide(playerid, CardsPokerTD[playerid][id+i]);
	//--------------------------------------------------------------------------

	// Prikazujemo neke standardne tdove
    PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id+1]);
	PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id+2]);
	PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id+5]);
	PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id+6]);
	//--------------------------------------------------------------------------

	// Ako na tom slotu postoji neki igrac ucitavamo ga
	if(slotplayer != INVALID_PLAYER_ID)
	{
   		PlayerTextDrawSetPreviewModel(playerid,CardsPokerTD[playerid][id], GetPlayerSkin(slotplayer));
        PlayerTextDrawBackgroundColor(playerid,CardsPokerTD[playerid][id], playerInfo[slotplayer][pokerColor]);
		PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id]);

        PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+3], FormatPokerName(slotplayer));
   		PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id+3]);

   		PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+4], FormatChips(GetPVarInt(slotplayer, "chips")));
		PlayerTextDrawShow(playerid, CardsPokerTD[playerid][id+4]);

		//*ako je igrac u igri i ima karte
		if(playerInfo[slotplayer][pokerCards][0] != INVALID_POKER_ID)
		{
		    if(playerid != slotplayer)
		    {
		        PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+1], deckTextDraw[52]);
			    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+2], deckTextDraw[52]);
			}
			else
		    {
		        PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+1], deckTextDraw[playerInfo[slotplayer][pokerCards][0]]);
			    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+2], deckTextDraw[playerInfo[slotplayer][pokerCards][1]]);
			}
		}
		else
		{
		    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+1], " ");
		    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+2], " ");
		}

        //*ako je trenutno u igri
		if(playerInfo[slotplayer][pokerState] == POKER_STATE_INGAME)
		{
		    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+6], FormatChips(tableInfo[tableid][called][slotid]));
            PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+5], " ");
            
            new activeslot = tableInfo[tableid][activeSlot];
            if(activeslot != INVALID_POKER_ID)
            {
				new activeplayer = tableInfo[tableid][playerID][activeslot];
                
				//*ako je on trenutno na redu formatiramo text
				if(activeplayer == slotplayer)
				{
					new time = tableInfo[tableid][timeout];
					new str[64];
					format(str, sizeof(str), "-");
					while(time-1 > 0)
					{
						format(str, sizeof(str), "%s~n~-", str);
						time--;
					}
					PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+5], str);
				}
			}

		}
		else
		{
  			PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+6], " ");
  			PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+5], " ");
		}
		//----------------------------------------------------------------------
		
		//*ako bet nije 0 namjestamo ga
		if(tableInfo[tableid][called][slotid] > 0) PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+6], FormatChips(tableInfo[tableid][called][slotid]));

	}
	//--------------------------------------------------------------------------

   	// Ako je taj igrac sam igrac
   	if(slotplayer == playerid)
   	{
   	    for(new i=0;i<BUTTON_TEXTDRAWS;i++) PlayerTextDrawHide(playerid, ButtonPokerTD[playerid][i]);

   	    switch(playerInfo[playerid][pokerState])
   	    {
	   	    //*ako samo gleda
			case POKER_STATE_WATCHING:
	   	    {
	   	        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][4]);
			}
			//*ako cega red u igru
		    case POKER_STATE_WAIT:
		    {
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][0]);
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][1]);
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][2]);
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][3]);
			}
			//*ako igra
		    case POKER_STATE_INGAME:
		    {
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][0]);
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][1]);
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][2]);
		        PlayerTextDrawShow(playerid, ButtonPokerTD[playerid][3]);
			}
		}
	}
	
	//--------------------------------------------------------------------------

	// Ako na tom slotu nema nikioga
	if(slotplayer == INVALID_PLAYER_ID)
	{
	    PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+1], " ");
        PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+2], " ");
        PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+5], " ");
        PlayerTextDrawSetString(playerid, CardsPokerTD[playerid][id+6], " ");

	}
	//--------------------------------------------------------------------------

}

//==============================================================================

AnaylzePokerHand(playerid, Hand[]) {

	new pokerArray[7];

	for(new i = 0; i < sizeof(pokerArray); i++)
	{
		pokerArray[i] = Hand[i];
	}

	new suitArray[4][13];
	new tmp = 0;
	new pairs = 0;
	
	new bool:isRoyalFlush = false;
	new bool:isFlush = false;
	new bool:isStraight = false;
	new bool:isFour = false;
	new bool:isThree = false;
	new bool:isTwoPair = false;
	new bool:isPair = false;

	// Convert Hand[] (AKA pokerArray) to suitArray[]
	for(new i = 0; i < sizeof(pokerArray); i++) {
		if(pokerArray[i] <= 12) { // Clubs (0 - 12)
			suitArray[0][pokerArray[i]] = 1;
		}
		if(pokerArray[i] <= 25 && pokerArray[i] >= 13) { // Diamonds (13 - 25)
			suitArray[1][pokerArray[i]-13] = 1;
		}
		if(pokerArray[i] <= 38 && pokerArray[i] >= 26) { // Hearts (26 - 38)
			suitArray[2][pokerArray[i]-26] = 1;
		}
		if(pokerArray[i] <= 51 && pokerArray[i] >= 39) { // Spades (39 - 51)
			suitArray[3][pokerArray[i]-39] = 1;
		}
	}

	// Royal Check
	for(new i = 0; i < 4; i++) {
		if(suitArray[i][0] == 1) {
			if(suitArray[i][9] == 1) {
				if(suitArray[i][10] == 1) {
					if(suitArray[i][11] == 1) {
						if(suitArray[i][12] == 1) {
							isRoyalFlush = true;
							break;
						}
					}
				}
			}
		}
	}
	tmp = 0;

	// Flush Check
	for(new i = 0; i < 4; i++) {
		for(new j = 0; j < 13; j++) {
			if(suitArray[i][j] == 1) {
				tmp++;
			}
		}

		if(tmp > 4) {
			isFlush = true;
			break;
		} else {
			tmp = 0;
		}
	}
	tmp = 0;

	// Four of a Kind Check
	// Three of a Kind Check
	for(new i = 0; i < 4; i++) {
		for(new j = 0; j < 13; j++) {
			if(suitArray[i][j] == 1) {
				for(new c = 0; c < 4; c++) {
					if(suitArray[c][j] == 1) {
						tmp++;
					}
				}
				if(tmp == 4) {
					isFour = true;
				}
				else if(tmp >= 3) {
					isThree = true;
				} else {
					tmp = 0;
				}
			}
		}
	}
	tmp = 0;

	// Two Pair & Pair Check
	for(new j = 0; j < 13; j++) {
		tmp = 0;
		for(new i = 0; i < 4; i++) {
			if(suitArray[i][j] == 1) {
				tmp++;

				if(tmp >= 2) {
					isPair = true;
					pairs++;

					if(pairs >= 2) {
						isTwoPair = true;
					}
				}
			}
		}
	}
	tmp = 0;

	// Straight Check
	for(new j = 0; j < 13; j++) {
		for(new i = 0; i < 4; i++) {
			if(suitArray[i][j] == 1) {
				for(new s = 0; s < 5; s++) {
					for(new c = 0; c < 4; c++) {
						if(j+s == 13)
						{
							if(suitArray[c][0] == 1) {
								tmp++;
								break;
							}
						}
						else if (j+s >= 14)
						{
							break;
						}
						else
						{
							if(suitArray[c][j+s] == 1) {
								tmp++;
								break;
							}
						}
					}
				}
			}
			if(tmp >= 5) {
				isStraight = true;
			}
			tmp = 0;
		}
	}
	tmp = 0;

	// Convert Hand to Singles

	// Card 1
	if(pokerArray[0] > 12 && pokerArray[0] < 26) pokerArray[0] -= 13;
	if(pokerArray[0] > 25 && pokerArray[0] < 39) pokerArray[0] -= 26;
	if(pokerArray[0] > 38 && pokerArray[0] < 52) pokerArray[0] -= 39;
	if(pokerArray[0] == 0) pokerArray[0] = 13; // Convert Aces to worth 13.

	// Card 2
	if(pokerArray[1] > 12 && pokerArray[1] < 26) pokerArray[1] -= 13;
	if(pokerArray[1] > 25 && pokerArray[1] < 39) pokerArray[1] -= 26;
	if(pokerArray[1] > 38 && pokerArray[1] < 52) pokerArray[1] -= 39;
	if(pokerArray[1] == 0) pokerArray[1] = 13; // Convert Aces to worth 13.

	// 10) POKER_RESULT_ROYAL_FLUSH - A, K, Q, J, 10 (SAME SUIT) * ROYAL + FLUSH *
	if(isRoyalFlush) {
		strmid(playerInfo[playerid][pokerString], "Royal flush", 0, strlen("Royal flush"), 255);
		return 1000 + pokerArray[0] + pokerArray[1];
	}

	// 9) POKER_RESULT_STRAIGHT_FLUSH - Any five card squence. (SAME SUIT) * STRAIGHT + FLUSH *
	if(isStraight && isFlush) {
		strmid(playerInfo[playerid][pokerString], "Straight flush", 0, strlen("Straight flush"), 255);
		return 900 + pokerArray[0] + pokerArray[1];
	}

	// 8) POKER_RESULT_FOUR_KIND - All four cards of the same rank. * FOUR KIND *
	if(isFour) {
		strmid(playerInfo[playerid][pokerString], "Four of a kind", 0, strlen("Four od a kind"), 255);
		return 800 + pokerArray[0] + pokerArray[1];
	}

	// 7) POKER_RESULT_FULL_HOUSE - Three of a kind combined with a pair. * THREE KIND + PAIR *
	if(isThree && isTwoPair) {
		strmid(playerInfo[playerid][pokerString], "Hull house", 0, strlen("Full house"), 255);
		return 700 + pokerArray[0] + pokerArray[1];
	}

	// 6) POKER_RESULT_FLUSH - Any five cards of the same suit, no sequence. * FLUSH *
	if(isFlush) {
		strmid(playerInfo[playerid][pokerString], "Flush", 0, strlen("Flush"), 255);
		return 600 + pokerArray[0] + pokerArray[1];
	}

	// 5) POKER_RESULT_STRAIGHT - Five cards in sequence, but not in the same suit. * STRAIGHT *
	if(isStraight) {
		strmid(playerInfo[playerid][pokerString], "Straight", 0, strlen("Straight"), 255);
		return 500 + pokerArray[0] + pokerArray[1];
	}

	// 4) POKER_RESULT_THREE_KIND - Three cards of the same rank. * THREE KIND *
	if(isThree) {
		strmid(playerInfo[playerid][pokerString], "Three of a kind", 0, strlen("Three of a kind"), 255);
		return 400 + pokerArray[0] + pokerArray[1];
	}

	// 3) POKER_RESULT_TWO_PAIR - Two seperate pair. * TWO PAIR *
	if(isTwoPair) {
		strmid(playerInfo[playerid][pokerString], "Two pair", 0, strlen("Two pair"), 255);
		return 300 + pokerArray[0] + pokerArray[1];
	}

	// 2) POKER_RESULT_PAIR - Two cards of the same rank. * PAIR *
	if(isPair) {
		strmid(playerInfo[playerid][pokerString], "Pair", 0, strlen("Pair"), 255);
		return 200 + pokerArray[0] + pokerArray[1];
	}

	// 1) POKER_RESULT_HIGH_CARD - Highest card.
	strmid(playerInfo[playerid][pokerString], "High card", 0, strlen("High card"), 255);

	return pokerArray[0] + pokerArray[1];
}







stock GetBiggestBet(playerid, tableid)
{
	new biggest = 0;
	
    for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		new igrac = tableInfo[tableid][playerID][i];
		if(igrac != INVALID_PLAYER_ID && igrac != playerid)
		{
			if(biggest < GetPVarInt(igrac, "chips"))
			{
			    biggest = GetPVarInt(igrac, "chips");
			}
		}
	}
	printf("biggest %d %d", biggest, playerid);
	if(biggest > GetPVarInt(playerid, "chips")) biggest = GetPVarInt(playerid, "chips");
	printf("biggest2 %d", biggest);
	return biggest;
}

stock GetLowestBet(tableid)
{
	new lowest = tableInfo[tableid][startBet];
	
 	for(new i=0;i<MAX_POKER_PLAYERS;i++)
	{
		new igrac = tableInfo[tableid][playerID][i];
		if(igrac != INVALID_PLAYER_ID)
		{
			if(lowest < tableInfo[tableid][called][i])
			{
			    lowest = tableInfo[tableid][called][i];
			}
		}
	}
	
	return lowest+1;
}
	
	
	
/* DEBUG

	new PlayerText:Debug[2];
	SetTimer("UpdateDebug", 1000, 1);
	LoadDebug(playerid);
	DestroyDebug(playerid);
	
LoadDebug(playerid)
{
    Debug[0] = CreatePlayerTextDraw(playerid,7,250,"_");
	PlayerTextDrawLetterSize(playerid,Debug[0],0.249999,0.799999);
	PlayerTextDrawAlignment(playerid,Debug[0],0);
	PlayerTextDrawBackgroundColor(playerid,Debug[0],0x000000FF);
	PlayerTextDrawFont(playerid,Debug[0],1);
	PlayerTextDrawUseBox(playerid,Debug[0],1);
	PlayerTextDrawBoxColor(playerid,Debug[0],0x000000FF);
	PlayerTextDrawTextSize(playerid,Debug[0],107.000000,208.000000);
	PlayerTextDrawSetOutline(playerid,Debug[0],0);
	PlayerTextDrawSetProportional(playerid,Debug[0],1);
	PlayerTextDrawSetShadow(playerid,Debug[0],1);

	Debug[1] = CreatePlayerTextDraw(playerid,530,250,"_");
	PlayerTextDrawLetterSize(playerid,Debug[1],0.249999,0.799999);
	PlayerTextDrawAlignment(playerid,Debug[1],0);
	PlayerTextDrawBackgroundColor(playerid,Debug[1],0x000000FF);
	PlayerTextDrawFont(playerid,Debug[1],1);
	PlayerTextDrawUseBox(playerid,Debug[1],1);
	PlayerTextDrawBoxColor(playerid,Debug[1],0x000000FF);
	PlayerTextDrawTextSize(playerid,Debug[1],630.000000,208.000000);
	PlayerTextDrawSetOutline(playerid,Debug[1],0);
	PlayerTextDrawSetProportional(playerid,Debug[1],1);
	PlayerTextDrawSetShadow(playerid,Debug[1],1);

	PlayerTextDrawShow(playerid, Debug[0]);
	PlayerTextDrawShow(playerid, Debug[1]);
}

DestroyDebug(playerid)
{
    PlayerTextDrawDestroy(playerid, Debug[0]);
    PlayerTextDrawDestroy(playerid, Debug[1]);
}

private UpdateDebug()
{

	for(new playerid=0;playerid<MAX_PLAYERS;playerid++)
	{

        if(playerInfo[playerid][pokerState] == POKER_STATE_INVALID)
		{
			continue;
		}

	    new str[1024];
		new tableid = playerInfo[playerid][pokerTable];
		new slotid = playerInfo[playerid][pokerSlot];

		// Table debug
		format(str, sizeof(str), "tableInfo~n~~n~startBet: %d~n~minChip: %d~n~maxChip: %d~n~pot: %d~n~gameState: %d~n~startSlot: %d~n~pokerDeck:~n~%d,%d,%d,%d,%d~n~pokerDeck:~n~%d %d, %d %d, %d %d~n~pokerDeck:~n~%d %d, %d %d, %d %d~n~player: ID %d CLD %d~n~player: ID %d CLD %d~n~player: ID %d CLD %d~n~player: ID %d CLD %d~n~player: ID %d CLD %d~n~player: ID %d CLD %d~n~activeSlot: %d~n~timeout: %d",
		tableInfo[tableid][startBet],
		tableInfo[tableid][minChip],
		tableInfo[tableid][maxChip],
		tableInfo[tableid][pot],
		tableInfo[tableid][gameState],
		tableInfo[tableid][startSlot],
		tableInfo[tableid][pokerDeck][0],
		tableInfo[tableid][pokerDeck][1],
		tableInfo[tableid][pokerDeck][2],
		tableInfo[tableid][pokerDeck][3],
		tableInfo[tableid][pokerDeck][4],
		tableInfo[tableid][pokerDeck][6],
		tableInfo[tableid][pokerDeck][7],
		tableInfo[tableid][pokerDeck][8],
		tableInfo[tableid][pokerDeck][9],
		tableInfo[tableid][pokerDeck][10],
		tableInfo[tableid][pokerDeck][11],
		tableInfo[tableid][pokerDeck][12],
		tableInfo[tableid][pokerDeck][13],
		tableInfo[tableid][pokerDeck][14],
		tableInfo[tableid][pokerDeck][15],
		tableInfo[tableid][pokerDeck][16],
		tableInfo[tableid][pokerDeck][17],
		tableInfo[tableid][playerID][0],
		tableInfo[tableid][called][0],
		tableInfo[tableid][playerID][1],
		tableInfo[tableid][called][1],
		tableInfo[tableid][playerID][2],
		tableInfo[tableid][called][2],
		tableInfo[tableid][playerID][3],
		tableInfo[tableid][called][3],
		tableInfo[tableid][playerID][4],
		tableInfo[tableid][called][4],
		tableInfo[tableid][playerID][5],
		tableInfo[tableid][called][5],
	    tableInfo[tableid][activeSlot],
	    tableInfo[tableid][timeout]);

	    PlayerTextDrawSetString(playerid, Debug[0], str);

		// Player debug

		new checkedx = 0;
		if(tableInfo[tableid][checked][slotid]) checkedx = 1;

		format(str, sizeof(str), "playerInfo~n~~n~actorID: %d~n~pokerState: %d~n~pokerTable: %d~n~pokerSlot: %d~n~pokerCards: %d %d~n~checked: %d~n~pokerPoints: %d~n~pokerString: %s",

		playerInfo[playerid][actorID],
		playerInfo[playerid][pokerState],
		playerInfo[playerid][pokerTable],
		playerInfo[playerid][pokerSlot],
		playerInfo[playerid][pokerCards][0],
		playerInfo[playerid][pokerCards][1],
		checkedx,
		playerInfo[playerid][pokerPoints],
		playerInfo[playerid][pokerString]);

		PlayerTextDrawSetString(playerid, Debug[1], str);

	}
	return 1;
}

*/
