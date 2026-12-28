---@meta

---Tracks the selected ability and cursor position. Some scripts also call CursorCaster as a function.
---@class CursorCaster
---@overload fun(ability_name: string, condition_func: function): CursorCaster
CursorCaster = {}

---Creates a cursor-based ability controller with a condition callback.
---
---**In-game check:** answers, gave a table with `ability_name`, `cast_angle`, `condition_func`, `maximum_cast_time`, `order_type`, `position`, `start_time`, `work_state`.
---
---Example `CursorCaster.new(ability_name, condition_func)`.
---@param ability_name string Internal ability name.
---@param condition_func function
---@return CursorCaster
function CursorCaster.new(ability_name, condition_func) end

---Checks a pending order and updates the controller state.
---
---**In-game check:** answers, gave nothing, for an order we made up while it was idle.
---
---It read `order` and `ability` from `data`.
---
---**Correction:** The declared return is `boolean`. It gave nothing for an order that was not its own.
---
---Example `CursorCaster:on_order(data)`.
---@param self CursorCaster Receiver supplied automatically by the colon call syntax.
---@param data table Input data for this handler.
---@return boolean|nil
function CursorCaster.on_order(self, data) end

---Processes the pending cursor action on an update.
---
---**In-game check:** answers, gave `false`.
---
---Example `CursorCaster:on_update()`.
---@param self CursorCaster Receiver supplied automatically by the colon call syntax.
---@return boolean
function CursorCaster.on_update(self) end
