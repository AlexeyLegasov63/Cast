local Ripple = require("../../Ripple")
local cleanup = require("../cleanup")
local state = require("../state")
local types = require("../types")

--[[
    useTween is a hook that allows you to create a tweened value that updates over time.
    It returns a derived state value and the tween instance.

    More: https://github.com/littensy/ripple

    @function useTween
    @within Animations
    
    @param initialValue The initial value of the tweened state.
    @param initialOptions Optional. The options for the tween, such as duration, easing, etc.
    @return A tuple containing the derived state value and the tween instance.
]]
local function useTween<T>(initialValue: T, initialOptions: Ripple.TweenOptions<T>?): (types.Derived<T>, Ripple.Tween<T>)
	local value, setValue = state.use(initialValue)
	local tween = Ripple.createTween(initialValue, initialOptions)

	if not (initialOptions and initialOptions.start == false) then
		-- Start tweening
		tween:start()
	end

	-- Update the tween's target value whenever the state changes
	tween:onChange(setValue :: any)

	-- Cleanup
	cleanup(tween)

	return value, tween
end

return useTween
