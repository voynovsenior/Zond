local VehicleConfig = {
	STARTER_PICKUP = {
		DisplayName = "Старый пикап",
		Category = "Pickup",
		AcquireMethod = "Starter",
		Price = 0,
	},
	STANDARD_JET = {
		DisplayName = "Личный реактивный самолёт",
		Category = "Aircraft",
		AcquireMethod = "InGame",
		Price = 0, -- Balance value to be set during economy design.
	},
	PREMIUM_JET = {
		DisplayName = "Премиальный реактивный самолёт",
		Category = "Aircraft",
		AcquireMethod = "Robux",
		Price = 0, -- Configure a Developer Product or Pass ID later.
	},
	DIABLO_CLASSIC = {
		DisplayName = "DIABLO CLASSIC",
		Category = "Supercar",
		AcquireMethod = "WorldEvent",
		Price = 0,
	},
	AUREON_F01 = {
		DisplayName = "AUREON F-01",
		Category = "Prototype",
		AcquireMethod = "WorldDiscovery",
		Price = 0,
	},
}

return VehicleConfig
