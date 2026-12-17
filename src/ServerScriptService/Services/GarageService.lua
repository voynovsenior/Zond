local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameConfig = require(ReplicatedStorage.Shared.Config.GameConfig)
local VehicleConfig = require(ReplicatedStorage.Shared.Config.VehicleConfig)

local GarageService = {}
local services

function GarageService.Init(allServices, remotes)
	services = allServices
	local request = Instance.new("RemoteFunction")
	request.Name = "RequestGarageData"
	request.Parent = remotes
	request.OnServerInvoke = function(player)
		local profile = services.DataService.GetProfile(player)
		if not profile then return nil end
		return {
			OwnedVehicles = profile.OwnedVehicles,
			StartingSlots = GameConfig.StartingGarageSlots,
			VehicleCatalog = VehicleConfig,
		}
	end
end

function GarageService.OwnsVehicle(player, vehicleId)
	local profile = services.DataService.GetProfile(player)
	if not profile then return false end
	return table.find(profile.OwnedVehicles, vehicleId) ~= nil
end

function GarageService.AddOwnedVehicle(player, vehicleId)
	if not VehicleConfig[vehicleId] then
		return false, "Unknown vehicle"
	end
	local profile = services.DataService.GetProfile(player)
	if not profile then return false, "Profile not loaded" end
	if table.find(profile.OwnedVehicles, vehicleId) then
		return false, "Already owned"
	end
	table.insert(profile.OwnedVehicles, vehicleId)
	return true
end

return GarageService
