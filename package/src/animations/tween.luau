local Ripple = require("../../Ripple")
local cleanup = require("../cleanup")
local state = require("../state")
local types = require("../types")
local useTween = require("./useTween")

--[[
    Creates a tween animation for a derived value. The returned derived value will update according to the tween animation whenever the original derived value changes.

    More: https://github.com/littensy/ripple

    @function tween
    @within Animations

    @param selector types.Derived<T> -- The derived value to animate.
    @param options types.TweenOptions<T>? -- Optional tween configuration.

    @return types.Derived<T> -- A derived value that updates according to the tween animation.
]]
local function tween<T>(selector: types.Derived<T>, options: Ripple.TweenOptions<T>?): types.Derived<T>
	local value, tween = useTween(state.untracked(selector), options)

	cleanup(state.subscribe(selector, function(newValue)
		tween:setGoal(newValue)
	end))

	return value
end

return tween
