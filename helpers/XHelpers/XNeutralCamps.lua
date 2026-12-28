---@meta

---The XNeutralCamps subtable of XHelpers.
---@class XHelpers.XNeutralCamps
XHelpers.XNeutralCamps = {}

---Estimates neutral aggro from time of day, applying an optional time offset outside demo lobbies.
---
---**In-game check:** answers, gave `true`.
---
---Example `XHelpers.XNeutralCamps:DoesAggro(delay)`.
---@param self XHelpers.XNeutralCamps Receiver supplied automatically by the colon call syntax.
---@param delay number
---@return boolean
function XHelpers.XNeutralCamps.DoesAggro(self, delay) end

---Looks up the camp's maximum pull distance, returning −1 for an unknown pull type.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XNeutralCamps:GetCampPullMaxDistance(position)`.
---@param self XHelpers.XNeutralCamps Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@return number
function XHelpers.XNeutralCamps.GetCampPullMaxDistance(self, position) end

---Finds the camp pull type using the numeric or string form of the camp ID.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XNeutralCamps:GetCampPullType(position)`.
---@param self XHelpers.XNeutralCamps Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@return any
function XHelpers.XNeutralCamps.GetCampPullType(self, position) end

---Returns scaled position offset, timer dimensions and font size for a Dota Plus style timer.
---
---**In-game check:** answers, gave a table with `font_size`, `offset` and `timer_size`.
---
---Example `XHelpers.XNeutralCamps:GetDotaPlusTimerPositionInfo()`.
---@param self XHelpers.XNeutralCamps Receiver supplied automatically by the colon call syntax.
---@return table
function XHelpers.XNeutralCamps.GetDotaPlusTimerPositionInfo(self) end

---Maps neutrals to movement speeds and estimates aura bonuses for hidden units.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetMoveSpeed`, without the part behind the point (691 of 695 looks, 691 of 695 telling).
---
---Hand it a list of the library's own creep records, the ones `JungleCreepsManager` gives. With unit handles it stops inside the library ("attempt to index a userdata value (local 'neutral')"). Asked with one record it gave a table with one speed. It cuts off what is behind the point, 324 where `NPC.GetMoveSpeed` said 324.8. The few looks that differ are all at the frogs of a camp, and each time it said 10 percent more than the documented speed: 330 for 300, 297 for 270 and 319 for 290. What gives them the bonus is not known. It differed only in the two matches of 26 December and four of the five matches of 27 December, and agreed in all 19 looks of the demo games since.
---
---Example `XHelpers.XNeutralCamps:GetNeutralsMovespeed(neutrals)`.
---@param self XHelpers.XNeutralCamps Receiver supplied automatically by the colon call syntax.
---@param neutrals any
---@return table
function XHelpers.XNeutralCamps.GetNeutralsMovespeed(self, neutrals) end

---Lists possible camp compositions consistent with the observed unit names and counts.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XNeutralCamps:GetPossibleNeutrals(camp_type)`.
---@param self XHelpers.XNeutralCamps Receiver supplied automatically by the colon call syntax.
---@param camp_type any
---@param ... any
---@return any
function XHelpers.XNeutralCamps.GetPossibleNeutrals(self, camp_type, ...) end

---Looks up the maximum distance for a pull type.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XNeutralCamps.GetPullTypeMaxDistance(pull_type)`.
---@param pull_type any
---@return number
function XHelpers.XNeutralCamps.GetPullTypeMaxDistance(pull_type) end
