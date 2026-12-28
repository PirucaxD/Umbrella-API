---@meta

---The Footer subtable of Overwolf.
---@class Overwolf.Footer
Overwolf.Footer = {}

---Draws a footer icon with hover feedback and returns the next horizontal position.
---
---**In-game check:** answers, gave `285.232`.
---
---Example `Overwolf.Footer:DrawIcon(image, start, height, link)`.
---@param self Overwolf.Footer Receiver supplied automatically by the colon call syntax.
---@param image any
---@param start any
---@param height number
---@param link any
---@return number
function Overwolf.Footer.DrawIcon(self, image, start, height, link) end

---Creates a footer object and calculates element sizes and spacing.
---
---**In-game check:** answers, gave a table with `GapBetweenIcons`, `GapBetweenText`, `IconSize`, `IsCheatMode`.
---
---Example `Overwolf.Footer:new(isCheatMode)`.
---@param self Overwolf.Footer Receiver supplied automatically by the colon call syntax.
---@param isCheatMode any
---@return table|nil
function Overwolf.Footer.new(self, isCheatMode) end

---Lays out and draws the footer text and icons.
---
---**In-game check:** our calls raised an error: attempt to perform arithmetic on a nil value (field 'RoleColumn').
---
---Example `Overwolf.Footer:Render(start, size, bounds)`.
---@param self Overwolf.Footer Receiver supplied automatically by the colon call syntax.
---@param start any
---@param size any
---@param bounds any
function Overwolf.Footer.Render(self, start, size, bounds) end

---Draws footer link icons according to the current mode.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `Overwolf.Footer:RenderIconPart(start, height)`.
---@param self Overwolf.Footer Receiver supplied automatically by the colon call syntax.
---@param start any
---@param height number
function Overwolf.Footer.RenderIconPart(self, start, height) end

---Displays version and build information in the footer.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `Overwolf.Footer:RenderTextPart(start, height)`.
---@param self Overwolf.Footer Receiver supplied automatically by the colon call syntax.
---@param start any
---@param height number
function Overwolf.Footer.RenderTextPart(self, start, height) end
