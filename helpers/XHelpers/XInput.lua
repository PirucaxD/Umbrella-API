---@meta

---The XInput subtable of XHelpers.
---@class XHelpers.XInput
XHelpers.XInput = {}

---Converts a key binding label to a button code.
---
---**In-game check:** right: the number of the key, and `KeybindFromButtonCode` gave the key again.
---
---Example `XHelpers.XInput.ButtonCodeFromKeybind(key)`.
---@param key any
---@return number
function XHelpers.XInput.ButtonCodeFromKeybind(key) end

---Reads the primary key binding for an inventory slot.
---
---**In-game check:** answers, gave a table.
---
---Example `XHelpers.XInput:GetInventoryKeybind(slot)`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return table
function XHelpers.XInput.GetInventoryKeybind(self, slot) end

---Reads the quickcast key binding for an inventory slot.
---
---**In-game check:** answers, gave nothing.
---
---Example `XHelpers.XInput:GetInventoryQuickcastKeybind(slot)`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return any
function XHelpers.XInput.GetInventoryQuickcastKeybind(self, slot) end

---Looks up the item's personal quickcast mode, returning the supplied fallback if missing.
---
---**In-game check:** answers, gave a number.
---
---Example `XHelpers.XInput:GetItemQuickcastMode(item_name, default)`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@param default any Fallback or initial value.
---@return any
function XHelpers.XInput.GetItemQuickcastMode(self, item_name, default) end

---Reads dota_quickcast_onkeydown to distinguish key-press and key-release quickcast modes.
---
---**In-game check:** answers, gave a number.
---
---Example `XHelpers.XInput:GetQuickcastMode()`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@return any
function XHelpers.XInput.GetQuickcastMode(self) end

---Checks either Alt key.
---
---**In-game check:** right: the same as `Input.IsKeyDown`.
---
---Example `XHelpers.XInput:IsAltDown()`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@return boolean
function XHelpers.XInput.IsAltDown(self) end

---Reads dota_enable_direct_quickcast_bindings to detect separate quickcast bindings.
---
---**In-game check:** answers, gave a boolean.
---
---Example `XHelpers.XInput:IsDirectQuickcastEnabled()`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@return boolean
function XHelpers.XInput.IsDirectQuickcastEnabled(self) end

---Checks either Shift key.
---
---**In-game check:** right: the same as `Input.IsKeyDown`.
---
---Example `XHelpers.XInput:IsShiftDown()`.
---@param self XHelpers.XInput Receiver supplied automatically by the colon call syntax.
---@return boolean
function XHelpers.XInput.IsShiftDown(self) end

---Converts a button code to its binding label.
---
---**In-game check:** answers, gave `"Q"`.
---
---Example `XHelpers.XInput.KeybindFromButtonCode(code)`.
---@param code any
---@return any
function XHelpers.XInput.KeybindFromButtonCode(code) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XInput.GetControlGroupKeybind(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XInput.GetGlyphKeybind(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XInput.GetItemsQuickcastMode(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XInput.GetScanKeybind(...) end
