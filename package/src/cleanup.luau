local graph = require("./graph")
local utility = require("./utility")

--[=[
    Pushes a cleanup task to the current scope

    This function is used to register a cleanup task that will be executed when the current scope is
    exited. It is useful for cleaning up resources, such as event connections or temporary objects, when they are no longer needed.
    
    ```lua
    -- Supported functions
    local cleanupFunctions = {
        "Cancel",
        "cancel",
        "Cleanup",
        "cleanup",
        "Destroy",
        "destroy",
        "Disconnect",
        "disconnect",
    }
    ```
    @param item An item to be cleaned up. This can be a function, an object with a cleanup method, RBXScriptConnection or Instance.
    @return The same item that was passed in, allowing for chaining or immediate use.
]=]
local function cleanup<T>(item: T): T
	local node = graph.currentScope()
	utility.validate(node ~= nil, "Cannot cleanup outside a scope")

	-- Push cleanup task
	graph.pushCleanup(node :: any, item)

	return item
end

return cleanup
