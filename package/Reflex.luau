local Reflex = require("../../Reflex/src")

export type Broadcaster = Reflex.Broadcaster
export type BroadcastAction = Reflex.BroadcastAction
export type BroadcasterOptions = Reflex.BroadcasterOptions

export type BroadcastReceiver = Reflex.BroadcastReceiver
export type BroadcastReceiverOptions = Reflex.BroadcastReceiverOptions

export type Producer<State = any, Dispatchers = { [string]: (...any) -> State }> = Reflex.Producer<State, Dispatchers>
export type Middleware = Reflex.Middleware

return Reflex
