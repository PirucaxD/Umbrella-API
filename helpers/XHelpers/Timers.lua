---@meta

---Schedules callbacks, measures remaining time and cancels timers.
---@class XHelpers.Timers
XHelpers.Timers = {}

---Schedules a callback from a function, delay and function, or options table. Returns its index or −1 on
---error.
---
---**In-game check:** right: our function ran once the delay of 0.2 seconds was over, and the id is a UUID as a text.
---
---**Correction:** The declared return is `integer`. The id is a text, a UUID.
---
---Example `local id = XHelpers.Timers:CreateTimer(0.5, fn)`.
---@overload fun(self: XHelpers.Timers, delay: number, fn: function, context?: any): string
---@overload fun(self: XHelpers.Timers, fn: function): string
---@overload fun(self: XHelpers.Timers, options: table): string
---@param self XHelpers.Timers Receiver supplied automatically by the colon call syntax.
---@param callback function|number|table A delay in seconds, a function or an options table.
---@param args? any The callback when the first argument is a delay.
---@param context? any Optional context passed to the timer.
---@return string timer_id
function XHelpers.Timers.CreateTimer(self, callback, args, context) end

---Returns the remaining delay, clamped to zero, or −1 for an unknown timer.
---
---**In-game check:** right: -1 for a timer that does not exist. A running timer was not asked for.
---
---Example `XHelpers.Timers:GetRemainingTime(id)`.
---@param self XHelpers.Timers Receiver supplied automatically by the colon call syntax.
---@param id string Identifier of the tracked entry.
---@return number
function XHelpers.Timers.GetRemainingTime(self, id) end

---Logs an error raised by a timer callback.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.Timers:HandleEventError(id, event, err)`.
---@param self XHelpers.Timers Receiver supplied automatically by the colon call syntax.
---@param id string Identifier of the tracked entry.
---@param event any
---@param err any
function XHelpers.Timers.HandleEventError(self, id, event, err) end

---Removes one timer and prevents a running callback from rescheduling itself.
---
---**In-game check:** right: a timer of ours did not run after it.
---
---Example `XHelpers.Timers:RemoveTimer(id)`.
---@param self XHelpers.Timers Receiver supplied automatically by the colon call syntax.
---@param id string Identifier of the tracked entry.
function XHelpers.Timers.RemoveTimer(self, id) end

---Clears timers. Keeps entries marked persist unless a full reset is requested.
---
---**In-game check:** right: the timers of ours did not run after it.
---
---Example `XHelpers.Timers:RemoveTimers()`.
---@param self XHelpers.Timers Receiver supplied automatically by the colon call syntax.
---@param killAll? boolean
function XHelpers.Timers.RemoveTimers(self, killAll) end

---Advances timers using game time or os.clock. A numeric callback result sets the next delay.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `XHelpers.Timers:Think()`.
---@param self XHelpers.Timers Receiver supplied automatically by the colon call syntax.
function XHelpers.Timers.Think(self) end
