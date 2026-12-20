export type RenderOptions = {
	fps: Derivable<number>?,
}

export type IntervalOptions = {
	interval: Derivable<number>?,
}

export type IntervalCallback<T> = (old: T, step: number, accumulated: number) -> T

export type RenderCallback<T> = (delta: number, old: T, steps: number, accumulated: number) -> T

export type ChildrenFactory<K, V> = {
	value: Derived<{ [K]: V }>,
	constructor: (V, K) -> Instance?,
}

export type Derived<T> = () -> T

export type Derivable<T> = T | Derived<T>

export type Setter<T> = (newValue: T | (T) -> T) -> ()

export type Ref<T> = { v: T }

export type InstanceAttribute = {
	__attribute: string,
}

export type PossibleProperty = InstanceAttribute | string

export type HydrationProperties = { [PossibleProperty]: Derivable<any> }

export type CleanupTask = {
	destroy: (() -> ())?,
	Destroy: (() -> ())?,
	cancel: (() -> ())?,
	Cancel: (() -> ())?,
	cleanup: (() -> ())?,
	Cleanup: (() -> ())?,
	disconnect: (() -> ())?,
	Disconnect: (() -> ())?,
} | Instance | RBXScriptConnection | thread | () -> ()

--[=[
    Function type for a cleanup function that can be registered with the cleanup module.
]=]
export type Destroy = () -> ()

export type Node = {
	reactive: boolean?,
	destroyed: boolean?,
	subs: { Node }?,
	cleanups: { Destroy }?,
}

return 0
