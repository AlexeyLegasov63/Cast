local flags = require("./flags")
local types = require("./types")

-- Utility functions for error handling, assertions, and reference management
local function printStackTrace(errorMessage: string, customMessage: string?)
	if _G.__DEV__ then
		warn("[Error occurred]: ", customMessage or "Empty catch message", "\n\t", debug.traceback(errorMessage))
		return
	end
	warn("[Error occurred]: ", customMessage or "Empty catch message", "\n\t", errorMessage)
end

-- Executes a function and catches any errors, printing a stack trace if an error occurs
local function try<T...>(func: (T...) -> (), catchMessage: string?, ...: T...): boolean
	return xpcall(func, function(errorMessage)
		printStackTrace(errorMessage, catchMessage)
	end, ...)
end

-- Just an assertion
local function validate(expr: boolean, message: string)
	if not expr then
		error(message)
	end
end

-- Creates a reference object that can hold a value, with optional weak reference behavior
local function ref<T>(value: T): types.Ref<T>
	local r = { v = value }
	if flags.weakRefPolicy then
		setmetatable(r, {
			__mode = "v",
		})
	end
	return r
end

return {
	try = try,
	validate = validate,
	ref = ref,
}
