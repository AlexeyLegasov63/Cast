local types = require("./types")
local lib = require("@self/lib")

local function foo()
	-- Pass
end

--[[
    Subscribe to a derived state and run a callback when it changes
    @param selector A derived state to subscribe to
    @param listener A callback function that will be called when the derived state changes
    @return A function that can be called to unsubscribe from the derived state
]]
local function effect<T>(selector: types.Derived<T>, listener: (new: T, old: T?) -> ()): types.Destroy
	local unsubscribe = lib.subscribe(selector, listener)

	lib.untracked(function()
		listener(selector(), nil)
		return nil
	end)

	return unsubscribe
end

--[[
    Observe changes in a derived state and manage connections
    @param selector A derived state that returns a table of key-value pairs
    @param factory A function that creates a cleanup task for each key-value pair in the derived
    @return A function that can be called to unsubscribe from the derived state and clean up all connections
]]
local function observe<K, V>(
	selector: types.Derived<{ [K]: V }>,
	factory: (value: V, key: K) -> types.Destroy?
): types.Destroy
	local connections: { [K]: () -> () } = {}

	local function listener(state: { [K]: V })
		for key, disconnect in next, connections do
			if state[key] == nil then
				connections[key] = nil
				disconnect()
			end
		end

		for key, value in next, state do
			if not connections[key] then
				connections[key] = factory(value, key) or foo
			end
		end
	end

	local unsubscribe = effect(selector, listener)

	return function()
		unsubscribe()
		for _, disconnect in next, connections do
			disconnect()
		end
		table.clear(connections)
	end
end

return {
	use = lib.use,
	memo = lib.memo,
	untracked = lib.untracked,
	subscribe = lib.subscribe,
	observe = observe,
	effect = effect,
}
