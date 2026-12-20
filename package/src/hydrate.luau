local children = require("./children")
local computed = require("./computed")
local instances = require("./instances")
local types = require("./types")
local utility = require("./utility")

local function applyProperty(ref: types.Ref<Instance>, property: types.PossibleProperty, value: any)
	local instance = ref.v -- Get the current instance from the reference
	if not instance then
		warn("Instance reference is nil. Cannot apply property.")
		return
	end

	if not instances.isProperty(instance, property) then
		warn(
			`Instance of type {instance.ClassName} does not have property {property}, please check ensure that the property is valid and spelled correctly. Property was ignored.`
		)
		return
	elseif children.isFactory(value) then
		utility.validate(
			property == "Children",
			"Children can only be applied to the 'Children' property of an instance."
		)
		children.apply(value, ref)
		return
	elseif type(value) == "function" then
		computed(ref, property, value)
		return
	else
		instances.setProperty(instance, property, value)
	end
end

--[=[
    Hydrates an instance with the given properties, applying them in a reactive manner

    @function hydrate
    @within Main

    @param instance The instance to hydrate
    @param properties A table of properties to apply to the instance
]=]
local function hydrate(instance: Instance, properties: types.HydrationProperties)
	local ref = utility.ref(instance)
	for property, value in properties do
		utility.try(applyProperty, `Failed to apply property {property} to instance of type`, ref, property, value)
	end
end

return hydrate
