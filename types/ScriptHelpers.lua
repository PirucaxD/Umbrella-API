---@meta

---Helpers built for one hero script, returned by LIB_HEROES_DATA.get.
---@class ScriptHelpers: LIB_HEROES_DATA.helpers
---@field hero_data table
local ScriptHelpers = {}

---Observed in the game, not documented yet.
---
---Example `helpers.auto_orb(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function ScriptHelpers.auto_orb(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.auto_orb_target_check(...)`.
---Only the name was recovered.
---Returned true for a hero's data and an enemy unit at any distance.
---@param ... any
---@return any
function ScriptHelpers.auto_orb_target_check(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.can_cast_ability(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function ScriptHelpers.can_cast_ability(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.can_cast_item(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function ScriptHelpers.can_cast_item(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.can_combo(...)`.
---Only the name was recovered.
---Returned true for the data of a hero that can act, and nil while it is stunned.
---@param ... any
---@return any
function ScriptHelpers.can_combo(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.check_combo_target(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function ScriptHelpers.check_combo_target(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.damage_return_check(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function ScriptHelpers.damage_return_check(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.pierces_spell_immunity(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function ScriptHelpers.pierces_spell_immunity(...) end

---Observed in the game, not documented yet.
---
---Example `helpers.target_check(...)`.
---Only the name was recovered.
---Returned nil in seven call forms.
---@param ... any
---@return any
function ScriptHelpers.target_check(...) end
