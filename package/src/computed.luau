local cleanup = require("./cleanup")
local instances = require("./instances")
local state = require("./state")
local types = require("./types")

local function computed(instance: Instance, property: types.PossibleProperty, value: any)
	cleanup(state.effect(value, function(v)
		instances.setProperty(instance, property, v)
	end))
end

return computed
