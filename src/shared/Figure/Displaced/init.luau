local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Disfigure = require(script.Disfigure)
local Skill = require(ReplicatedStorage.Shared.Skill)
local Figure = require(script.Parent)

local Hiro = Figure.new("Hiro")

Hiro:SetKit({
	Base = {
		Disfigure
	}
})

return Hiro