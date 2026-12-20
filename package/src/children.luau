local cleanup = require("./cleanup")
local state = require("./state")
local types = require("./types")
local utility = require("./utility")

local factoryMT = table.freeze({})

-- Checks if the given table is a children factory
local function isFactory(t: any)
	return getmetatable(t) == factoryMT
end

-- Applies the given children factory to the given instance, destroying them when they change
local function apply<K, V>(factory: types.ChildrenFactory<K, V>, ref: types.Ref<Instance>)
	local weak = setmetatable({}, { __mode = "k" }) :: { [Instance]: boolean }

	local lazy: types.Destroy

	lazy = cleanup(state.observe(factory.value, function(value: V, key: K): types.Destroy?
		local i = ref.v
		if not i then
			-- Instance was destroyed, stop observing
			lazy()
			return nil
		end

		local child = factory.constructor(value, key)

		-- Ignore nil
		if child == nil then
			return nil
		end

		utility.validate(
			typeof(child) == "Instance",
			"Only instances are supported, please ensure that the callback returns a valid instance"
		)

		-- Ignore instances that are already parented somewhere :/
		if not child.Parent then
			child.Parent = i
		end

		-- Let's track the instance without a strong reference
		weak[child] = true

		return function()
			child:Destroy()
		end
	end))
end

--[=[
    Observes children and applies them to an instance, destroying them automatically

    @function factory
    @within Main

    @param value A function that returns an array or table of data
    @param constructor A function that creates an instance from each data node
    @return The prepared children
]=]
local function factory<K, V>(value: types.Derived<{ [K]: V }>, constructor: (V, K) -> Instance?): types.ChildrenFactory<K, V>
	utility.validate(type(value) == "function", "Value must be a selector function")
	utility.validate(type(constructor) == "function", "Constructor must be a function")

	return setmetatable({
		value = value,
		constructor = constructor,
	}, factoryMT)
end

return {
	factory = factory,
	apply = apply,
	isFactory = isFactory,
}
