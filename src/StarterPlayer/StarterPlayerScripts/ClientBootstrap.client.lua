local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remotes = ReplicatedStorage:WaitForChild("AUREON_Remotes")
local requestGarageData = remotes:WaitForChild("RequestGarageData")

local success, garageData = pcall(function()
	return requestGarageData:InvokeServer()
end)

if success and garageData then
	print("[AUREON] Garage data received. Owned vehicles:", #garageData.OwnedVehicles)
else
	warn("[AUREON] Garage data is not available yet.")
end

print("[AUREON] Client foundation loaded.")
