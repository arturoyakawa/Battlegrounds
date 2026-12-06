local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remotes = ReplicatedStorage.Remotes

local ServerSkill = {}
ServerSkill.__index = ServerSkill

export type ServerSkill = typeof(setmetatable({}::{
	Name: string
}, ServerSkill))

function ServerSkill.new(name: string) : ServerSkill
	local self = setmetatable({}, ServerSkill) :: ServerSkill

	self.Name = name

	return self
end

function ServerSkill.DeclareRemote(self: ServerSkill, name: "OnActivate" |  string, callback:(plr: Player, ...any))
	
end

return ServerSkill