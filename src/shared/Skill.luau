local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Signal = require(ReplicatedStorage.Packages.Signal)
local Remotes = ReplicatedStorage.Remotes

local Skill = {}
Skill.__index = Skill

export type RemoteNames = "Activate" | "Deactivate" | string

export type Skill = typeof(setmetatable({}::{
	Remotes: Folder,
	Keybind: string,
	Name: string,
	OnActivate: Signal.Signal<>,
	OnDeactivate: Signal.Signal<>
}, Skill))

function Skill.new(name: string, keybind: string) : Skill
	local self = setmetatable({}, Skill) :: Skill

	self.Name = name
	self.Remotes = Remotes[name]
	self.Keybind = keybind
	self.OnActivate = Signal.new()
	self.OnDeactivate = Signal.new()

	return self
end

function Skill.FireServer(self: Skill, name: RemoteNames, ...:any)
	const remote = self.Remotes:FindFirstChild(name) :: RemoteEvent
	assert(remote, `The remote {name} does not exist`)

	remote:FireServer(...)
end

function Skill.Activate(self: Skill)
	self.OnActivate:Fire()
end

function Skill.Deactivate(self: Skill)
	self.OnDeactivate:Fire()
end

return Skill