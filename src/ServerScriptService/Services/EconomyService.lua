local EconomyService = {}
local services

function EconomyService.Init(allServices)
	services = allServices
end

local function getProfile(player)
	return services.DataService.GetProfile(player)
end

function EconomyService.AddCash(player, amount, reason)
	if type(amount) ~= "number" or amount <= 0 or amount > 1000000 then
		return false, "Invalid amount"
	end
	local profile = getProfile(player)
	if not profile then
		return false, "Profile not loaded"
	end
	profile.Cash += math.floor(amount)
	return true
end

function EconomyService.SpendCash(player, amount, reason)
	if type(amount) ~= "number" or amount <= 0 then
		return false, "Invalid amount"
	end
	local profile = getProfile(player)
	if not profile then
		return false, "Profile not loaded"
	end
	amount = math.floor(amount)
	if profile.Cash < amount then
		return false, "Not enough cash"
	end
	profile.Cash -= amount
	return true
end

function EconomyService.Deposit(player, amount)
	local profile = getProfile(player)
	if not profile or type(amount) ~= "number" or amount <= 0 then
		return false
	end
	amount = math.floor(amount)
	if profile.Cash < amount then
		return false
	end
	profile.Cash -= amount
	profile.BankBalance += amount
	return true
end

function EconomyService.Withdraw(player, amount)
	local profile = getProfile(player)
	if not profile or type(amount) ~= "number" or amount <= 0 then
		return false
	end
	amount = math.floor(amount)
	if profile.BankBalance < amount then
		return false
	end
	profile.BankBalance -= amount
	profile.Cash += amount
	return true
end

return EconomyService
