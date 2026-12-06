local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remotes = ReplicatedStorage.Remotes

local Skill = {}
Skill.__index = Skill

export type RemoteNames = "OnActivate" | "OnDeactivate" | string

export type Skill = typeof(setmetatable({}::{
	Remotes: Folder,
	Keybind: Enum.KeyCode,
	Name: string
}, Skill))

function Skill.new(name: string, keybind: Enum.KeyCode) : Skill
	local self = setmetatable({}, Skill) :: Skill

	self.Name = name
	self.Remotes = Remotes[name]
	self.Keybind = keybind

	return self
end

function Skill.FireServer(self: Skill, name: RemoteNames, ...:any)
	const remote : RemoteEvent = self.Remotes:FindFirstChild(name)
	assert(remote, `The remote {name} does not exist`)

	remote:FireServer(...)
end

return Skill