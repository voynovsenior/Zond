local MarketplaceService = game:GetService("MarketplaceService")

local PremiumService = {}
local services

-- Replace placeholder IDs with real Roblox Pass / Product IDs before publishing.
local PREMIUM_IDS = {
	ExtraVehicleSlotsPass = 0,
	PremiumJetPass = 0,
	ArmedHelicopterPass = 0,
}

function PremiumService.Init(allServices)
	services = allServices
end

function PremiumService.GetConfiguredIds()
	return PREMIUM_IDS
end

function PremiumService.RefreshPassOwnership(player)
	local profile = services.DataService.GetProfile(player)
	if not profile then return end

	for entitlement, passId in pairs(PREMIUM_IDS) do
		if passId > 0 then
			local success, owns = pcall(function()
				return MarketplaceService:UserOwnsGamePassAsync(player.UserId, passId)
			end)
			if success and owns then
				profile.PremiumEntitlements[entitlement] = true
			end
		end
	end
end

return PremiumService
