local Charm = require("../../Charm/src")

export type Atom<T = any> = (T | (T) -> T) -> T

return Charm
