local Charm = require("../../Charm")

return {
	-- Support either old or new Charm API
	use = Charm.signal or function(initialValue)
		local atom = Charm.atom(initialValue)
		local function setter(newValue)
			atom(newValue) -- Write access to the atom's value
		end
		local function getter()
			return atom() -- Read-only access to the atom's value
		end
		return getter, setter
	end,
	memo = Charm.computed,
	untracked = Charm.untracked or Charm.peek,
	subscribe = Charm.subscribe,
}
