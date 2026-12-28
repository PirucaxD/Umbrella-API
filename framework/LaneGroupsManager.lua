---@meta

---Groups lane creeps into waves and estimates each wave’s position.
---@class LaneGroupsManager
---@field groups_enemy table Referenced by tinker_combo.
---@field groups_invisible_enemy table Referenced by lane_creep_display.
LaneGroupsManager = {}

---Creates predicted groups for waves outside normal observation.
---
---**In-game check:** answers, gave nothing.
---
---Example `LaneGroupsManager:__spawn_w2s_groups(w2s_groups)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param w2s_groups any
---@return any
function LaneGroupsManager.__spawn_w2s_groups(self, w2s_groups) end

---Attaches a creep to its wave.
---
---**In-game check:** answers, gave a table with `creeps`, `creeps_refs`, `get_gold_bounty_cache`, `index_`, `is_ally_`, `lane`, `lane_bounds`, `lane_path` and more.
---
---Example `LaneGroupsManager:add_to_group(creep, group_type)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param creep any
---@param group_type any
---@return table|nil
function LaneGroupsManager.add_to_group(self, creep, group_type) end

---Checks for a change of ownership that invalidates wave membership.
---
---**In-game check:** answers, gave nothing, asked with `modifier_lion_to_hell_and_back` in place of its own effect.
---
---Example `LaneGroupsManager:anti_dominator_check(modifier, entity)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@param entity userdata Entity handle.
---@return any
function LaneGroupsManager.anti_dominator_check(self, modifier, entity) end

---Updates a wave when one of its creeps changes visibility.
---
---**In-game check:** answers, gave nothing.
---
---Example `LaneGroupsManager:creep_dormancy_change_handler(entity, dormancy_type)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@param dormancy_type any
---@return any
function LaneGroupsManager.creep_dormancy_change_handler(self, entity, dormancy_type) end

---Reports the current wave-tracking state for diagnostics.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LaneGroupsManager:dbg()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
function LaneGroupsManager.dbg(self) end

---Finds the group containing a creep.
---
---**In-game check:** right with a limit. Same as a group for every creep in sight (2,700 of 2,700 looks, 2,700 telling). Where it stands: a place at most 900 away from the creep it was found by (2,700 of 2,700 looks, 2,436 telling).
---
---Hand it the unit itself. The record of the same creep from `LaneCreepsManager` found nothing.
---
---Example `LaneGroupsManager:get_group_by_creep(arg2)`.
---Only the positional arity was recovered.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return table|nil
function LaneGroupsManager.get_group_by_creep(self, arg2) end

---Retrieves a tracked group by index.
---
---**In-game check:** differs in some looks. Closest to the same group that the lookup by its creep gives (2,555 of 2,700 looks, 2,555 of 2,700 telling).
---
---The index is the one `LaneGroup:index` gives. In about one look in twenty it found nothing or another group, one as often as the other. It differed on five days up to 28 December, and agreed in all 18 looks of the demo game since.
---
---Example `LaneGroupsManager:get_group_by_index(index)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param index integer Entry index.
---@return table|nil
function LaneGroupsManager.get_group_by_index(self, index) end

---Allocates the next group identifier.
---
---**In-game check:** answers, gave `63`.
---
---Example `LaneGroupsManager:get_new_group_index()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@return number
function LaneGroupsManager.get_new_group_index(self) end

---Initializes wave tracking and position updates.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LaneGroupsManager:init()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
function LaneGroupsManager.init(self) end

---Combines nearby groups on the same lane.
---
---**In-game check:** answers, gave nothing.
---
---Example `LaneGroupsManager:merge_near_groups(on_update_call)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param on_update_call boolean
---@return any
function LaneGroupsManager.merge_near_groups(self, on_update_call) end

---Detaches a creep from its current wave.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LaneGroupsManager:remove_from_group(creep)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param creep any
function LaneGroupsManager.remove_from_group(self, creep) end

---Drops a group when the removal criteria are met.
---
---**In-game check:** answers, gave nothing.
---
---Example `LaneGroupsManager:try_remove_group(group)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param group any
---@return any
function LaneGroupsManager.try_remove_group(self, group) end

---Checks whether a new predicted wave should be created.
---
---**In-game check:** answers, gave nothing.
---
---Example `LaneGroupsManager:try_spawn_w2s_groups()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@return any
function LaneGroupsManager.try_spawn_w2s_groups(self) end

---Recalculates the positions of tracked groups.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LaneGroupsManager:update_groups_positions()`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
function LaneGroupsManager.update_groups_positions(self) end

---Refreshes the group lists exposed to other modules.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LaneGroupsManager:update_public_field_groups(on_update_call)`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroupsManager Receiver supplied automatically by the colon call syntax.
---@param on_update_call boolean
function LaneGroupsManager.update_public_field_groups(self, on_update_call) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LaneGroupsManager.get_promoted_wave(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LaneGroupsManager.get_w2s_group_by_index(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LaneGroupsManager.try_add_unresolved_creeps(...) end
