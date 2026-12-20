local hydrate = require("./hydrate")
local stable = require("./scopes/stable")
local types = require("./types")

type SingletonDefinition = types.HydrationProperties | () -> types.HydrationProperties

--[=[
    Creates a singleton-scoped instance with the given properties, applying them in a reactive manner

    @function singleton
    @within Main

    @param instance The instance to create as a singleton
    @param properties A table of properties to apply to the instance or a function that returns such a table
    @return A destroy function that can be called to clean up the singleton
]=]
local function singleton(instance: Instance, properties: SingletonDefinition): types.Destroy
	local props = if type(properties) == "function" then properties() else properties
	return stable(function()
		hydrate(instance, props)
	end)
end

return singleton
