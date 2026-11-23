if shared.moonlight_loaded then
	return false
end
local sdk = loadstring(game:HttpGet("https://sdk.luaprot.net"))()
sdk.scriptId = "32347546090634330752"
local result = sdk:checkKey(lp_key)
if result.status ~= "VALID" then
	messagebox(result.message, "Moonlight", 0x00000030 + 0x00010000)
	return false
end
shared.moonlight_loaded = true
if not game:IsLoaded() then
	game.Loaded:Wait()
end
local connection
connection = game:GetService("Players").LocalPlayer.OnTeleport:Connect(function(teleportState, placeId)
	if teleportState == Enum.TeleportState.InProgress and placeId == game.PlaceId then
		connection:Disconnect()
		queue_on_teleport(
			string.format(
				"lp_key='%s'loadstring(game:HttpGet('https://raw.githubusercontent.com/andrewdarkyywastaken/moon/light/main.lua'))()",
				lp_key
			)
		)
	end
end)
loadstring(game:HttpGet("https://luaprot.net/api/v3/loaders/get/32347546090634330752"))()
return true
