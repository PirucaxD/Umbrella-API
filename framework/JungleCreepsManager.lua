---@meta

---Tracks neutral creep spawns, deaths and camp stack counts.
---@class JungleCreepsManager
---@field first_spawn_time number Referenced by camp_borders.
---@field spawn_interval number Referenced by camp_borders.
---@field stacked_count_cache any Referenced by 3_jungle_creeps_manager.
JungleCreepsManager = {}

---Registers a neutral creep by entity.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCreepsManager:add_creep(entity)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function JungleCreepsManager.add_creep(self, entity) end

---Finds the tracked neutral creep for an entity.
---
---**In-game check:** right. Same as a record exactly for the creeps of that kind (11,694 of 11,694 looks, 1,407 telling).
---
---Example `JungleCreepsManager:get(entity)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return JungleCreep|nil
function JungleCreepsManager.get(self, entity) end

---Computes the spawn cycle for a given game time.
---
---**In-game check:** right. Handed the clock's time: the same sum, which takes the time before the horn off once more: too small (2,704 of 2,704 looks, 2,348 of 2,704 telling). Handed the game time: the full minutes since the horn minus 1, so 0 at 1:00 (2,704 of 2,704 looks, 2,362 of 2,704 telling).
---
---The number of the last spawn of the camps, counted from 0. Hand it `GameRules.GetGameTime()`, it takes the time before the horn off by itself.
---
---Example `JungleCreepsManager:get_spawn_number(time)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param time number Time value used in the calculation.
---@return number
function JungleCreepsManager.get_spawn_number(self, time) end

---Initializes the neutral creep registry.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `JungleCreepsManager:init()`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
function JungleCreepsManager.init(self) end

---Checks whether an entity is a neutral creep.
---
---**In-game check:** right. Same as `NPC.IsNeutral` (11,694 of 11,694 looks, 1,407 telling).
---
---Example `JungleCreepsManager:is_neutral_creep(entity)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function JungleCreepsManager.is_neutral_creep(self, entity) end

---Marks a tracked neutral creep as dead.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCreepsManager:mark_as_dead(entity)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function JungleCreepsManager.mark_as_dead(self, entity) end

---Drops a neutral creep from the registry.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCreepsManager:remove_creep(entity)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function JungleCreepsManager.remove_creep(self, entity) end

---Reads the stack count from the associated modifier.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `JungleCreepsManager:update_creep_stacked_count(entity, modifier)`.
---@param self JungleCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@param modifier userdata Modifier handle.
function JungleCreepsManager.update_creep_stacked_count(self, entity, modifier) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCreepsManager.force_spawn_creep(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCreepsManager.get_dota_time_at(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCreepsManager.hurt_creep(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCreepsManager.seconds_to_spawn(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCreepsManager.set_creep_visible(...) end
