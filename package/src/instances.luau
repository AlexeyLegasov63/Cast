local attributes = require("./attributes")
local types = require("./types")

--[[
    Sets a property or attribute on an instance.
    @param instance The instance to set the property or attribute on.
    @param property The property or attribute to set.
    @param value The value to set.
]]
local function setProperty<T>(instance: Instance, property: types.PossibleProperty, value: T)
	-- Check if the property is an attribute
	if type(property) == "table" then
		local attribute = (property :: types.InstanceAttribute).__attribute
		instance:SetAttribute(attribute, value)
		return
	end

	(instance :: any)[property :: string] = value
end

--[[
    Checks if the instance has the property
    @param instance The instance to check.
    @param candidate The property or attribute to check for.
    @return Whether the instance has the property or attribute.
]]
local function isProperty(instance: Instance, candidate: types.PossibleProperty): boolean
	if type(candidate) == "table" then
		return attributes.isAttribute(candidate) -- Check if the candidate is an attribute symbol
	end
	return pcall(function()
		return (instance :: any)[candidate]
	end)
end

--[[
    Gets a property or attribute from an instance.
    @param instance The instance to get the property or attribute from.
    @param property The property or attribute to get.
    @return The value of the property or attribute.
]]
local function getProperty<T>(instance: Instance, property: types.PossibleProperty): T
	if type(property) == "table" then
		local attribute = (property :: types.InstanceAttribute).__attribute
		return instance:GetAttribute(attribute) :: T
	end

	return (instance :: any)[property :: string] :: T
end

return {
	setProperty = setProperty,
	isProperty = isProperty,
	getProperty = getProperty,
}
