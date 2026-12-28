---@meta

---Wraps a single console variable cached by ConvarManager.
---@class ConvarObject
local ConvarObject = {}

---Reads the boolean value through the cached console variable handle.
---
---**In-game check:** right: the same as the documented API in that moment.
---
---Example `variable:get_bool()`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.get_bool`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@return boolean
function ConvarObject.get_bool(self) end

---Reads the floating-point value through the cached console variable handle.
---
---**In-game check:** right: the same as the documented API in that moment.
---
---Example `variable:get_float()`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.get_float`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@return number
function ConvarObject.get_float(self) end

---Reads the integer value through the cached console variable handle.
---
---**In-game check:** right: the same as the documented API in that moment.
---
---Example `variable:get_int()`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.get_int`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@return integer
function ConvarObject.get_int(self) end

---Reads the string value through the cached console variable handle.
---
---**In-game check:** right: the same as the documented API in that moment.
---
---Example `variable:get_string()`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.get_string`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@return string
function ConvarObject.get_string(self) end

---Binds the wrapper to a console variable.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `variable:init(name)`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.init`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
function ConvarObject.init(self, name) end

---Writes the boolean value through the cached console variable handle.
---
---**In-game check:** right: the setting was `true` afterwards.
---
---Example `variable:set_bool(value)`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.set_bool`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@param value any
function ConvarObject.set_bool(self, value) end

---Writes the floating-point value through the cached console variable handle.
---
---**In-game check:** right: the setting was `275` afterwards.
---
---Example `variable:set_float(value)`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.set_float`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@param value any
function ConvarObject.set_float(self, value) end

---Writes the integer value through the cached console variable handle.
---
---**In-game check:** right: the setting was `1` afterwards.
---
---Example `variable:set_int(value)`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.set_int`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@param value any
function ConvarObject.set_int(self, value) end

---Writes the string value through the cached console variable handle.
---
---**In-game check:** runs: our call went through without an error. The one setting we tried it on, `dota_range_display`, holds a number, so this does not show whether a text arrives.
---
---Example `variable:set_string(value)`.
---Observed as `ConvarManager.convars.dota_hud_new_query_panel.<metatable>.set_string`.
---@param self ConvarObject Receiver supplied automatically by the colon call syntax.
---@param value any
function ConvarObject.set_string(self, value) end
