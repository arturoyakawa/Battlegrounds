local ServerScriptService = game:GetService("ServerScriptService")
local ServerSkill = require(ServerScriptService.Classes.ServerSkill)

local Disfigure = ServerSkill.new("Disfigure")

Disfigure:DeclareRemote("Activate", function(plr: Player)
	print("got server")
end)