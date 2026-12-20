local cleaner = require("./cleaner")
local types = require("./types")

local scopes = { n = 0 } :: { [number]: types.Node, n: number }

local function currentScope(): types.Node?
	return scopes[scopes.n]
end

local function pushScope(node: types.Node)
	local n = scopes.n + 1
	scopes.n = n
	scopes[n] = node
end

local function popScope()
	local n = scopes.n
	scopes.n = n - 1
	scopes[n] = nil
end

local function pushCleanup(node: types.Node, cleanupTask: types.CleanupTask)
	if node.cleanups then
		table.insert(node.cleanups, cleaner.wrap(cleanupTask))
	else
		node.cleanups = { cleaner.wrap(cleanupTask) }
	end
end

local function destroyNode(node: types.Node)
	if node.cleanups then
		cleaner.clear(node.cleanups)
		table.clear(node.cleanups) -- Actually unnecessary, but just to be safe
	end
	if node.subs then
		for _, sub in node.subs do
			destroyNode(sub)
		end
		table.clear(node.subs)
	end
end

local function createNode(parent: types.Node?)
	local node = {} :: types.Node
	if parent then
		if parent.subs then
			table.insert(parent.subs, node)
		else
			parent.subs = { node }
		end
	end
	return node
end

return {
	createNode = createNode,
	currentScope = currentScope,
	pushCleanup = pushCleanup,
	pushScope = pushScope,
	popScope = popScope,
	destroyNode = destroyNode,
}
