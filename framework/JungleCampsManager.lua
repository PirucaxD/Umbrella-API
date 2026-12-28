---@meta

---Tracks camp occupancy and neutral creep spawn cycles.
---@class JungleCampsManager
---@field camps table Referenced by jungle_bot.
JungleCampsManager = {}

---Checks whether control of a neutral unit has changed.
---
---**In-game check:** answers, gave nothing, asked with `modifier_lion_to_hell_and_back` in place of its own effect.
---
---Example `JungleCampsManager:anti_dominator_check(modifier, entity)`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@param entity userdata Entity handle.
---@return any
function JungleCampsManager.anti_dominator_check(self, modifier, entity) end

---Updates the camp after a change in creep visibility.
---
---**In-game check:** answers, gave nothing.
---
---Example `JungleCampsManager:dormancy_change_handler(entity, dormancy_type)`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@param dormancy_type any
---@return any
function JungleCampsManager.dormancy_change_handler(self, entity, dormancy_type) end

---Looks up a camp by index.
---
---**In-game check:** right with a limit. Same as the same group that the lookup by its creep gives (993 of 993 looks, 993 telling).
---
---The index is the one `LaneGroup:index` gives for a camp.
---
---Example `JungleCampsManager:get_by_index(arg2)`.
---Only the positional arity was recovered.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return table|nil
function JungleCampsManager.get_by_index(self, arg2) end

---Finds the camp containing a particular creep.
---
---**In-game check:** differs in some looks. Closest to a group for every creep in sight (993 of 1,207 looks, 993 of 1,207 telling). Where it stands: a place at most 900 away from the creep it was found by (264 of 273 looks, 264 of 273 telling).
---
---Hand it the unit itself. The record of the same creep from `JungleCreepsManager` found nothing. For about every fifth creep in sight it had no camp. Written out were Froglets, Tadpoles, trolls (`neutral_dark_troll`, `neutral_forest_troll_berserker`), `neutral_centaur_outrunner`, `neutral_centaur_khan`, `neutral_prowler_acolyte`, `neutral_polar_furbolg_ursa_warrior` and `neutral_eimermole_foreman`.
---
---Example `JungleCampsManager:get_camp_by_creep(arg2)`.
---Only the positional arity was recovered.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return table|nil
function JungleCampsManager.get_camp_by_creep(self, arg2) end

---Returns the current neutral spawn cycle.
---
---**In-game check:** answers, gave `1`.
---
---Example `JungleCampsManager:get_current_spawn_number()`.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCampsManager.get_current_spawn_number(self) end

---Returns the preceding neutral spawn cycle.
---
---**In-game check:** answers, gave `1`.
---
---Example `JungleCampsManager:get_previous_spawn_number()`.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCampsManager.get_previous_spawn_number(self) end

---Builds the camp registry and registers its update handlers.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `JungleCampsManager:init()`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
function JungleCampsManager.init(self) end

---Initializes a camp's stack count from the creep record.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `JungleCampsManager:on_creep_stacked_count_init(creep)`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param creep any
function JungleCampsManager.on_creep_stacked_count_init(self, creep) end

---Reconciles camp states at the start of a game minute.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCampsManager:on_game_minute_changed()`.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
function JungleCampsManager.on_game_minute_changed(self) end

---Removes a creep from its assigned camp.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCampsManager:remove_from_camp(creep)`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param creep any
function JungleCampsManager.remove_from_camp(self, creep) end

---Uses sound events to refresh camp observations.
---
---**In-game check:** answers, gave nothing.
---
---It read `name` from `data`.
---
---Example `JungleCampsManager:start_sound_handler(data)`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param data table Input data for this handler.
---@return any
function JungleCampsManager.start_sound_handler(self, data) end

---Tries to match a neutral creep to its camp.
---
---**In-game check:** answers, gave nothing.
---
---Example `JungleCampsManager:try_attach_creep_to_camp(creep)`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@param creep any
---@return any
function JungleCampsManager.try_attach_creep_to_camp(self, creep) end

---Retries matching creeps that still have no camp.
---
---**In-game check:** answers, gave nothing.
---
---Example `JungleCampsManager:try_attach_non_attached()`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@return any
function JungleCampsManager.try_attach_non_attached(self) end

---Checks whether new neutral spawns are due.
---
---**In-game check:** answers, gave nothing.
---
---Example `JungleCampsManager:try_spawn_creeps()`.
---Parameter names are inferred from a matching debug record.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
---@return any
function JungleCampsManager.try_spawn_creeps(self) end

---Determines which camps have been cleared.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCampsManager:update_camps_is_farmed()`.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
function JungleCampsManager.update_camps_is_farmed(self) end

---Updates camp categories based on observed units.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `JungleCampsManager:update_camps_type()`.
---@param self JungleCampsManager Receiver supplied automatically by the colon call syntax.
function JungleCampsManager.update_camps_type(self) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_golem_parent_camp(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_guaranteed_missing_neutrals(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_neutral_group_main_icon(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_neutral_group_neutrals(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_neutral_groups(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_possible_neutral_groups(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.get_spawn_templates(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.match_golem_split_death(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.seconds_to_spawn(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function JungleCampsManager.try_restore_creep(...) end
