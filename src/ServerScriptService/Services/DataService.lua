local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.Config.GameConfig)
local store = DataStoreService:GetDataStore(GameConfig.DataStoreName)

local DataService = {}
local profiles = {}

local function makeDefaultProfile()
	return {
		Version = 1,
		Cash = GameConfig.StartingCash,
		BankBalance = GameConfig.StartingBankBalance,
		OwnedVehicles = { GameConfig.StartingVehicleId },
		Properties = {},
		Inventory = {},
		OpenedChests = {},
		DiscoveredSecrets = {},
		PremiumEntitlements = {},
		ActivePropertyId = "STARTER_GARAGE",
	}
end

function DataService.Init()
end

function DataService.GetProfile(player)
	return profiles[player]
end

function DataService.OnPlayerAdded(player)
	local key = "player_" .. player.UserId
	local success, data = pcall(function()
		return store:GetAsync(key)
	end)

	if success and type(data) == "table" then
		profiles[player] = data
	else
		profiles[player] = makeDefaultProfile()
		if not success then
			warn("[AUREON] Data load failed for", player.UserId, data)
		end
	end
end

function DataService.SavePlayer(player)
	local profile = profiles[player]
	if not profile then
		return false
	end

	local key = "player_" .. player.UserId
	local success, err = pcall(function()
		store:UpdateAsync(key, function()
			return profile
		end)
	end)

	if not success then
		warn("[AUREON] Data save failed for", player.UserId, err)
	end
	return success
end

function DataService.OnPlayerRemoving(player)
	DataService.SavePlayer(player)
	profiles[player] = nil
end

function DataService.Shutdown()
	for _, player in ipairs(Players:GetPlayers()) do
		DataService.SavePlayer(player)
	end
end

return DataService
