local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EventsData = require(script.EventsData)
local Janitor = require(ReplicatedStorage.Packages.Janitor)
local Types = require(script.Parent.Types)

local Static = {}
Static.EventsData = EventsData

local Public = {}
Public.__index = Public

local Private = {}
Private.__index = Private
setmetatable(Private, Public)

export type Profile = typeof(setmetatable({}::{
	
}, Public))

type Private = typeof(setmetatable({}::{
	Janitor: Janitor.Janitor,
	Animator: Animator,
}, Private)) & Profile

function Static.new(char: Types.Character) : Profile
	local self = setmetatable({}, Private) :: Private

	local animator = char:WaitForChild("Humanoid"):WaitForChild("Animator") :: Animator

	self.Animator = animator

	self.Janitor = Janitor.new()
	self.Janitor:LinkToInstance(animator)

	self.Janitor:Add(function()
		self.Janitor:Destroy()
	end)

	self.Janitor:Add(animator.AnimationPlayed:Connect(function(track: AnimationTrack)
		local animation = track.Animation
		if not animation then return end

		local id = animation.AnimationId
		local data = EventsData.Get(id)
		if data then
			data:BindAllEvents(animator, track)
		end
	end))

	return self
end

return Static