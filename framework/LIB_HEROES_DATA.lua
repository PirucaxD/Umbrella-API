---@meta

---Shares hero, target, item and timing data. The init_hero and init_ability methods wrap game objects.
---@class LIB_HEROES_DATA
---@field array_helpers LIB_HEROES_DATA.array_helpers
---@field debug_button LIB_HEROES_DATA.debug_button
---@field helpers LIB_HEROES_DATA.helpers
---@field override_settings LIB_HEROES_DATA.override_settings
---@field ui LIB_HEROES_DATA.ui
---@field unique_attack_range_func LIB_HEROES_DATA.unique_attack_range_func
---@field my_hero __HeroData Current wrapper for the local hero.
---@field curtime number Current game time.
---@field ping number Estimated network latency.
---@field tickcount integer Update tick counter.
---@field enemies table Enemy units.
---@field teammates table Allied units.
---@field heroes table List of known heroes.
---@field all_controlable_units table Player-controlled units. The original key spelling is preserved.
---@field is_combo boolean Indicates whether a combo is active.
---@field combo_target userdata|nil Current combo target.
---@field match_id any Match ID.
---@field game_state integer Current game phase.
---@field lobby_id any Lobby ID.
---@field map_short_name string Short map name.
---@field clock_time number Time shown on the match clock.
---@field update_funcs table List of update handlers.
---@field fountains table Fountain data for both teams.
---@field item_by_slot table Items cached by slot number.
---@field teleport_time_by_entity table Teleport time by entity.
---@field delay_call_list table Queue of deferred actions.
---@field delay_call_list_ex table Queue of extended deferred actions.
---@field entity_list table Entity cache.
---@field entity_list_by_classname table Entities indexed by class name.
---@field npcs_by_name table Units indexed by name.
---@field __cache_abilities_to_dispel any Referenced by 1_heroes_data_system.
---@field bound_hero_datas table Referenced by 1_heroes_data_system.
---@field combo_requested boolean Referenced by 1_heroes_data_system.
---@field draw_tick number Referenced by 1_heroes_data_system.
---@field driven_hero_refs table Referenced by 1_heroes_data_system.
---@field foreign_script_ui any Referenced by 1_heroes_data_system.
---@field is_in_entity_list any Referenced by 1_heroes_data_system.
---@field item any Referenced by auto_stun.
---@field items table Referenced by 1_heroes_data_system.
---@field last_script_is_foreign boolean Referenced by 1_render_lib.
---@field menu_name_to_dota_name any Referenced by procast_damage.
---@field modifier any Referenced by ancient_apparition_combo.
---@field multibox_value_dropped any Referenced by 1_heroes_data_system.
---@field need_init boolean Referenced by 1_heroes_data_system.
---@field need_init_callback any Referenced by 1_heroes_data_system.
---@field particles_for_radius any Referenced by techies_combo.
---@field particles_path_for_radius any Referenced by templar_assassin_combo.
---@field teleport_time any Referenced by xlib_bundled.
---@field units_to_ignore_in_combo table Referenced by 1_heroes_data_system.
---@field unknown_heroes table Referenced by 1_heroes_data_system.
---@field unknown_npcs table Referenced by 1_heroes_data_system.
---@field version_date string Referenced by 1_heroes_data_system.
LIB_HEROES_DATA = {}

---Adds a function to the hero variable refresh list.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_HEROES_DATA.add_func_to_reload_variables(func)`.
---@param func function Function to invoke.
function LIB_HEROES_DATA.add_func_to_reload_variables(func) end

---Checks the active cast phase and recent cast marker, clearing expired markers.
---
---**In-game check:** right: `false` before `mark_cast_in_flight` and `true` after it.
---
---Example `LIB_HEROES_DATA.cast_is_in_flight(ability)`.
---@param ability userdata Ability handle.
---@return boolean
function LIB_HEROES_DATA.cast_is_in_flight(ability) end

---Records the local hero's combo request and shares it with other heroes when multi-hero control is active.
---
---**In-game check:** answers, gave `false`.
---
---Example `LIB_HEROES_DATA.combo_key_state(hero_name, pressed)`.
---@param hero_name string Internal hero name.
---@param pressed boolean
---@return boolean
function LIB_HEROES_DATA.combo_key_state(hero_name, pressed) end

---Returns the allied or enemy fountain record or position. A non-nil third argument requests the full list.
---
---**In-game check:** right. Your own: the place of that fountain (663 of 663 looks, 663 telling). The enemy's: the place of that fountain (344 of 663 looks, 344 of 663 telling).
---
---**Not there since 24 December.** `fountain(true, true)` gives the place of your own fountain, `fountain(false, true)` that of the enemy's, and `fountain(true)` a record with two fields. The looks that differ are a mistake of ours: before version 1.5 the probe took an experience fountain on the map for the enemy's building. It differed only in three of the six matches of 23 December, and agreed in all 688 looks since.
---
---Example `LIB_HEROES_DATA.fountain(need_my)`.
---@param need_my boolean
---@param need_only_pos? boolean
---@param need_list? boolean
---@return table|Vector
function LIB_HEROES_DATA.fountain(need_my, need_only_pos, need_list) end

---Builds script-specific hero data, timers, caches, and targeting helpers. Returns 11 values.
---
---**In-game check:** right: all 11 results came back with the declared kinds, each time a probe called it.
---
---Result 1 is the record of your own hero (`my_hero`). Result 2 is a table of 16 hero fields and has no `ref`. Result 3 is a helper table made for your script. On 22 December it had 138 entries, against 127 in the shared `LIB_HEROES_DATA.helpers`. On 27 December it was down to 13: `get_combo_units`, `override_my_data` and eleven names that are in no shared table, ten of them missing in the definitions.
---
---**Correction:** The first result is declared as a plain table. It is the hero record, the same object as `LIB_HEROES_DATA.my_hero`. The second one is declared as a hero record. It holds 16 of its fields, but no `ref`.
---
---Example `local hero_lib, my_data, helpers = LIB_HEROES_DATA.get(items, linkbreakers, ui_items, ui, hero_name)`.
---@param items_system_list? table
---@param linkbreaker_list? table
---@param ui_items? table
---@param hero_script_ui? table
---@param bound_hero_name? string
---@return __HeroData hero_lib
---@return __HeroData my_data
---@return LIB_HEROES_DATA.script_helpers helpers
---@return table array_helpers
---@return table variables
---@return table linkbreaker
---@return table items_system
---@return table units_system
---@return function combo_inactive
---@return function combo_active
---@return table ability_system
function LIB_HEROES_DATA.get(items_system_list, linkbreaker_list, ui_items, hero_script_ui, bound_hero_name) end

---Finds a controllable hero by internal name among the local hero and controlled units.
---
---**In-game check:** right. Same as the local hero (`Heroes.GetLocal`) (8,141 of 8,141 looks, 8,141 telling).
---
---Asked with the name of the hero that was played, such as `npc_dota_hero_sniper`. The short name (`bex`) gave nil.
---
---Example `LIB_HEROES_DATA.get_controlled_hero(hero_name)`.
---@param hero_name string Internal hero name.
---@return userdata|nil
function LIB_HEROES_DATA.get_controlled_hero(hero_name) end

---Builds a hero-specific collection of geometry, damage, movement, and effect duration helpers.
---
---**In-game check:** differs. Closest to a new table on each call, with two entries.
---
---It does not bring the helpers back. By its description it makes a set of them for your hero. On 27 December it gave a table with `get_combo_units` and `override_my_data`, twice, and behind its index it had `get_target_movement_forward`, `last_rotation_time` and `predict_pos`: the same few that are left in `LIB_HEROES_DATA.helpers`. Nobody had called it before 24 December, so what it gave then is not known. Use instead: a documented call for each helper: without the helpers.
---
---**Correction:** The declared return is the table `LIB_HEROES_DATA.helpers`. Since 24 December, when that table lost nearly all of its functions, it is another one with two entries.
---
---Example `LIB_HEROES_DATA.get_helpers()`.
---@return LIB_HEROES_DATA.helpers
function LIB_HEROES_DATA.get_helpers() end

---Selects a target using range, mode, and filters. Uses hero-specific settings when ts_override is enabled.
---The second result contains additional selection data.
---
---**In-game check:** right: the enemy hero nearest to the cursor, as `Input.GetNearestHeroToCursor`, in 18 of 18 looks on 22 and 37 of 37 on 27 December.
---
---Hand the last answer back as `current_target` and it keeps it, in all 57 looks of these two days, also with the mouse on another enemy. It gives nobody when the nearest one is outside the Search Range of the player's menu, counted from the cursor: with 800 there the farthest it took stood at 791 and the nearest it left out at 805. Pass `true` as `ignore_ts_move` when you only want an answer. Without it the hero walks to the cursor while nobody can be selected. `ignore_list` works as a plain list of units, not as a set. `includes` restricted nothing in either shape. The first parameter is a hero record (`my_hero`).
---
---**Correction:** The text does not say that the call can move the hero. It does, unless `ignore_ts_move` is `true`.
---
---Example `local target, selection = LIB_HEROES_DATA.get_target(my_data, team_relation)`.
---@param my_data __HeroData Current hero data.
---@param team_relation? integer Team relation filter.
---@param current_target? userdata Previously selected entity, if any.
---@param includes? table Candidate restriction table.
---@param ignore_ts_move? boolean Skip the movement-related selection rule.
---@param ignore_list? table Targets excluded from this search.
---@param override_moving_units? any
---@return userdata|nil target
---@return table selection
function LIB_HEROES_DATA.get_target(my_data, team_relation, current_target, includes, ignore_ts_move, ignore_list, override_moving_units) end

---Wraps an ability, resolving string names through my_hero.ability_by_name.
---
---**In-game check:** answers.
---
---Gives an ability record, from a spell or from its name. Every call worked, eight with a spell and one with a name each time, and so did all 23 methods we called on the records. By its description it takes an item too, but the hero carried none in the demo games. The seven methods that cast, toggle or set up were left alone.
---
---Example `LIB_HEROES_DATA.init_ability(ref)`.
---@param ref userdata|string
---@return __AbilityData
function LIB_HEROES_DATA.init_ability(ref) end

---Returns a cached hero structure or creates one with the shared metatable.
---
---**In-game check:** answers.
---
---For your own hero it gives `my_hero`, which the library keeps fresh. For an enemy it gives a snapshot: health still read 1900 while the hero had 1476 and then 857, and in another game the place was up to 372 units behind. Call `init_hero(enemy)` again right before each read.
---
---Example `local data = LIB_HEROES_DATA.init_hero(hero)`.
---@param ref userdata
---@return __HeroData
function LIB_HEROES_DATA.init_hero(ref) end

---Rebuilds item indexes by slot and name, accounting for Blink, Dagon, and other variants.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_HEROES_DATA.inventory_update(ent)`.
---@param ent userdata Entity under consideration.
function LIB_HEROES_DATA.inventory_update(ent) end

---Returns the local hero's internal name when available.
---
---**In-game check:** right. Same as `NPC.GetUnitName` (8,141 of 8,141 looks, 8,141 telling).
---
---Example `LIB_HEROES_DATA.local_hero_name()`.
---@return string|nil
function LIB_HEROES_DATA.local_hero_name() end

---Stores the current game time so cast_is_in_flight can recognize a recent cast.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_HEROES_DATA.mark_cast_in_flight(ability)`.
---@param ability userdata Ability handle.
function LIB_HEROES_DATA.mark_cast_in_flight(ability) end

---Checks multi-hero control and resets the toggle when unit selection is incompatible.
---
---**In-game check:** answers, gave `false`.
---
---Example `LIB_HEROES_DATA.multibox_enabled()`.
---@return boolean
function LIB_HEROES_DATA.multibox_enabled() end

---Delegates to orbwalk to alternate attacks and movement.
---
---**In-game check:** answers.
---
---Call it on every update while you want to attack: `orb_walker(me, target, settings, true, 3)`. It gives attack and move orders to your hero. All 299 calls of 22 December and all 897 of 27 December worked, and the attacks came every 0.866 to 0.933 seconds where `NPC.GetSecondsPerAttack` said 0.866. `settings` can be an empty table that you keep between the calls. The function writes into it what the player has set on the menu page "Hit & Run": `enabled`, `need_attack`, `move_style`, `cant_attack`, `distance`, `distance_min_diff`, `kiting`, and `maximal_distance`, which has no line there. `distance` is Keep Distance, a share of your attack range with your own hull. With 75 Lion stepped back to 468 of 624 units between the attacks and lost none, and with 50 he came as close as 334. What each number stands for is on the page target, lock and orb walker.
---
---Example `LIB_HEROES_DATA.orb_walker(unit, target, settings, only_main_unit, timer_ticks)`.
---@param unit userdata
---@param target userdata Target of the operation.
---@param settings table
---@param only_main_unit boolean
---@param timer_ticks integer
function LIB_HEROES_DATA.orb_walker(unit, target, settings, only_main_unit, timer_ticks) end

---Selects script-bound hero data or falls back to local hero data.
---
---**In-game check:** answers: a table: 22 entries for `npc_dota_hero_bex`, 16 for the short name `bex`.
---
---The hero fields a script works with, such as `ability_by_name`, `max_mana`, `maxhp` and `selected_units`. Only the table for the full name has a `ref`, as `my_hero` does. The other one looks like the second result of `LIB_HEROES_DATA.get()`.
---
---Example `LIB_HEROES_DATA.script_hero_data(hero_name)`.
---@param hero_name string Internal hero name.
---@return table
function LIB_HEROES_DATA.script_hero_data(hero_name) end

---Checks whether the script applies to the local hero or an eligible ally under multi-hero control.
---
---**In-game check:** answers: yes for `npc_dota_hero_bex` while Bex was played, and no for the short name `bex`.
---
---Example `LIB_HEROES_DATA.script_is_relevant(hero_name)`.
---@param hero_name string Internal hero name.
---@return boolean
function LIB_HEROES_DATA.script_is_relevant(hero_name) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_HEROES_DATA.glyph_ready(...) end

---The helper table that `LIB_HEROES_DATA.get()` makes for a hero script, its third result: the shared helpers and the names below.
---@class LIB_HEROES_DATA.script_helpers: LIB_HEROES_DATA.helpers
local script_helpers = {}

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function script_helpers.auto_orb(...) end

---It said yes for a hero's data and an enemy unit in every look, 237 to 870 units away, also with an attack range of 250. So it is no range test. It gave nothing for one argument or none. We only know the calls we tried.
---@param ... any
---@return any
function script_helpers.auto_orb_target_check(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function script_helpers.can_cast_ability(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function script_helpers.can_cast_item(...) end

---By our reading it asks whether the hero whose record comes first can act. On 27 December it said yes for the record of an enemy in the 17 looks in which he was free, and nothing in the three in which he was stunned. For the own record it always said yes, with an enemy unit behind it or without, and with no argument too. It gave nothing for the data table of the entry call. A unit as the first argument raises an error: the first parameter is named `my_data_local`. We only know the calls we tried.
---@param ... any
---@return any
function script_helpers.can_combo(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function script_helpers.check_combo_target(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function script_helpers.damage_return_check(...) end

---A table seen in the game. What is in it is not known.
---@type table
script_helpers.hero_data = {}

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function script_helpers.pierces_spell_immunity(...) end

---It gave nothing in each of seven call forms, in every look of two demo games. What it wants is not understood. We only know the calls we tried.
---@param ... any
---@return any
function script_helpers.target_check(...) end
