local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PropertyConfig = require(ReplicatedStorage.Shared.Config.PropertyConfig)

local PropertyService = {}
local services

function PropertyService.Init(allServices)
	services = allServices
end

function PropertyService.OwnsProperty(player, propertyId)
	local profile = services.DataService.GetProfile(player)
	return profile ~= nil and profile.Properties[propertyId] == true
end

function PropertyService.GetVehicleCapacity(player)
	local profile = services.DataService.GetProfile(player)
	if not profile then return 2 end
	local capacity = 2
	for propertyId, owned in pairs(profile.Properties) do
		if owned and PropertyConfig[propertyId] then
			capacity += PropertyConfig[propertyId].VehicleSlots or 0
		end
	end
	return capacity
end

function PropertyService.GrantProperty(player, propertyId)
	local property = PropertyConfig[propertyId]
	local profile = services.DataService.GetProfile(player)
	if not property or not profile then
		return false, "Invalid property or profile"
	end
	profile.Properties[propertyId] = true
	return true
end

return PropertyService
