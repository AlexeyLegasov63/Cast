local types = require("./types")
local utility = require("./utility")

local CLEANER_CLEAN_METHODS = {
	"Cancel",
	"cancel",
	"Cleanup",
	"cleanup",
	"Destroy",
	"destroy",
	"Disconnect",
	"disconnect",
}

local function clear(tasks: { types.Destroy })
	-- Clear the garbage list
	local index, item = next(tasks)
	while item ~= nil do
		tasks[index :: number] = nil

		utility.try(item, "Unable to clean up the item")

		index, item = next(tasks)
	end
end

local function wrapWithCleanup(item: types.CleanupTask): types.Destroy
	local primaryType = type(item)

	if primaryType == "function" then
		return item :: any -- It's already a function, so we can just return it
	elseif primaryType == "thread" then
		local thread = item :: thread
		return function()
			task.cancel(thread) -- Cancel the thread

			local cancelled
			if coroutine.running() ~= thread then
				cancelled = pcall(function()
					task.cancel(thread)
				end)
			end

			if not cancelled then
				local toCancel = thread
				task.defer(function()
					task.cancel(toCancel)
				end)
			end
		end
	elseif primaryType == "table" then
		local tableItem = item :: { [string]: any }
		for _, method in CLEANER_CLEAN_METHODS do
			if not tableItem[method] then
				continue
			end
			return function()
				tableItem[method](tableItem) -- Call the method
			end
		end
		error("The provided table does not have a valid cleanup method (Cancel, Cleanup, Destroy, Disconnect).")
	end

	local secondaryType = typeof(item)

	if secondaryType == "RBXScriptConnection" then
		return function()
			(item :: RBXScriptConnection):Disconnect()
		end
	elseif secondaryType == "Instance" then
		return function()
			(item :: Instance):Destroy()
		end
	end

	error(
		"The provided item is not cleanable. It must be an Instance, RBXScriptConnection, thread, table with a cleanup method, or a function."
	)
end

return {
	wrap = wrapWithCleanup,
	clear = clear,
}
