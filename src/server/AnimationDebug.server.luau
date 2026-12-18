local AnimationClipProvider = game:GetService("AnimationClipProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Animations = ReplicatedStorage.Animations

assert(RunService:IsStudio(), `Disable {script.Name} to test the game outside Studio.`)

for _, v: Animation in Animations:GetDescendants() do
	if not v:IsA("Animation") then continue end

	local sequence = v:FindFirstChildOfClass("KeyframeSequence")
	if sequence then
		local id = AnimationClipProvider:RegisterAnimationClip(sequence)
		v.AnimationId = id
	end
end