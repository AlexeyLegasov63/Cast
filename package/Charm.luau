local Charm = require("../../Charm")

export type Atom<T = any> = (T | (T) -> T) -> T

return Charm
