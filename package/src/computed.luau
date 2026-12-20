local cleanup = require("./cleanup")
local instances = require("./instances")
local state = require("./state")
local types = require("./types")

local function computed(ref: types.Ref<Instance>, property: types.PossibleProperty, value: any)
	local lazy: types.Destroy
	lazy = cleanup(state.effect(value, function(v)
		local i = ref.v
		if not i then
			lazy()
			return -- Instance was destroyed, stop applying property
		end
		instances.setProperty(i, property, v)
	end))
end

return computed
