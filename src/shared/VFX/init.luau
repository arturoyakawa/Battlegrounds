--==============================================================
-- // SERVICES
--==============================================================

local ReplicatedStorage = game:GetService("ReplicatedStorage")

--==============================================================
-- // MODULE REFERENCES
--==============================================================

local Janitor = require(ReplicatedStorage.Packages.Janitor)
local Types = require(script.Parent.Types)

--==============================================================

local Registries : {VFX} = {}

--==============================================================

local VFX = {}
VFX.__index = VFX

type AnimEvents = {
	[string]: (...any)->()
}

export type VFX = typeof(setmetatable({}::{
	AnimId: string,
	Events: AnimEvents,
	CharacterConnections: {[Types.Character]: Janitor.Janitor},
}, VFX))

function VFX.new(animId: string, events: AnimEvents) : VFX
	local self = setmetatable({}, VFX) :: VFX

	self.AnimId = animId
	self.Events = events
	self.CharacterConnections = {}

	Registries[animId] = self

	return self
end

function VFX.ObserveCharacter(self: VFX, char: Types.Character)
	local concs = self.CharacterConnections[char]
	if not concs then
		self.CharacterConnections[char] = Janitor.new()
		concs = self.CharacterConnections[char]
	end

	concs:Add(char.Humanoid.Animator.AnimationPlayed:Connect(function(track: AnimationTrack)
		local vfx = Registries[track.Animation.AnimationId]
		if not vfx then return end



		vfx:Run(char, track)
	end))

	concs:Add(char.Destroying:Once(function()
		concs:Destroy()
		self.CharacterConnections[char] = nil
		concs = nil
	end))
end

function VFX.Run(self: VFX, char: Types.Character, track: AnimationTrack)
	local calls = Janitor.new()
	calls:LinkToInstance(char)

	for marker, callback in self.Events do
		calls:Add(track:GetMarkerReachedSignal(marker):Connect(callback))
	end

	track.Ended:Once(function()
		calls:Destroy()
	end)
end

return VFX