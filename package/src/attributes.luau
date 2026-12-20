local types = require("./types")

local attributeMT = table.freeze({})

--[=[
    Create attribute symbol that can be used to mark a property as an attribute. This is useful for marking properties that should be treated as attributes in the context of Roblox instances.
    
    @function attribute
    @within Main
    
    @param attributeName The name of the attribute to create.
    @return A table representing the attribute symbol.
]=]
local function attribute(attributeName: string): types.InstanceAttribute
	return setmetatable({
		__attribute = attributeName,
	}, attributeMT)
end

-- Checks if the given value is an attribute symbol
local function isAttribute(value: any): boolean
	return type(value) == "table" and getmetatable(value) == attributeMT
end

return {
	attribute = attribute,
	isAttribute = isAttribute,
}
