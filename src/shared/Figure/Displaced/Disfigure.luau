local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Skill = require(ReplicatedStorage.Shared.Skill)

local Disfigure = Skill.new("Disfigure", Enum.KeyCode.One)

Disfigure.OnActivate:Connect(function()
	print("hello! its me disfigured")

	Disfigure:FireServer("Activate")
end)

return Disfigure