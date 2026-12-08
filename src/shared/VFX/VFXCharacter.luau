--==============================================================
-- // SERVICES
--==============================================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--==============================================================
-- // MODULE REFERENCES
--==============================================================

local Janitor = require(ReplicatedStorage.Packages.Janitor)
local Signal = require(ReplicatedStorage.Packages.Signal)
local Types = require(ReplicatedStorage.Shared.Types)

--==============================================================
-- // INSTANCE REFERENCES
--==============================================================


--==============================================================

local Profiles : {VFXCharacter} = {}

--==============================================================

local VFXCharacter = {}
VFXCharacter.__index = VFXCharacter

export type VFXCharacter = typeof(setmetatable({}::{
	Player: Player,
	Character: Types.Character,
	ListeningTracks: {},
	CharacterAdded: Signal.Signal<>,
	_janitor: Janitor.Janitor
}, VFXCharacter))

function VFXCharacter.new(plr: Player) : VFXCharacter
	local self = setmetatable({}, VFXCharacter) :: VFXCharacter

	self.Player = plr

	self._janitor = Janitor.new()

	Profiles[plr] = self

	self:UpdateCharacter(plr)

	return self
end

function VFXCharacter.UpdateCharacter(self: VFXCharacter, plr: Player)
	local char = plr.Character :: Types.Character

	self._janitor:Cleanup()

	self.CharacterAdded = self._janitor:Add(Signal.new(), "DisconnectAll")
	
	self._janitor:Add(plr.CharacterAdded:Connect(function(char: Types.Character)
		self:UpdateCharacter(plr)
	end))
end

function VFXCharacter.ObserveTrack(self: VFXCharacter, name: string, callback:()->())
	self.ListeningTracks[name] = callback
end

function VFXCharacter.Destroy(self: VFXCharacter)
	self._janitor:Destroy()
end

Players.PlayerRemoving:Connect(function(plr: Player, a1: Enum.PlayerExitReason)
	Profiles[plr]:Destroy()
	Profiles[plr] = nil
end)

return VFXCharacter