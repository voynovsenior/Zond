local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local servicesFolder = script.Parent:WaitForChild("Services")
local serviceNames = {
	"DataService",
	"EconomyService",
	"GarageService",
	"PropertyService",
	"PremiumService",
	"ChestService",
}

local shared = ReplicatedStorage:WaitForChild("Shared")
local config = shared:WaitForChild("Config")
local GameConfig = require(config:WaitForChild("GameConfig"))

local remotes = ReplicatedStorage:FindFirstChild("AUREON_Remotes")
if not remotes then
	remotes = Instance.new("Folder")
	remotes.Name = "AUREON_Remotes"
	remotes.Parent = ReplicatedStorage
end

local services = {}
for _, serviceName in ipairs(serviceNames) do
	local moduleScript = servicesFolder:WaitForChild(serviceName)
	services[serviceName] = require(moduleScript)
end

for _, service in pairs(services) do
	if type(service.Init) == "function" then
		service.Init(services, remotes, GameConfig)
	end
end

Players.PlayerAdded:Connect(function(player)
	for _, service in pairs(services) do
		if type(service.OnPlayerAdded) == "function" then
			service.OnPlayerAdded(player)
		end
	end
end)

Players.PlayerRemoving:Connect(function(player)
	for _, service in pairs(services) do
		if type(service.OnPlayerRemoving) == "function" then
			service.OnPlayerRemoving(player)
		end
	end
end)

game:BindToClose(function()
	for _, service in pairs(services) do
		if type(service.Shutdown) == "function" then
			service.Shutdown()
		end
	end
end)

print(("[AUREON] Server foundation started. DataStore: %s"):format(GameConfig.DataStoreName))
