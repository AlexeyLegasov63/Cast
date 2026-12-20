local types = require("../types")
local graph = require("../graph")
local utility = require("../utility")

--[[
    Extend the current scope by creating a new scope inside current that will be cleaned up when any of the parent scopes are destroyed
    @param callback The callback function that will run inside the scope
    @return A destroy function
]]
local function extend(callback: (destroy: types.Destroy) -> ()): types.Destroy
	local current = graph.currentScope() :: types.Node
	utility.validate(
		current ~= nil,
		"There's no current scope to extend from. Create a scope first using stable() or reactive()"
	)
	utility.validate(current.reactive ~= true, "Cannot extend a reactive scope. Use stable() instead.")

	local node = graph.createNode(current)

	local destroy = function()
		graph.destroyNode(node)
	end

	graph.pushScope(node)
	utility.try(callback, "Failed to create extend scope", destroy)
	graph.popScope()

	return destroy
end

return extend
