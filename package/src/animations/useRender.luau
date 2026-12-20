local RunService = game:GetService("RunService")

local cleanup = require("../cleanup")
local state = require("../state")
local types = require("../types")

local DEFAULT_FPS = 60

--[=[
    Create a derived state that updates every frame
    
    @function useRender
    @within Animations

    @param initialValue The initial value of the derived state
    @param callback A function that will be called every frame with the delta time, total steps, and accumulated time
    @param renderOptions An optional table of options for the render loop
    @return A derived state that updates every frame
]=]
local function useRender<T>(
	initialValue: T,
	callback: types.RenderCallback<T>,
	renderOptions: types.RenderOptions?
): types.Derived<T>
	renderOptions = renderOptions or {} :: any

	local frameTime: number
	-- Whether to use a dynamic FPS value or a static one
	if type(renderOptions.fps) == "function" then
		local selector = renderOptions.fps :: types.Derived<number>
		cleanup(state.effect(selector, function(fps: number)
			frameTime = 1 / fps
		end))
	else
		frameTime = 1 / (renderOptions.fps :: number or DEFAULT_FPS)
	end

	local accumulator = 0 -- FPS accumulator
	local permaAccumulator = 0 -- Total time accumulator
	local steps = 0 -- Total steps accumulator

	local value, setValue = state.use(initialValue)

	-- Compute every frame
	cleanup(RunService.RenderStepped:Connect(function(dt: number)
		accumulator += dt
		permaAccumulator += dt

		-- Skip frames
		if accumulator < frameTime then
			return
		end

		steps += 1

		-- Reset accumulator
		accumulator -= frameTime

		setValue(function(old)
			return callback(dt, old, steps, permaAccumulator)
		end)
	end))

	return value
end

return useRender
