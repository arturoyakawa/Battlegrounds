local Skill = require(script.Parent.Skill)
local MouseCombo = {}
MouseCombo.__index = MouseCombo
setmetatable(MouseCombo, Skill)

export type MouseCombo = typeof(setmetatable({}::{
	Current: number,
	Length: number,
}, MouseCombo)) & Skill.Skill

function MouseCombo.new(name: string, chainLength: number) : MouseCombo
	local self = setmetatable(Skill.new(name, "M1") :: any, MouseCombo) :: MouseCombo

	self.Length = chainLength
	self.Current = 0

	return self
end

function MouseCombo.Chain(self: MouseCombo, combo: number, animation: Animation)
	
end

function MouseCombo.Activate(self: MouseCombo)
	self.OnActivate:Fire()
end
