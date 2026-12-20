local types = require("../types")
local packages = script.Parent.Parent.Parent.Parent.Parent -- Packages

type ExternalStateLibrary = {
	use: <T>(initialValue: T) -> (types.Derived<T>, types.Setter<T>),
	memo: <T>(selector: types.Derived<T>) -> types.Derived<T>,
	untracked: <T>(value: types.Derived<T>) -> T,
	subscribe: <T>(value: types.Derived<T>, callback: (newValue: T, oldValue: T) -> (), owner: Instance?) -> () -> (),
}

-- Detect which state-management library is installed and use it
if packages:FindFirstChild("charm") or packages:FindFirstChild("Charm") then
	return require("@self/charm") :: ExternalStateLibrary
elseif packages:FindFirstChild("reflex") or packages:FindFirstChild("Reflex") then
	return require("@self/reflex") :: ExternalStateLibrary
else
	error("None of the supported state-management libraries are installed. Please install either 'charm' or 'reflex'.")
end
