local spring = require("@self/animations/spring")
local tween = require("@self/animations/tween")
local useInterval = require("@self/animations/useInterval")
local useRender = require("@self/animations/useRender")
local useSpring = require("@self/animations/useSpring")
local useTween = require("@self/animations/useTween")

local attributes = require("@self/attributes")
local children = require("@self/children")
local flags = require("@self/flags")

local types = require("@self/types")

local cleanup = require("@self/cleanup")
local extend = require("@self/scopes/extend")
local reactive = require("@self/scopes/reactive")
local stable = require("@self/scopes/stable")

local singleton = require("@self/singleton")
local hydrate = require("@self/hydrate")
local read = require("@self/read")

export type RenderOptions = types.RenderOptions
export type RenderCallback<T> = types.RenderCallback<T>
export type IntervalOptions = types.IntervalOptions
export type IntervalCallback<T> = types.IntervalCallback<T>

export type Derived<T> = types.Derived<T>
export type Derivable<T> = types.Derivable<T>

export type Destroy = types.Destroy

return {
	attribute = attributes.attribute,

	flags = flags,

	cleanup = cleanup,

	stable = stable,
	extend = extend,
	reactive = reactive,

	hydrate = hydrate,
	singleton = singleton,
	factory = children.factory,
	read = read,

	useInterval = useInterval,
	useRender = useRender,
	useSpring = useSpring,
	useTween = useTween,

	spring = spring,
	tween = tween,
}
