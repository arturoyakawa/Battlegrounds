local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Skill = require(ReplicatedStorage.Shared.Skill)
local Figure = require(script.Parent)

local Hiro = Figure.new("Hiro")

Hiro:SetKit({
	Base = {
		Skill.new("Disfigure", Enum.KeyCode.One)
	}
})

return Hiro