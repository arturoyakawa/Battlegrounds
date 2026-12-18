local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(ReplicatedStorage.Packages.Janitor)
local Static = {}

Static.Animations = {} :: {
	[string]: EventsData
}

local Public = {}
Public.__index = Public

local Private = {}
Private.__index = Private
setmetatable(Private, Public)

--==============================================================
-- // TYPES
--==============================================================

type dataTable = {[string]: (...any)->()}

export type EventsData = typeof(setmetatable({}::{

}, Public))

type Private = typeof(setmetatable({}::{
	Data: dataTable,
	AnimationId: string,
}, Private)) & EventsData

--==============================================================
-- // CONSTRUCTOR
--==============================================================

function Static.new(animationId: string) : EventsData
	local self = setmetatable({}, Private) :: Private

	self.Data = {}
	self.AnimationId = animationId

	Static.Animations[animationId] = self

	return self
end

--==============================================================

function Static.Get(animationId: string): EventsData
	return Static.Animations[animationId]
end

--==============================================================

function Public.DeclareEvent(self: Private, eventName: string, callback:(...any)->())
	self.Data[eventName] = callback
end

function Public.BindAllEvents(self: Private, animator: Animator, track: AnimationTrack)
	local connections = Janitor.new()
	connections:LinkToInstance(animator)

	connections:Add(function()
		connections:Destroy()
	end)

	for identifier, callback in self.Data do
		connections:Add(track:GetMarkerReachedSignal(identifier):Connect(callback))
	end
	
	connections:Add(track.Stopped:Once(function()
		connections:Destroy()
	end))
end

return Static