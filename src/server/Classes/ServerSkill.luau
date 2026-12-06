local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Skill = require(ReplicatedStorage.Shared.Skill)
local Remotes = ReplicatedStorage.Remotes

local ServerSkill = {}
ServerSkill.__index = ServerSkill

export type ServerSkill = typeof(setmetatable({}::{
	Name: string,
	Remotes: Folder,
}, ServerSkill))

function ServerSkill.new(name: string) : ServerSkill
	local self = setmetatable({}, ServerSkill) :: ServerSkill

	self.Name = name
	local folder = Instance.new("Folder")
	folder.Name = name
	folder.Parent = Remotes
	self.Remotes = folder

	return self
end

function ServerSkill.DeclareRemote(self: ServerSkill, name: Skill.RemoteNames, connection:(plr: Player)->()?)
	local remote = Instance.new("RemoteEvent")
	remote.Parent = self.Remotes
	remote.Name = name

	if not connection then return end

	remote.OnServerEvent:Connect(connection)
end

return ServerSkill