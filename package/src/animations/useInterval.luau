local RunService = game:GetService("RunService")

local cleanup = require("../cleanup")
local state = require("../state")
local types = require("../types")

local DEFAULT_INTERVAL = 1 / 10 -- 10 times per second

--[=[
    Create a derived state that updates at a specified interval, that will be called with the previous value, the total steps, and the accumulated time.

    @function useInterval
    @within Animations

    @param initialValue The initial value of the derived state
    @param callback A function that will be called at the specified interval with the previous value, the total steps, and the accumulated time
    @param intervalOptions An optional table of options for the interval
    @return A derived state that updates at the specified interval
]=]
local function useInterval<T>(
	initialValue: T,
	callback: types.IntervalCallback<T>,
	intervalOptions: types.IntervalOptions?
): types.Derived<T>
	intervalOptions = intervalOptions or {} :: any

	local frameTime: number
	-- Whether to use a dynamic interval value or a static one
	if type(intervalOptions.interval) == "function" then
		local selector = intervalOptions.interval :: types.Derived<number>
		cleanup(state.effect(selector, function(interval: number)
			frameTime = interval
		end))
	else
		frameTime = 1 / (intervalOptions.interval :: number or DEFAULT_INTERVAL)
	end

	local accumulator = 0 -- Interval accumulator
	local permaAccumulator = 0 -- Total time accumulator
	local steps = 0 -- Total steps accumulator

	local value, setValue = state.use(initialValue)

	-- Compute every frame
	cleanup(RunService.Heartbeat:Connect(function(dt: number)
		accumulator += dt
		permaAccumulator += dt

		-- Skip intervals
		if accumulator < frameTime then
			return
		end

		steps += 1

		-- Reset accumulator
		accumulator -= frameTime

		setValue(function(old)
			return callback(old, steps, permaAccumulator)
		end)
	end))

	return value
end

return useInterval
