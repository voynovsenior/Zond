local ChestService = {}
local services

local CHEST_REWARDS = {
	HIGHLAND_BANK_ROOFTOP = {
		Cash = 5000,
		ItemId = "LEGENDARY_SNIPER",
		ClueId = "MOUNTAIN_CHURCH_BARN",
	},
}

function ChestService.Init(allServices)
	services = allServices
end

function ChestService.OpenChest(player, chestId)
	local reward = CHEST_REWARDS[chestId]
	local profile = services.DataService.GetProfile(player)
	if not reward or not profile then
		return false, "Invalid chest or profile"
	end
	if profile.OpenedChests[chestId] then
		return false, "Already opened"
	end

	profile.OpenedChests[chestId] = true
	profile.Cash += reward.Cash
	if reward.ItemId then
		table.insert(profile.Inventory, reward.ItemId)
	end
	if reward.ClueId then
		table.insert(profile.DiscoveredSecrets, reward.ClueId)
	end
	return true, reward
end

return ChestService
