local Ripple = require("../../Ripple")
local cleanup = require("../cleanup")
local state = require("../state")
local types = require("../types")

--[[
    useSpring is a hook that allows you to create a spring-based value that updates over time.
    It returns a derived state value and the spring instance.

    More: https://github.com/littensy/ripple

    @function useSpring
    @within Animations
    
    @param initialValue The initial value of the spring state.
    @param initialOptions Optional. The options for the spring, such as stiffness, damping, etc.
    @return A tuple containing the derived state value and the spring instance.
]]
local function useSpring<T>(
	initialValue: T,
	initialOptions: Ripple.SpringOptions<T>?
): (types.Derived<T>, Ripple.Spring<T>)
	local value, setValue = state.use(initialValue)
	local spring = Ripple.createSpring(initialValue, initialOptions)

	if not (initialOptions and initialOptions.start == false) then
		-- Start springing
		spring:start()
	end

	-- Update the spring's target value whenever the state changes
	spring:onChange(setValue :: any)

	-- Cleanup
	cleanup(spring)

	return value, spring
end

return useSpring
