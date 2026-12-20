local types = require("./types")

--[=[
    Reads a derivable value, returning the current value of the derivable

    @function read
    @within Main

    @param value The derivable value to read
    @return The current value of the derivable
]=]
local function read<T>(value: types.Derivable<T>): T
	if typeof(value) == "function" then
		return (value :: () -> T)()
	else
		return value
	end
end

return read
