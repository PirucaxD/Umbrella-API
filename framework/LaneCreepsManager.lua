---@meta

---Associates lane creeps with waves and tracks their state.
---@class LaneCreepsManager
LaneCreepsManager = {}

---Registers a lane creep.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LaneCreepsManager:add_creep(entity)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function LaneCreepsManager.add_creep(self, entity) end

---Looks up a lane creep by entity.
---
---**In-game check:** right with a limit. Same as a record exactly for the creeps of that kind (11,687 of 11,694 looks, 10,280 of 10,287 telling).
---
---In 7 of the 410 looks of one match on 28 December it had no record for a ranged creep of our own side, although `is_lane_creep` said yes. The manager also has `get_unresolved` and `try_resolve_lane`, so we guess that a creep gets its record once its lane is known. It differed only in the two matches of 28 December, and agreed in all 57 looks of the demo game since.
---
---Example `LaneCreepsManager:get(entity)`.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return LaneCreep|nil
function LaneCreepsManager.get(self, entity) end

---Returns the first scheduled wave time.
---
---**In-game check:** answers, gave `3.883`.
---
---3.883 in the one game it was asked in.
---
---Example `LaneCreepsManager:get_first_spawn_time()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreepsManager.get_first_spawn_time(self) end

---Computes the wave number for a game time.
---
---**In-game check:** differs in some looks. Handed the clock's time: the same sum, which takes the time before the horn off once more: too small (2,617 of 2,704 looks, 2,595 of 2,704 telling). Handed the game time: the full half minutes since the horn, so 0 at 0:00 (2,636 of 2,704 looks, 2,636 of 2,704 telling).
---
---The number of the last wave, counted from 0. Hand it `GameRules.GetGameTime()`, it takes the time before the horn off by itself. The looks that differ came right at a half minute and are one wave behind. It differed on five days up to 28 December, and agreed in all 34 looks of the demo game since.
---
---Example `LaneCreepsManager:get_spawn_number(spawn_time)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param spawn_time number
---@return number
function LaneCreepsManager.get_spawn_number(self, spawn_time) end

---Prepares the lane creep index and event handlers.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LaneCreepsManager:init()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
function LaneCreepsManager.init(self) end

---Checks whether an entity is a lane creep.
---
---**In-game check:** right. Same as `NPC.IsLaneCreep` (11,694 of 11,694 looks, 10,287 telling).
---
---Example `LaneCreepsManager:is_lane_creep(entity)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function LaneCreepsManager.is_lane_creep(self, entity) end

---Marks a lane creep as dead.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LaneCreepsManager:mark_as_dead(entity)`.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function LaneCreepsManager.mark_as_dead(self, entity) end

---Removes a lane creep from tracking.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LaneCreepsManager:remove_creep(entity)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function LaneCreepsManager.remove_creep(self, entity) end

---Restores a creep's record when it respawns.
---
---**In-game check:** answers, gave nothing.
---
---Example `LaneCreepsManager:respawn_creep(entity)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreepsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return any
function LaneCreepsManager.respawn_creep(self, entity) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LaneCreepsManager.get_lane_paths(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LaneCreepsManager.get_unresolved(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LaneCreepsManager.try_resolve_lane(...) end
