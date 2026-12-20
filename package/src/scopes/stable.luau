local types = require("../types")
local graph = require("../graph")
local utility = require("../utility")

local refs = {} -- Keep strong references

--[[
    Create a scope that will be cleaned up when destroyed
    @param callback The callback function that will run inside the scope
    @return A destroy function
]]
local function stable(callback: (destroy: types.Destroy) -> ()): types.Destroy
	local node = graph.createNode()

	refs[node] = true

	local destroy = function()
		utility.validate(refs[node] ~= nil, "Scope is already destroyed")
		refs[node] = nil
		graph.destroyNode(node)
	end

	graph.pushScope(node)
	utility.try(callback, "Failed to create scope", destroy)
	graph.popScope()

	return destroy
end

return stable
