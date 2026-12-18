local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Skill = require(ReplicatedStorage.Shared.Skill)

local Disfigure = Skill.new("Disfigure", "One")

Disfigure.OnActivate:Connect(function()
	Disfigure:FireServer("Activate")
end)

return Disfigure