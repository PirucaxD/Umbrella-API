---@meta

---Represents an option in the Overwolf settings list.
---@class OverwolfOption
local OverwolfOption = {}

---Calculates spacing between options.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---Example `instance:calculateGapBetween()`.
---Observed as `Overwolf.MainWindow.CustomMenu.options[9].calculateGapBetween`.
---@param self OverwolfOption Receiver supplied automatically by the colon call syntax.
---@return number
function OverwolfOption.calculateGapBetween(self) end

---Measures the option's required size.
---
---**In-game check:** our calls raised an error: bad argument #1 to 'for iterator' (table expected, got string).
---
---Example `instance:calculateSize()`.
---Observed as `Overwolf.MainWindow.CustomMenu.options[9].calculateSize`.
---@param self OverwolfOption Receiver supplied automatically by the colon call syntax.
---@return Vec2
function OverwolfOption.calculateSize(self) end

---Reads the option's current value.
---
---**In-game check:** answers, gave `""`.
---
---**Correction:** The declared return is `integer`. The option we asked gave a text.
---
---Example `instance:getValue()`.
---Observed as `Overwolf.MainWindow.CustomMenu.options[9].getValue`.
---@param self OverwolfOption Receiver supplied automatically by the colon call syntax.
---@return string|integer
function OverwolfOption.getValue(self) end

---Detects a single press of the assigned key.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `instance:isKeyDownOnce()`.
---Observed as `Overwolf.MainWindow.CustomMenu.options[6].isKeyDownOnce`.
---@param self OverwolfOption Receiver supplied automatically by the colon call syntax.
---@return boolean
function OverwolfOption.isKeyDownOnce(self) end

---Draws the option in the menu.
---
---**In-game check:** our calls raised an error: bad argument #1 to 'for iterator' (table expected, got string).
---
---Example `instance:render(position, clickable)`.
---Observed as `Overwolf.MainWindow.CustomMenu.options[9].render`.
---@param self OverwolfOption Receiver supplied automatically by the colon call syntax.
---@param position any
---@param clickable any
---@return any
function OverwolfOption.render(self, position, clickable) end

---Assigns the value of the option.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `instance:setValue(val)`.
---Observed as `Overwolf.MainWindow.CustomMenu.options[5].setValue`.
---@param self OverwolfOption Receiver supplied automatically by the colon call syntax.
---@param val any
function OverwolfOption.setValue(self, val) end
