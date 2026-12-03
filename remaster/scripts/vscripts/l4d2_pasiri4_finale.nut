

Msg("----------------------FINALE SCRIPT------------------\n")
//-----------------------------------------------------
PANIC <- 0
TANK <- 1
DELAY <- 2
ONSLAUGHT <- 3
//-----------------------------------------------------

SharedOptions <-
{
 	A_CustomFinale1 = PANIC
	A_CustomFinaleValue1 = 1

	A_CustomFinale2 = DELAY
	A_CustomFinaleValue2 = 20

	A_CustomFinale3 = PANIC
	A_CustomFinaleValue3 = 1
        
	A_CustomFinale4 = DELAY
	A_CustomFinaleValue4 = 15
	
 	A_CustomFinale5 = PANIC
	A_CustomFinaleValue5 = 1

	A_CustomFinale6 = DELAY
	A_CustomFinaleValue6 = 20

	A_CustomFinale7 = TANK
	A_CustomFinaleValue7 = 1
        
	A_CustomFinale8 = DELAY
	A_CustomFinaleValue8 = 15
	
 	A_CustomFinale9 = PANIC
	A_CustomFinaleValue9 = 1

	A_CustomFinale10 = DELAY
	A_CustomFinaleValue10 = 20

	A_CustomFinale11 = PANIC
	A_CustomFinaleValue11 = 1
        
	A_CustomFinale12 = DELAY
	A_CustomFinaleValue12 = 15
	
 	A_CustomFinale13 = PANIC
	A_CustomFinaleValue13 = 1

	A_CustomFinale14 = DELAY
	A_CustomFinaleValue14 = 20

	A_CustomFinale15 = TANK
	A_CustomFinaleValue15 = 1
        
	A_CustomFinale16 = DELAY
	A_CustomFinaleValue16 = 15
		
 	A_CustomFinale17 = PANIC
	A_CustomFinaleValue17 = 1

	A_CustomFinale18 = DELAY
	A_CustomFinaleValue18 = 20

	A_CustomFinale19 = PANIC
	A_CustomFinaleValue19 = 1
        
	A_CustomFinale20 = DELAY
	A_CustomFinaleValue20 = 15
		
 	A_CustomFinale21 = PANIC
	A_CustomFinaleValue21 = 1

	A_CustomFinale22 = DELAY
	A_CustomFinaleValue22 = 20

	A_CustomFinale23 = TANK
	A_CustomFinaleValue23 = 1
    
	A_CustomFinale24 = DELAY
	A_CustomFinaleValue24 = 15
		
 	A_CustomFinale25 = PANIC
	A_CustomFinaleValue25 = 1

	A_CustomFinale26 = DELAY
	A_CustomFinaleValue26 = 20

	A_CustomFinale27 = PANIC
	A_CustomFinaleValue27 = 1
        
	A_CustomFinale28 = DELAY
	A_CustomFinaleValue28 = 15
		
 	A_CustomFinale29 = PANIC
	A_CustomFinaleValue29 = 1

	A_CustomFinale30 = DELAY
	A_CustomFinaleValue30 = 20

	A_CustomFinale31 = TANK
	A_CustomFinaleValue31 = 1
        
	A_CustomFinale32 = DELAY
	A_CustomFinaleValue32 = 15
		
 	A_CustomFinale33 = PANIC
	A_CustomFinaleValue33 = 1

	A_CustomFinale34 = DELAY
	A_CustomFinaleValue34 = 20

	A_CustomFinale35 = PANIC
	A_CustomFinaleValue35 = 1
        
	A_CustomFinale36 = DELAY
	A_CustomFinaleValue36 = 15
		
 	A_CustomFinale37 = PANIC
	A_CustomFinaleValue37 = 1

	A_CustomFinale38 = DELAY
	A_CustomFinaleValue38 = 20

	A_CustomFinale39 = TANK
	A_CustomFinaleValue39 = 1
        
	A_CustomFinale40 = DELAY
	A_CustomFinaleValue40 = 15
		
 	A_CustomFinale41 = PANIC
	A_CustomFinaleValue41 = 1

	A_CustomFinale42 = DELAY
	A_CustomFinaleValue42 = 20

	A_CustomFinale43 = PANIC
	A_CustomFinaleValue43 = 1
        
	A_CustomFinale44 = DELAY
	A_CustomFinaleValue44 = 15
		
 	A_CustomFinale45 = PANIC
	A_CustomFinaleValue45 = 1

	A_CustomFinale46 = DELAY
	A_CustomFinaleValue46 = 20

	A_CustomFinale47 = TANK
	A_CustomFinaleValue47 = 3
        
	//-----------------------------------------------------

	PreferredMobDirection = SPAWN_LARGE_VOLUME
	PreferredSpecialDirection = SPAWN_LARGE_VOLUME
        
//	BoomerLimit = 0
//	SmokerLimit = 2
//	HunterLimit = 1
//	SpitterLimit = 1
//	JockeyLimit = 0
//	ChargerLimit = 1

	ProhibitBosses = true
	ZombieSpawnRange = 3000
	MobRechargeRate = 0.5
	HordeEscapeCommonLimit = 15
	BileMobSize = 15
	
	MusicDynamicMobSpawnSize = 8
	MusicDynamicMobStopSize = 2
	MusicDynamicMobScanStopSize = 1
} 

PanicOptions <-
{

	MegaMobSize = 0 // randomized in OnBeginCustomFinaleStage
	MegaMobMinSize = 20
	MegaMobMaxSize = 40
	MaxSpecials = 5
	BoomerLimit = 1
	SmokerLimit = 2
	HunterLimit = 2
	SpitterLimit = 1
	JockeyLimit = 1
	ChargerLimit = 1
	CommonLimit = 25
	
	SpecialRespawnInterval = 30
}

TankOptions <-
{
	ShouldAllowMobsWithTank = true
	ShouldAllowSpecialsWithTank = true

	MobSpawnMinTime = 10
	MobSpawnMaxTime = 20
	MobMinSize = 3
	MobMaxSize = 5

	CommonLimit = 7
	
	SpecialRespawnInterval = 60
}

DirectorOptions <- clone SharedOptions
{
}

//-----------------------------------------------------------------------------

function AddTableToTable( dest, src )
{
	foreach( key, val in src )
	{
		dest[key] <- val
	}
}

//-----------------------------------------------------------------------------

function OnBeginCustomFinaleStage( num, type )
{
	if ( developer() > 0 )
	{
		printl("========================================================");
		printl( "Beginning custom finale stage " + num + " of type " + type );
	}

	local waveOptions = null
	if ( num == 1 )
	{
		waveOptions = InitialPanicOptions
	}
	else if ( type == PANIC )
	{
		waveOptions = PanicOptions
		if ( "MegaMobMinSize" in PanicOptions )
		{
			waveOptions.MegaMobSize <- RandomInt( PanicOptions.MegaMobMinSize, MegaMobMaxSize )
		}
	}
	else if ( type == TANK )
	{
		waveOptions = TankOptions
	}
	
	//---------------------------------

	MapScript.DirectorOptions.clear()

	AddTableToTable( MapScript.DirectorOptions, SharedOptions );

	if ( waveOptions != null )
	{
		AddTableToTable( MapScript.DirectorOptions, waveOptions );
	}

	//---------------------------------

	if ( developer() > 0 )
	{
		Msg( "\n*****\nMapScript.DirectorOptions:\n" );
		foreach( key, value in MapScript.DirectorOptions )
		{
			Msg( "    " + key + " = " + value + "\n" );
		}

		if ( LocalScript.rawin( "DirectorOptions" ) )
		{
			Msg( "\n*****\nLocalScript.DirectorOptions:\n" );
			foreach( key, value in LocalScript.DirectorOptions )
			{
				Msg( "    " + key + " = " + value + "\n" );
			}
		}
		printl("========================================================");
	}
}


//-----------------------------------------------------

if ( Director.GetGameMode() == "coop" )
{
}
else if ( Director.GetGameMode() == "versus" )
{
	SharedOptions.ProhibitBosses = false
}

