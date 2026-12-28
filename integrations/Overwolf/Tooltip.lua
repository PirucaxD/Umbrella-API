---@meta

---The Tooltip subtable of Overwolf.
---@class Overwolf.Tooltip
Overwolf.Tooltip = {}

---Creates a text and icon tooltip with measured line heights.
---
---**In-game check:** answers, gave a table with `imageH`, `lineHeight`, `lines`, `margin`, `pos`, `size`, `tipWidth`, `topMargin`.
---
---It read `text` and `icon` from `image`.
---
---Example `Overwolf.Tooltip:Create(lines, image, pos, size)`.
---@param self Overwolf.Tooltip Receiver supplied automatically by the colon call syntax.
---@param lines any
---@param image any
---@param pos Vec2
---@param size any
---@return any
function Overwolf.Tooltip.Create(self, lines, image, pos, size) end
