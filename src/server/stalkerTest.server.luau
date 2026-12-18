local LeakTest = {}
LeakTest.__index = LeakTest

local Registry = {}

export type LeakTest = typeof(setmetatable({} :: {
	Id: number
}, LeakTest))

local NextId = 0

function LeakTest.new(): LeakTest
	NextId += 1

	local self: LeakTest = setmetatable({
		Id = NextId
	}, LeakTest)

	Registry[self.Id] = self

	return self
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerSkill = require(ServerScriptService.Classes.ServerSkill)
local src = require(ReplicatedStorage.Shared.gcstalk.src)

local Stalker = src.new()

local object = LeakTest.new()

Stalker:Stalk(object)

object = nil

Stalker:ReportLeaks(4)