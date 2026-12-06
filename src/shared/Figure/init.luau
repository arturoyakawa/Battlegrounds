local Skill = require(script.Parent.Skill)
local Figure = {}
Figure.__index = Figure

export type Moveset = {
	Skill.Skill
}

export type Kit = {
	Base: Moveset,
	Awakening: Moveset?,
	[string]: Moveset?
}

export type Figure = typeof(setmetatable({}::{
	Name: string,
	Kit: Kit
}, Figure))

function Figure.new(name: string, kit: Kit?) : Figure
	local self = setmetatable({}, Figure) :: Figure

	self.Name = name
	self.Kit = kit

	return self
end

function Figure.Get(name: string) : Figure
	local module = script:FindFirstChild(name) or error(`The character {name} does not exist`)
	local char : Figure = require(module)
	return char
end

function Figure.SetKit(self: Figure, kit: Kit)
	self.Kit = kit
end

function Figure.ApplyMoveset(self: Figure, movesetName: string)
	
end

return Figure