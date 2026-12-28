---@meta

---The Icons subtable of Overwolf.
---@class Overwolf.Icons
Overwolf.Icons = {}

---Selects a rank badge using the rank code divided by 10 with integer division.
---
---**In-game check:** answers, gave `842`.
---
---Example `Overwolf.Icons.GetRankImages(rank)`.
---@param rank any
---@return any
function Overwolf.Icons.GetRankImages(rank) end

---Selects rank stars using the final digit of the rank code.
---
---**In-game check:** answers, gave `900`.
---
---Example `Overwolf.Icons.GetRankStars(rank)`.
---@param rank any
---@return any
function Overwolf.Icons.GetRankStars(rank) end

---Returns the image for a role ID.
---
---**In-game check:** answers, gave `888`.
---
---Example `Overwolf.Icons.GetRoleImage(id)`.
---@param id any
---@return any
function Overwolf.Icons.GetRoleImage(id) end
