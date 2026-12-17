local GameConfig = {}

GameConfig.GameName = "AUREON ISLAND"
GameConfig.DataStoreName = "AUREON_PlayerData_v1"
GameConfig.StartingCash = 2500
GameConfig.StartingBankBalance = 0
GameConfig.StartingGarageSlots = 2
GameConfig.StartingVehicleId = "STARTER_PICKUP"

GameConfig.Banks = {
	"FORTUN_BEACH_BANK",
	"AUREON_CENTRAL_BANK",
	"HIGHLAND_BANK",
}

GameConfig.Districts = {
	"Aureon Central",
	"Fortun Beach",
	"Coastline",
	"Yacht Club",
	"Industrial Port",
	"Highlands",
	"Mountain Hills",
	"Mountain Village",
}

GameConfig.Economy = {
	MinimumTransaction = 1,
	MaximumSingleTransaction = 1000000,
}

return GameConfig
