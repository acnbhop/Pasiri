Msg("Initiating Onslaught\n");

DirectorOptions <-
{
	// This turns off tanks and witches.
	ProhibitBosses = true

	MobSpawnMinTime = 1
	MobSpawnMaxTime = 1
	MobMinSize = 5
	MobMaxSize = 8
	MobMaxPending = 30
	SustainPeakMinTime = 5
	SustainPeakMaxTime = 10
	IntensityRelaxThreshold = 0.99
	RelaxMinInterval = 5
	RelaxMaxInterval = 15
	RelaxMaxFlowTravel = 500
	BoomerLimit = 0
	HunterLimit = 2
	SmokerLimit = 2
	ChargerLimit = 1
	SpitterLimit = 1
	JockeyLimit = 1
	SpecialRespawnInterval = 10
	PreferredMobDirection = SPAWN_ABOVE_SURVIVORS
}


Director.ResetMobTimer()
Director.PlayMegaMobWarningSounds()