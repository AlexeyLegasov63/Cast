local cleanup = require("../cleanup")
local types = require("../types")
local graph = require("../graph")
local state = require("../state")
local utility = require("../utility")
local stable = require("./stable")

--[[
    Create a reactive scope that will be cleaned up when destroyed
    @param value The reactive value that will determine if the scope is active or not
    @param callback The callback function that will run inside the scope when the value is true
    @return A destroy function
]]
local function reactive(value: types.Derived<boolean>, callback: () -> ()): types.Destroy
	return stable(function()
		local node = graph.currentScope()
		local reactiveNode = graph.createNode(node)

		local function update(v: boolean)
			if v then
				graph.pushScope(reactiveNode)
				utility.try(callback, "Failed to create scope")
				graph.popScope()
			else
				graph.destroyNode(reactiveNode)
			end
		end

		-- Create a derived state that will be true when the value is true and false when the value is false
		local active = state.memo(function()
			return not not value()
		end)

		-- Watch the value and update the scope accordingly
		cleanup(state.effect(active, update))
	end)
end

return reactive
