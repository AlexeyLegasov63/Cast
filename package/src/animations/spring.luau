local Ripple = require("../../Ripple")
local cleanup = require("../cleanup")
local state = require("../state")
local types = require("../types")
local useSpring = require("./useSpring")

--[=[
    Creates a spring animation for a derived value. The returned derived value will update according to the spring animation whenever the original derived value changes.

    More: https://github.com/littensy/ripple

    @function spring
    @within Animations

    @param selector types.Derived<T> -- The derived value to animate.
    @param options types.SpringOptions<T>? -- Optional spring configuration.

    @return types.Derived<T> -- A derived value that updates according to the spring animation.
]=]
local function spring<T>(selector: types.Derived<T>, options: Ripple.SpringOptions<T>?): types.Derived<T>
	local value, spring = useSpring(state.untracked(selector), options)

	cleanup(state.subscribe(selector, function(newValue)
		spring:setGoal(newValue)
	end))

	return value
end

return spring
