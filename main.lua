if shared.moonlight_loaded then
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
loadstring(request({
	Url = "https://luaprot.net/api/v3/scripts/32347546090634330752?k=" .. lp_key,
}).Body)()
return true
