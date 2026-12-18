
--!strict

local GCStalker = {}
GCStalker.__index = GCStalker

export type GCStalker = typeof(setmetatable({} :: {
	Objects: {[number]: {any}},
	Metadata: {[number]: {
		Type: string,
		Traceback: string
	}},
	NextId: number
}, GCStalker))

function GCStalker.new(): GCStalker
	local self: GCStalker = setmetatable({
		Objects = {},
		Metadata = {},
		NextId = 0
	}, GCStalker)

	return self
end

function GCStalker.Stalk(self: GCStalker, object: any)
	local objectType = typeof(object)

	if objectType ~= "table"
		and objectType ~= "userdata"
		and objectType ~= "function"
		and objectType ~= "thread" then
		warn(`GCStalker cannot track objects of type {objectType}`)
		return
	end

	self.NextId += 1

	local id = self.NextId

	local reference = setmetatable({object}, {
		__mode = "v"
	})

	self.Objects[id] = reference

	self.Metadata[id] = {
		Type = objectType,
		Traceback = debug.traceback(nil, 2)
	}
end

function GCStalker.ForceCollection(self: GCStalker, iterations: number?)
	iterations = iterations or 40000

	local junk = {}

	for i = 1, iterations do
		junk[i] = table.create(128, {
			Value = i,
			Reference = {}
		})
	end

	table.clear(junk)
	junk = nil

	task.wait()
end

function GCStalker.ReportLeaks(self: GCStalker, threadedDelay: number?)
	self:ForceCollection()
	if threadedDelay and threadedDelay > 0 then
		task.wait(threadedDelay)
	end

	local leaks = 0

	for id, reference in self.Objects do
		local metadata = self.Metadata[id]
		local object = reference[1]

		if object ~= nil then
			leaks += 1

			warn(`[GCStalker] Potential leak detected!`)
			warn(`ID: {id}`)
			warn(`Type: {metadata.Type}`)
			warn(`Reference: {tostring(object)}`)
			warn(`Stalked at:\n{metadata.Traceback}`)
			warn("----------------------------------------")
		else
			self.Objects[id] = nil
			self.Metadata[id] = nil
		end
	end

	print(`[GCStalker] Report completed. {leaks} potential leak(s) detected.`)

	return leaks
end

return GCStalker
