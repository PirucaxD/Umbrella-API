---@meta

---Provides additional target, effect and entity checks.
---@class ZHelpers
---@field cliff_positions table Referenced by dark_seer_combo.
---@field menu_scale_table table Referenced by kez_combo.
---@field menu_scale_table_string table Referenced by kez_combo.
ZHelpers = {}

---Looks up an ability by name and checks readiness through IsCastable or CanBeExecuted with an optional
---predicate. Also returns init_ability data.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `ZHelpers:ability_is_ready(ability_name, ui_combo, is_castable_check)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param ui_combo any
---@param is_castable_check boolean
---@return any
function ZHelpers.ability_is_ready(self, ability_name, ui_combo, is_castable_check) end

---Checks a path to the target against current and predicted unit positions, path width and collision sizes.
---
---**In-game check:** answers, gave `true`: 764, `false`: 461.
---
---**Not there since 24 December.** Asked with a cast time of 0.3 seconds, a range, a width and a speed. With a range of 1,200 a yes came also for targets 2,722 and 7,945 units away. So it says whether something stands in the way, not whether the spell reaches. In the first match of 24 December every call raised an error, because the helper table it leaned on was nearly empty.
---
---Example `ZHelpers:can_hit_target_from_to(caster, target, start_position, _end_position, cast_time, range, hit_radius, speed, filter_func, check_backward, debug, disable_calc_forward_by_move_direction)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param caster userdata Unit that uses the ability.
---@param target any
---@param start_position Vector
---@param _end_position any
---@param cast_time number
---@param range number
---@param hit_radius number
---@param speed number
---@param filter_func function
---@param check_backward any
---@param debug any
---@param disable_calc_forward_by_move_direction boolean
---@return boolean
function ZHelpers.can_hit_target_from_to(self, caster, target, start_position, _end_position, cast_time, range, hit_radius, speed, filter_func, check_backward, debug, disable_calc_forward_by_move_direction) end

---Reads remaining attack cooldown from the unit's timer, defaulting to zero for missing or negative values.
---
---**In-game check:** answers, gave `0`: 23,953, `0.147`: 4, `0.450`: 4, `0.433`: 4, others 5,351.
---
---**Not there since 24 December.**
---
---Example `ZHelpers:get_attack_cooldown_left_time(npc)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function ZHelpers.get_attack_cooldown_left_time(self, npc) end

---Returns the remaining attack phase time from the unit timer, clamped to zero.
---
---**In-game check:** answers, gave `0`: 28,116, `0.052`: 4, `0.186`: 4, `0.019`: 3, others 1,189.
---
---**Not there since 24 December.**
---
---Example `ZHelpers:get_attack_phase_left_time(npc)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function ZHelpers.get_attack_phase_left_time(self, npc) end

---Builds a debuff duration multiplier from positive debuff_amp and stolen_debuff_amp values grouped by
---source.
---
---**In-game check:** answers, gave `1`.
---
---**Not there since 24 December.**
---
---Example `ZHelpers:get_duration_amp(target)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param target any
---@return number
function ZHelpers.get_duration_amp(self, target) end

---Returns the primary caster and ordered units using the explicit unit, selection or local hero.
---
---**In-game check:** right. Same as the unit of the order (21 of 21 looks, 21 telling).
---
---**Not there since 24 December.**
---
---Example `ZHelpers:get_order_caster(order_data)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param order_data any Order fields supplied by the dispatcher.
---@return userdata
---@return any
function ZHelpers.get_order_caster(self, order_data) end

---Scales base effect duration by caster amplification and one minus the target's resistance fraction.
---
---**In-game check:** answers, gave `2.500`: 211, `3`: 2.
---
---**Not there since 24 December.**
---
---Example `ZHelpers:get_predicted_spell_duration(caster, target, base_duration)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param caster userdata Unit that uses the ability.
---@param target any
---@param base_duration number
---@return number
function ZHelpers.get_predicted_spell_duration(self, caster, target, base_duration) end

---Estimates combined status resistance from unit modifiers as a fraction of one.
---
---**In-game check:** differs in some looks. Closest to both kinds of status resistance as a fraction, one after the other (29,082 of 29,352 looks, 397 of 466 telling).
---
---**Not there since 24 December.** A fraction: 0.16 is 16 percent. Each kind cuts what the other one leaves: 0.725 for a Ringmaster with the 75 percent of his Aeon Disk and the -10 of a Ceremonial Robe, where the game says 65 percent. That robe lowers the resistance of the enemies around its carrier, and this function gives the -0.1 for the carrier too, where the game says 0. Those were 256 of the 270 looks that differed on 23 December, a Bex and a Winter Wyvern with the robe. 3 were that Ringmaster, and 11 a Jakiro with -0.1, where what gave it is not known. In the first match of 24 December it said 0 for a Night Stalker who had 20 percent, in all 66 looks. The count next to this counts those as agreed, because one of the two kinds of resistance was 0 as well. Use instead: `XHelpers.XNPC:GetStatusResistance`, and mind that it is in percent.
---
---Example `ZHelpers:get_status_resistance(target)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param target any
---@return number
function ZHelpers.get_status_resistance(self, target) end

---Filters npc_dota_thinker effect carriers by associated ability, owner and team.
---
---**In-game check:** differs in some looks. Closest to the thinker is in the list (25 of 512 looks, 25 of 512 telling).
---
---**Not there since 24 December.** It found the Static Storm of Disruptor, a Whoopee Cushion of Ringmaster and the thinker of a Forager's Kit. It gave nothing for the thinkers of the map itself, such as the lotus pools and the experience fountains, and those are the misses. Asked with the name of the spell, the unit that has it and the team. In the first match of 24 December every call raised an error, because the helper table it leaned on was nearly empty.
---
---Example `ZHelpers:get_thinkers(ability_name, owner, team)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param owner userdata
---@param team integer Team number.
---@return table
function ZHelpers.get_thinkers(self, ability_name, owner, team) end

---Checks the attack animation registry and runs a specialized predicate when provided.
---
---**In-game check:** right: yes for `ACT_DOTA_ATTACK` and no for `ACT_DOTA_IDLE`.
---
---**Not there since 24 December.**
---
---Example `ZHelpers:is_attack_activity(activity, animation_name)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param activity any
---@param animation_name? string
---@return boolean
function ZHelpers.is_attack_activity(self, activity, animation_name) end

---Checks for nearby enemies, including last known positions of living heroes hidden for less than five
---seconds.
---
---**In-game check:** right with a limit. Same as an enemy hero in the circle that is in sight, or that went out of sight less than 5 seconds ago (2,060 of 2,065 looks, 797 of 801 telling).
---
---**Not there since 24 December.** Heroes only, a wave of creeps is a no. A hero who went into the fog counts for five more seconds, at the place where he was seen last. Up to 23 December five looks did not fit: four times no for a hero hidden for 0.2 to 3.3 seconds, and once yes with nobody there. In the first match of 24 December every call raised an error, because the helper table it leaned on was nearly empty.
---
---Example `ZHelpers:is_enemy_near(position, radius, include_couriers)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param include_couriers boolean
---@return boolean
function ZHelpers.is_enemy_near(self, position, radius, include_couriers) end

---Checks whether a point lies within a circle and optionally draws its boundary.
---
---**In-game check:** right: a point 100 units away is in a circle of 150 and not in one of 50.
---
---**Not there since 24 December.**
---
---Example `ZHelpers:is_in_aoe_area(check_position, center_position, radius, debug)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param check_position any
---@param center_position any
---@param radius number Radius around the center point.
---@param debug? any
---@return boolean
function ZHelpers.is_in_aoe_area(self, check_position, center_position, radius, debug) end

---Tests a point against a directed quadrilateral defined by length and starting and ending widths.
---
---**In-game check:** right: yes on the line, no 50 units beside it and no past its end.
---
---**Not there since 24 December.** In the first match of 24 December every call raised an error, because the helper table it leaned on was nearly empty.
---
---Example `ZHelpers:is_in_linear_area(check_position, start_pos, direction, range, start_radius, end_radius, debug)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param check_position any
---@param start_pos Vector
---@param direction Vector
---@param range number
---@param start_radius number
---@param end_radius number
---@param debug? any
---@return boolean
function ZHelpers.is_in_linear_area(self, check_position, start_pos, direction, range, start_radius, end_radius, debug) end

---Adjusts a point toward the target using range, allowance and offset. Returns nil beyond the allowed
---distance.
---
---**In-game check:** right: with a range of 300 and a radius of 100: the point itself at 200, the point at 300 for one at 350, and nil for one at 500.
---
---**Not there since 24 December.**
---
---**Correction:** The declared return is `number|nil`. It gives a point.
---
---Example `ZHelpers:position_clamp(my_pos, cast_position, cast_range, radius, try_extend)`.
---@param self ZHelpers Receiver supplied automatically by the colon call syntax.
---@param my_pos Vector
---@param cast_position Vector
---@param cast_range number
---@param radius number Radius around the center point.
---@param try_extend? any
---@return Vector|nil
function ZHelpers.position_clamp(self, my_pos, cast_position, cast_range, radius, try_extend) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function ZHelpers.get_attack_move_target(...) end
