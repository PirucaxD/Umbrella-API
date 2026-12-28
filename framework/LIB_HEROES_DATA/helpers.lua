---@meta

---Provides distance, timing, damage and effect calculations used across hero modules.
---@class LIB_HEROES_DATA.helpers
---@field attributes table Attribute getters indexed by numeric attribute code.
LIB_HEROES_DATA.helpers = {}

---Checks for the Scepter upgrade via NPC.HasScepter.
---
---**In-game check:** right. Same as `NPC.HasScepter` (26,998 of 26,998 looks, 2,954 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.aghanim(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.aghanim(ent) end

---Combines base spell amplification, the unique bonus, and the active Divine Rapier toggle in an eligible
---slot.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as 1 + (`NPC.GetBaseSpellAmp` + the unique spell amplification) / 100 (22,971 of 22,971 looks, 22,971 telling).
---
---**Not there since 24 December.** `NPC.GetBaseSpellAmp` alone is not all of it. Queen of Pain had 1.06 with a Kaya and 1.10 with a Kaya and Sange while that call said 0. The bonus of these items is in `NPC.GetModifierProperty` with `Enum.ModifierFunction.MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE_UNIQUE`. So this is the number to multiply a spell with.
---
---Example `LIB_HEROES_DATA.helpers.amplify(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.amplify(ent) end

---Returns remaining astral isolation time from astral and unsafe_astral modifier data.
---
---**In-game check:** differs in some looks. Closest to the time left of the state OUT_OF_GAME (26,813 of 26,972 looks, 73 of 231 telling).
---
---**Not there since 24 December.** Right for Astral Imprisonment: 51 of 52 looks on 21 December, with an Outworld Destroyer in the match. It leaves out other ways out of the game: 0 each time for the moment in which illusions are made (`modifier_manta_phase`, `modifier_rune_illusion`, `modifier_chaos_knight_phantasm`), for Phantom Lancer's Doppelganger (`modifier_phantomlancer_dopplewalk_phase`, up to a second), Void Spirit's Dissimilate (`modifier_void_spirit_dissimilate_phase`), Ringmaster's Funhouse Mirror (`modifier_ringmaster_funhouse_mirror_phase`) and Riki's Tricks of the Trade (`modifier_riki_tricks_of_the_trade_phase`). We left `include_unsafe_mods` out. By its name it may add them, which is not tested. Use instead: `NPC.GetStatesDuration` with OUT_OF_GAME.
---
---Example `LIB_HEROES_DATA.helpers.astral_duration(ent, include_unsafe_mods, disable_bkb_check)`.
---@param ent userdata Entity under consideration.
---@param include_unsafe_mods? boolean
---@param disable_bkb_check? any
---@return number
function LIB_HEROES_DATA.helpers.astral_duration(ent, include_unsafe_mods, disable_bkb_check) end

---Identifies the primary attribute and invokes its corresponding value getter.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as the total of the primary attribute, the sum of all three for a universal hero (22,971 of 22,971 looks, 22,971 telling).
---
---**Not there since 24 December.** Snapfire, a universal hero, had 58 = 21 + 16 + 21.
---
---Example `LIB_HEROES_DATA.helpers.attribute(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.attribute(ent) end

---Estimates camp exit time from movement speed and attack range and issues a movement order when
---appropriate.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.auto_stack(target, spot, local_data)`.
---@param target userdata Target of the operation.
---@param spot any
---@param local_data any
---@return boolean
function LIB_HEROES_DATA.helpers.auto_stack(target, spot, local_data) end

---Calculates remaining BKB protection time, clamped to zero.
---
---**In-game check:** differs in some looks. Closest to the time left of the state DEBUFF_IMMUNE (26,943 of 26,972 looks, 369 of 397 telling).
---
---**Not there since 24 December.** Right for Black King Bar itself, and in 369 of the 397 looks at a debuff immune hero. In the other 28, all from the matches of Sniper and Grimstroke, it said 0. By the time and the team they fit Ringmaster in the middle of his Tame the Beasts and the copies that Grimstroke makes with Dark Portrait, which is a guess. It gives the time of the modifier, not whether the immunity is in force: once it said 0.767 seconds for Pangolier at the end of his Rolling Thunder, when he was stunned and not immune any more. It differed only in the second of the two matches of 22 December and two of the six matches of 23 December, and agreed in all 8,193 looks since, 151 of them telling. Use instead: `NPC.GetStatesDuration` with DEBUFF_IMMUNE.
---
---Example `LIB_HEROES_DATA.helpers.bkb_duration(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.bkb_duration(ent) end

---Totals miss chance from blindness up to 100 and returns an estimated end time separately.
---
---**In-game check:** answers, gave `0`: 26,839, `55`: 68, `70`: 29, `65`: 6, others 2.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.blind_amount(ent)`.
---@param ent userdata Entity under consideration.
---@return any
---@return number
function LIB_HEROES_DATA.helpers.blind_amount(ent) end

---Finds the nearest relevant path point using intersections with circular modifier areas.
---
---**In-game check:** answers, gave `nil`: 3,537, a point: 8.
---
---**Not there since 24 December.** It gave a point eight times and nil in all other looks. By its description it steers around the circles of some modifiers, so nil probably means that there is nothing to walk around.
---
---**Correction:** The declared return is `number`. It gives a point, or nil.
---
---Example `LIB_HEROES_DATA.helpers.calc_safe_pos(your_pos, pos, your_hero_hull_radius, need_debug)`.
---@param your_pos any
---@param pos Vector
---@param your_hero_hull_radius number
---@param need_debug boolean
---@return Vector|nil
function LIB_HEROES_DATA.helpers.calc_safe_pos(your_pos, pos, your_hero_hull_radius, need_debug) end

---Returns the centroid by averaging the position vectors.
---
---**In-game check:** right: the middle (1, 1) for the four corners of a square.
---
---**Not there since 24 December.**
---
---**Correction:** The declared return is `number`. It gives a point.
---
---Example `LIB_HEROES_DATA.helpers.calculate_average_point(positions)`.
---@param positions any
---@return Vector
function LIB_HEROES_DATA.helpers.calculate_average_point(positions) end

---Checks whether the attacker and target allow a normal attack, accounting for teleporting and disarm.
---
---**In-game check:** answers, gave `true`: 19,322, `nil`: 3,869, `false`: 96.
---
---**Not there since 24 December.** It also answers nil. It said yes in the middle of the hero's own attack, so it does not mean that the hero is free right now.
---
---**Correction:** The declared return is `boolean`. It also answers nil.
---
---Example `LIB_HEROES_DATA.helpers.can_attack(source, target, ignore_ghost_check)`.
---@param source any
---@param target userdata Target of the operation.
---@param ignore_ghost_check? boolean
---@return boolean|nil
function LIB_HEROES_DATA.helpers.can_attack(source, target, ignore_ghost_check) end

---Tests whether ALWAYS_ETHEREAL_ATTACK is positive.
---
---**In-game check:** agrees so far, not proven. Same as the modifier property ALWAYS_ETHEREAL_ATTACK is above 0 (26,891 of 26,891 looks, none telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.can_attack_in_ghost(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.can_attack_in_ghost(ent) end

---Checks active Lotus Orb or Counterspell reflection and optionally Mirror Shield.
---
---**In-game check:** agrees so far, not proven. Same as `modifier_item_lotus_orb_active` is on the unit (26,889 of 26,889 looks, none telling).
---
---**Not there since 24 December.** It gave nil every time, where a yes or no is declared. Nobody carried a Lotus Orb in the games in which it was asked. Use instead: `XHelpers.XNPC:IsReflectsSpells(unit)`.
---
---**Correction:** The declared return is `boolean`. It answers nil when there is nothing to report.
---
---Example `LIB_HEROES_DATA.helpers.can_mirror_ability(ent, include_mirror_shield)`.
---@param ent userdata Entity under consideration.
---@param include_mirror_shield boolean
---@return boolean|nil
function LIB_HEROES_DATA.helpers.can_mirror_ability(ent, include_mirror_shield) end

---Treats movement as available when estimated control duration is at most zero.
---
---**In-game check:** differs in some looks. Closest to not stunned (25,330 of 26,969 looks, 23,959 of 24,872 telling).
---
---**Not there since 24 December.** It follows the framework's own control time and carries its misses: on 22 and 23 December it said yes in 921 of 2,633 looks at a stunned, hexed, taunted or rooted unit. Known by name are holds without an end time (Pudge's hook, the bounce off a rolling Pangolier, Kez's Grappling Claw, the hero Bex swallows with Engorge), Winter Wyvern's Cold Embrace, the moment in which Bex grows into Howling Mass, Pangolier in the middle of his own Swashbuckle or Shield Crash, and units that are invulnerable while they are held, such as in Invoker's Tornado. It also says yes in the middle of an attack. In the pull of Ringmaster's Wheel of Wonder, and for Legion Commander in her own Duel, it says no although none of the four states is on. Use instead: `NPC.HasState` for the states that stop your order.
---
---Example `LIB_HEROES_DATA.helpers.can_move(ent, igonre_hex)`.
---@param ent userdata Entity under consideration.
---@param igonre_hex? any
---@return boolean
function LIB_HEROES_DATA.helpers.can_move(ent, igonre_hex) end

---Projects a point onto an XY segment, clamps the projection to the endpoints, and returns a vector with z =
---0.
---
---**In-game check:** right: the point (5, 0) for the point (5, 5) next to the x axis.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.closest_point_on_line(start_point, end_point, point)`.
---@param start_point any
---@param end_point any
---@param point any
---@return Vector
function LIB_HEROES_DATA.helpers.closest_point_on_line(start_point, end_point, point) end

---Returns the longest remaining stun, hex, taunt, or root duration.
---
---**In-game check:** differs in some looks. Closest to the longest time left of STUNNED, HEXED, TAUNTED and ROOTED, and 0 while the unit is invulnerable (22,527 of 22,947 looks, 1,684 of 1,951 telling).
---
---**Not there since 24 December.** 0 for a unit that is invulnerable while it is held, such as in Invoker's Tornado, although it can not act then. Apart from that it missed 267 of the 1,866 looks at a held hero on 22 and 23 December, and the misses with a name are those of `stun_duration` and `root_duration`. On 21 December, when the probe did not ask about taunts and invulnerable units yet, 164 of 503 looks did not fit, for example a root of 2.3 seconds. For Legion Commander in her own Duel it gives the time the Duel has left, see `taunt_duration`. A hex counts unless `ignore_hex` is `true`. Use instead: `NPC.GetStatesDuration` with the states you care about.
---
---Example `LIB_HEROES_DATA.helpers.control_duration(ent, ignore_hex)`.
---@param ent userdata Entity under consideration.
---@param ignore_hex? boolean
---@return number
function LIB_HEROES_DATA.helpers.control_duration(ent, ignore_hex) end

---Queues a delayed callback using the game clock curtime.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.delay_call(delay, func, cache)`.
---@param delay number
---@param func function Function to invoke.
---@param cache table
function LIB_HEROES_DATA.helpers.delay_call(delay, func, cache) end

---Queues a delayed callback separately using os.clock().
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.delay_call_ex(delay, func, cache)`.
---@param delay number
---@param func function Function to invoke.
---@param cache table
function LIB_HEROES_DATA.helpers.delay_call_ex(delay, func, cache) end

---Computes the three-dimensional distance between vectors.
---
---**In-game check:** right: 13 from (0, 0, 0) to (3, 4, 12), so height counts.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.dist_to(vector_1, vector_2)`.
---@param vector_1 any
---@param vector_2 any
---@return number
function LIB_HEROES_DATA.helpers.dist_to(vector_1, vector_2) end

---Computes the distance between vectors in the XY plane.
---
---**In-game check:** right: 5 from (0, 0, 0) to (3, 4, 12), so height does not count.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.dist_to_2d(vector_1, vector_2)`.
---@param vector_1 any
---@param vector_2 any
---@return number
function LIB_HEROES_DATA.helpers.dist_to_2d(vector_1, vector_2) end

---Adjusts the incoming magic damage multiplier for ethereal effects and their expiration times.
---
---**In-game check:** right. Same as the damage handed in x `NPC.GetMagicalArmorDamageMultiplier` (8,151 of 8,151 looks, 8,151 telling).
---
---**Not there since 24 December.** The name misleads. It gives what magic resistance leaves of the damage for every unit, ethereal or not: your damage x `NPC.GetMagicalArmorDamageMultiplier`. A hero in the Ghost state (`modifier_ghost_state`) was no exception.
---
---Example `LIB_HEROES_DATA.helpers.etherials(ent, damage, timeoffset, need_multiplier)`.
---@param ent userdata Entity under consideration.
---@param damage number Damage amount.
---@param timeoffset? any
---@param need_multiplier? any
---@return number
function LIB_HEROES_DATA.helpers.etherials(ent, damage, timeoffset, need_multiplier) end

---Filters nearby heroes and tries groups of five down to one to find a center covering enough targets.
---
---**In-game check:** right. Same as a point when an enemy hero in sight is within the scan radius, and nil otherwise (662 of 663 looks, 184 of 185 telling).
---
---**Not there since 24 December.** With one hero in reach the point is his own place. It differed once, in one of the six matches of 23 December, and agreed in all 344 looks since, 105 of them telling.
---
---Example `LIB_HEROES_DATA.helpers.find_average_point(my_ent, my_team, scan_radius, radius, time, min_count, allow_invul, allow_bkb, allow_meepo_clone, is_teammates, need_debug)`.
---@param my_ent userdata
---@param my_team integer
---@param scan_radius number
---@param radius number Radius around the center point.
---@param time number Time value used in the calculation.
---@param min_count any
---@param allow_invul any
---@param allow_bkb any
---@param allow_meepo_clone any
---@param is_teammates boolean
---@param need_debug boolean
---@return Vector|nil
function LIB_HEROES_DATA.helpers.find_average_point(my_ent, my_team, scan_radius, radius, time, min_count, allow_invul, allow_bkb, allow_meepo_clone, is_teammates, need_debug) end

---Searches for an area target point and also returns the number of candidate units.
---
---**In-game check:** differs in some looks. Closest to a point that covers the target while it is in cast range, and none beyond (1,139 of 1,167 looks, 194 of 222 telling).
---
---**Not there since 24 December.** The first result is a point from which the spell covers the target, the second how many heroes it covers there. In 28 of 222 looks at a target in cast range it gave nothing.
---
---**Correction:** Two numbers are declared. The first result is a point, or nil when it finds none.
---
---Example `LIB_HEROES_DATA.helpers.find_best_point(my_pos, my_team, target, radius, time, cast_range, skip_self_check, is_teammates, include_illusion, include_creep, override_pos, need_debug)`.
---@param my_pos Vector
---@param my_team integer
---@param target userdata Target of the operation.
---@param radius number Radius around the center point.
---@param time number Time value used in the calculation.
---@param cast_range number
---@param skip_self_check boolean
---@param is_teammates boolean
---@param include_illusion boolean
---@param include_creep boolean
---@param override_pos Vector
---@param need_debug boolean
---@return Vector|nil
---@return number|nil
function LIB_HEROES_DATA.helpers.find_best_point(my_pos, my_team, target, radius, time, cast_range, skip_self_check, is_teammates, include_illusion, include_creep, override_pos, need_debug) end

---Returns the first intersection between a segment and the four sides of a box.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.find_box_point(spot, start_pos, end_pos)`.
---@param spot any
---@param start_pos Vector
---@param end_pos Vector
---@return any
function LIB_HEROES_DATA.helpers.find_box_point(spot, start_pos, end_pos) end

---Solves the ray-circle intersection and returns nil on a miss.
---
---**In-game check:** right: the near point (8, 0) for a ray along x and a circle at (10, 0) with radius 2.
---
---**Not there since 24 December.** It treats the ray as a whole line. For a ray that points away from the circle it still gives a point, (12, 0) in the same case.
---
---**Correction:** The declared return is `number`. It gives a point. And it is a line, not a ray: a ray that points away from the circle does not count as a miss.
---
---Example `LIB_HEROES_DATA.helpers.find_intersection_ray_to_circle(rayStart, rayDirection, sphereCenter, sphereRadius)`.
---@param rayStart any
---@param rayDirection any
---@param sphereCenter any
---@param sphereRadius any
---@return Vector|nil
function LIB_HEROES_DATA.helpers.find_intersection_ray_to_circle(rayStart, rayDirection, sphereCenter, sphereRadius) end

---Returns x and y coordinates of the intersection of two XY segments, or nil.
---
---**In-game check:** right: (5, 5) for the two diagonals of a square.
---
---**Not there since 24 December.**
---
---**Correction:** The declared return is `table`. It gives a `Vector`.
---
---Example `LIB_HEROES_DATA.helpers.find_segment_intersection(A, B, C, D)`.
---@param A any
---@param B any
---@param C any
---@param D any
---@return Vector|nil
function LIB_HEROES_DATA.helpers.find_segment_intersection(A, B, C, D) end

---Recursively generates combinations of the requested length as strings of indices without repetitions.
---
---**In-game check:** right: `"12"`, `"13"` and `"23"` for 2 out of a list of 3.
---
---**Not there since 24 December.** The texts are places in your list, one behind the other. From ten entries on they can not be told apart: `"112"` is 1 and 12, or 11 and 2.
---
---Example `LIB_HEROES_DATA.helpers.generate_combinations(arr, k)`.
---@param arr any
---@param k any
---@return string[]
function LIB_HEROES_DATA.helpers.generate_combinations(arr, k) end

---Generates subsets that contain the required element.
---
---**In-game check:** right: the four subsets of {1, 2, 3} that hold the 1.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.generate_combinations_with_element(input_list, element)`.
---@param input_list table
---@param element any
---@return table
function LIB_HEROES_DATA.helpers.generate_combinations_with_element(input_list, element) end

---Adjusts Aftershock radius for the level-dependent Echo Slam bonus.
---
---**In-game check:** not called: the match probe asks it by now, and no game has brought an answer yet.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.get_aftershock_range(hero_ref, aftershock_ability)`.
---@param hero_ref any
---@param aftershock_ability any
---@return number
function LIB_HEROES_DATA.helpers.get_aftershock_range(hero_ref, aftershock_ability) end

---Refines attack range using modifiers, autocast abilities, and hero-specific rules.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetAttackRange` + `NPC.GetAttackRangeBonus` + `NPC.GetHullRadius` (26,445 of 26,969 looks, 26,445 of 26,969 telling).
---
---**Not there since 24 December.** The range already holds the bonus and the hull radius of the unit itself. The hull of the target is not in it. For Ancient Apparition it counts the extra range of his Chilling Touch too, 60, 90, 120 and 150 by the level of the spell: it said 759 to 849 where the documented calls make 699, and 1,149 once he had the talent for 300 more.
---
---Example `LIB_HEROES_DATA.helpers.get_attack_range(func_target)`.
---@param func_target any
---@return number
function LIB_HEROES_DATA.helpers.get_attack_range(func_target) end

---Selects controlled combo units by ownership, search radius, and global or hero-specific settings.
---
---**In-game check:** answers, gave a table, with this many entries: `nil`: 2,880, `4`: 79, `1`: 70, `2`: 64, others 10.
---
---Asked without parameters, it gave nil for Queen of Pain, Sniper, Grimstroke, Legion Commander, Ancient Apparition and Undying, and for Arc Warden in nearly every look. A few times, late in a match, it gave him a list of one to four units, once of six. Beastmaster got a list of one or two in about four looks of ten. It is meant for units under your control, and his animals and the Tempest Double are that. So are the heroes that join your side in a demo game: there it had up to seven entries for Lion. Which units they were was not written down.
---
---Example `LIB_HEROES_DATA.helpers.get_combo_units(additional_units, only_creeps)`.
---@param additional_units any
---@param only_creeps any
---@return any
function LIB_HEROES_DATA.helpers.get_combo_units(additional_units, only_creeps) end

---Adjusts current movement speed for active modifiers such as Ice Wall.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetMoveSpeed` while the unit runs, 0 while it stands (26,807 of 26,968 looks, 13,737 of 13,865 telling). With `ignore_run_check`: `NPC.GetMoveSpeed` (26,685 of 26,946 looks, 26,685 of 26,946 telling).
---
---**Not there since 24 December.** It gives 0 for a unit that stands still. Pass `true` as `ignore_run_check` to get the speed anyway. Where it differs it is nearly always the lower number. In the matches with an Invoker it was often exactly half, such as 126 against 252, and its description does speak of his Ice Wall, so that may be on purpose, which is a guess. Others were 195 against 350, 140 against 310 for a hexed hero, 100 against 178.75 for a Weaver, and 0 for a Bex who ran at 295 or 340. It knows more for two heroes who move by a spell of their own, where `NPC.GetMoveSpeed` said 0.001: 550 for Pangolier in his Rolling Thunder and 100 for a Primal Beast. Use instead: `NPC.GetMoveSpeed`.
---
---Example `LIB_HEROES_DATA.helpers.get_move_speed(ent, ignore_run_check, ignore_river_bonus)`.
---@param ent userdata Entity under consideration.
---@param ignore_run_check? boolean
---@param ignore_river_bonus? boolean
---@return number
function LIB_HEROES_DATA.helpers.get_move_speed(ent, ignore_run_check, ignore_river_bonus) end

---Builds a path with GridNav.BuildPath and sums its segment lengths.
---
---**In-game check:** right. Same as the length of `GridNav.BuildPath` (218 of 218 looks, 217 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.get_path_distance(start_pos, end_pos)`.
---@param start_pos Vector
---@param end_pos Vector
---@return number
function LIB_HEROES_DATA.helpers.get_path_distance(start_pos, end_pos) end

---Returns the sign of a number as -1, 0, or 1.
---
---**In-game check:** right: -1 for -3 and 1 for 7.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.get_sign(num)`.
---@param num any
---@return number
function LIB_HEROES_DATA.helpers.get_sign(num) end

---Uses cached movement direction from forward_by_move, falling back to unit rotation.
---
---**In-game check:** differs in some looks. Closest to the way the unit faces (12,202 of 16,193 looks, 12,202 of 16,193 telling).
---
---It is the way a unit moved last, so it is meant to differ while the unit turns on the spot: by one degree at most in the first examples that were written out, by a right angle and more in the later ones. Now and then it raised an error inside the library ("attempt to index a nil value (local 'kp')"), so call it through `pcall`.
---
---Example `LIB_HEROES_DATA.helpers.get_target_movement_forward(target)`.
---@param target userdata Target of the operation.
---@return Vector
function LIB_HEROES_DATA.helpers.get_target_movement_forward(target) end

---Calculates remaining ethereal time from the ghost modifier expiration.
---
---**In-game check:** differs in some looks. Closest to the time left of `modifier_ghost_state` (26,955 of 26,971 looks, 89 telling).
---
---**Not there since 24 December.** It counts Necrophos's Ghost Shroud (`modifier_necrolyte_ghost_shroud_active`) too, in 16 looks. It differed only in the first of the two matches of 22 December, and agreed in all 19,111 looks since, 72 of them telling.
---
---Example `LIB_HEROES_DATA.helpers.ghost_duration(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.ghost_duration(ent) end

---Checks for a ready Aeon Disk in an active slot or an available Shadow Shaman Fowl Play passive.
---
---**In-game check:** right. Same as an Aeon Disk that is off cooldown (22,953 of 22,953 looks, 21 telling).
---
---**Not there since 24 December.** Owning the disk is not enough: it said yes in the 21 looks at a ready Aeon Disk and no in the 10 looks at one on cooldown. By its description a ready Fowl Play passive of Shadow Shaman counts too, and in one match it did say yes 97 times for a Shadow Shaman without an Aeon Disk.
---
---Example `LIB_HEROES_DATA.helpers.has_aeon(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.has_aeon(ent) end

---Adjusts outgoing damage for hero, item, and modifier bonuses.
---
---**In-game check:** answers, gave `100`.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.hero_damage_amp(ent, damage, caster, time_offset)`.
---@param ent userdata Entity under consideration.
---@param damage number Damage amount.
---@param caster userdata Unit that uses the ability.
---@param time_offset? any
---@return number
function LIB_HEROES_DATA.helpers.hero_damage_amp(ent, damage, caster, time_offset) end

---Returns remaining Hex duration, or zero when absent.
---
---**In-game check:** differs in some looks. Closest to the time left of the state HEXED (26,967 of 26,979 looks, 135 of 147 telling).
---
---**Not there since 24 December.** Right for Lion's Hex in the demo games and for a Scythe of Vyse in all 50 looks of 22 and 23 December. In the two matches of 21 December it missed 12 of 50 looks at a hexed hero, with up to 3.07 seconds left. It differed only in the two matches of 21 December, and agreed in all 22,953 looks since, 97 of them telling. Use instead: `NPC.GetStatesDuration` with HEXED.
---
---Example `LIB_HEROES_DATA.helpers.hex_duration(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.hex_duration(ent) end

---Estimates homing projectile travel time from projectile speed, position, and target movement.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.homing_projectile_time(projectile, target)`.
---@param projectile any
---@param target userdata Target of the operation.
---@return number
function LIB_HEROES_DATA.helpers.homing_projectile_time(projectile, target) end

---Checks for interruptible actions. For a teleport, may also return the starting position.
---
---**In-game check:** differs in some looks. Closest to `NPC.IsChannellingAbility` (26,605 of 26,891 looks, 175 of 266 telling).
---
---**Not there since 24 December.** It does not count every channel. For a channelled spell it said yes in all 57 looks of 21 December, in 25 of 41 on 22 December and in 93 of 137 on 23 December, for a teleport in 14 of 14, 30 of 46 and 122 of 155. One that it leaves out has a name: Riki's Tricks of the Trade, in which nobody can touch him. In the match with him it said no in 37 of 70 looks, and by the times those fell on his casts, while the 33 yes went with Pudge's Dismember and Primal Beast's Pulverize. In the demo games it said no in all 31 looks at Lion's Mana Drain. It also says yes for Snapfire's Mortimer Kisses, which the documented call does not count as a channel. So it is about casts worth breaking, not about channels as such. Its two flags for a teleport and a charge were left out.
---
---Example `LIB_HEROES_DATA.helpers.interrupt_ability_check(target, include_teleports, include_charge, exclude_relocate)`.
---@param target userdata Target of the operation.
---@param include_teleports boolean
---@param include_charge boolean
---@param exclude_relocate? boolean
---@return boolean
---@return Vector|nil
function LIB_HEROES_DATA.helpers.interrupt_ability_check(target, include_teleports, include_charge, exclude_relocate) end

---Tests the ATTACK_IMMUNE modifier state.
---
---**In-game check:** right. Same as the state ATTACK_IMMUNE (26,990 of 26,990 looks, 1,727 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_attack_immune(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_attack_immune(ent) end

---Detects an active basic or strong dispel, accounting for the source team.
---
---**In-game check:** answers, gave `nil`: 26,853, `true`: 36.
---
---**Not there since 24 December.** nil is its no: it never said `false`. It said yes in 34 looks of the match of 23 December with a Slark, which fits his Dark Pact, and in two of the one with an Oracle the day before. What was on the hero then was not written down.
---
---**Correction:** The declared return is `boolean`. It answers nil when there is nothing to report.
---
---Example `LIB_HEROES_DATA.helpers.is_basic_dispeling(npc)`.
---@param npc userdata Unit handle.
---@return boolean|nil
function LIB_HEROES_DATA.helpers.is_basic_dispeling(npc) end

---Tests numeric state 56, which this library treats as BKB protection.
---
---**In-game check:** right. Same as the state DEBUFF_IMMUNE (26,985 of 26,985 looks, 408 telling).
---
---**Not there since 24 December.** This is debuff immunity, which is what Black King Bar gives today. For magic immunity use `is_magic_immune`.
---
---Example `LIB_HEROES_DATA.helpers.is_bkb(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_bkb(ent) end

---Determines daylight while accounting for temporary cycles and Night Stalker's forced night.
---
---**In-game check:** right. Same as the time of day, with temporary day, temporary night and Night Stalker's night counted (3,652 of 3,652 looks, 2,178 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_day_time()`.
---@return boolean
function LIB_HEROES_DATA.helpers.is_day_time() end

---Tests the DISARMED modifier state.
---
---**In-game check:** right. Same as the state DISARMED (26,995 of 26,995 looks, 2,767 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_disarmed(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_disarmed(ent) end

---Detects buff removal effects such as Nullifier and Demonic Purge.
---
---**In-game check:** answers, gave `nil`: 26,877, `true`: 10.
---
---**Not there since 24 December.** nil is its no: it never said `false`. It said yes 10 times, all in the first match of 22 December. What was on the hero then was not written down.
---
---**Correction:** The declared return is `boolean`. It answers nil when there is nothing to report.
---
---Example `LIB_HEROES_DATA.helpers.is_dispeling_buffs(npc)`.
---@param npc userdata Unit handle.
---@return boolean|nil
function LIB_HEROES_DATA.helpers.is_dispeling_buffs(npc) end

---Tests MUTED, which prevents item use regardless of the source of the mute.
---
---**In-game check:** right. Same as the state MUTED (26,981 of 26,981 looks, 768 telling).
---
---**Not there since 24 December.** It says yes for every muted unit, Doom or not.
---
---Example `LIB_HEROES_DATA.helpers.is_doomed(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_doomed(ent) end

---Looks for a cached ethereal modifier from ghost_list.
---
---**In-game check:** differs in some looks. Closest to `modifier_ghost_state` is on the unit (26,966 of 26,982 looks, 89 telling).
---
---**Not there since 24 December.** It knows more than this one modifier: Necrophos's Ghost Shroud (`modifier_necrolyte_ghost_shroud_active`) counts too, in 16 looks. It differed only in the first of the two matches of 22 December, and agreed in all 19,116 looks since, 72 of them telling.
---
---Example `LIB_HEROES_DATA.helpers.is_ghosted(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_ghosted(ent) end

---Tests the HEXED modifier state.
---
---**In-game check:** right. Same as the state HEXED (26,996 of 26,996 looks, 159 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_hexed(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_hexed(ent) end

---Tests point containment by ray crossing and returns distances to each polygon edge separately.
---
---**In-game check:** right: yes inside and no outside of a square.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_in_polygon(point, points_table)`.
---@param point any
---@param points_table table
---@return boolean
function LIB_HEROES_DATA.helpers.is_in_polygon(point, points_table) end

---Checks that the entity is alive, active, selectable, vulnerable, and in play.
---
---**In-game check:** right. Same as alive, not dormant, selectable, not invulnerable and not out of the game (26,945 of 26,945 looks, 23,743 telling).
---
---**Not there since 24 December.** A good first filter before you use a unit as a target.
---
---Example `LIB_HEROES_DATA.helpers.is_interactable(npc)`.
---@param npc userdata Unit handle.
---@return boolean
function LIB_HEROES_DATA.helpers.is_interactable(npc) end

---Tests the INVULNERABLE modifier state.
---
---**In-game check:** right. Same as the state INVULNERABLE (26,994 of 26,994 looks, 2,180 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_invulnerable(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_invulnerable(ent) end

---Checks whether the HUD represents the local hero, accounting for Arc Warden's selected double.
---
---**In-game check:** right with a limit. Same as your own hero is the first of `Player.GetSelectedUnits` (1,973 of 1,986 looks, 1,965 of 1,977 telling).
---
---**Not there since 24 December.** `LIB_RENDER` has it now. Twelve times it said no although your own hero was the unit you had selected. Probably the panel showed another unit then, one that was only looked at. That is a guess. Once it said yes although it was neither.
---
---Example `LIB_HEROES_DATA.helpers.is_local_hero_hud(include_tempest_double)`.
---@param include_tempest_double boolean
---@return boolean
function LIB_HEROES_DATA.helpers.is_local_hero_hud(include_tempest_double) end

---Tests the MAGIC_IMMUNE modifier state.
---
---**In-game check:** right. Same as the state MAGIC_IMMUNE (26,996 of 26,996 looks, 690 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_magic_immune(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_magic_immune(ent) end

---Checks the NO_HEALTH_BAR flag for a hidden health bar.
---
---**In-game check:** right. Same as the state NO_HEALTH_BAR (26,990 of 26,990 looks, 1,660 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_no_hp_bar(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_no_hp_bar(ent) end

---Tests UNSLOWABLE in this snapshot, just like is_nonslowable. This does not establish root immunity.
---
---**In-game check:** right. Same as the state UNSLOWABLE (26,892 of 26,892 looks, 113 telling).
---
---**Not there since 24 December.** It reads UNSLOWABLE, the same state as `is_nonslowable`, and says nothing about roots. Yes for Weaver in Shukuchi.
---
---Example `LIB_HEROES_DATA.helpers.is_nonrootable(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_nonrootable(ent) end

---Checks for immunity to slowing effects via UNSLOWABLE.
---
---**In-game check:** right. Same as the state UNSLOWABLE (26,989 of 26,989 looks, 110 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_nonslowable(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_nonslowable(ent) end

---Tests whether OUT_OF_GAME temporarily removes the unit from play.
---
---**In-game check:** right. Same as the state OUT_OF_GAME (26,991 of 26,991 looks, 2,033 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_out_of_game(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_out_of_game(ent) end

---Checks the ROOTED, FROZEN, or TETHERED states.
---
---**In-game check:** right. Same as rooted, frozen or tethered (26,985 of 26,985 looks, 2,460 telling).
---
---**Not there since 24 December.** Wider than `XHelpers.XNPC:IsRooted`, which is the state ROOTED alone.
---
---Example `LIB_HEROES_DATA.helpers.is_rooted(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_rooted(ent) end

---Checks whether a target needs extra protection. Returns no value for Aegis, sufficient Shallow Grave time,
---or other covered defenses.
---
---**In-game check:** answers, gave `true`: 24,195, `nil`: 2,749.
---
---**Not there since 24 December.** It never said `false`, so nil is its no.
---
---**Correction:** The declared return is `boolean`. The text does say that it can give no value, the type does not.
---
---Example `LIB_HEROES_DATA.helpers.is_savable(npc, time)`.
---@param npc userdata Unit handle.
---@param time number Time value used in the calculation.
---@return boolean|nil
function LIB_HEROES_DATA.helpers.is_savable(npc, time) end

---Checks whether SILENCED prevents spellcasting.
---
---**In-game check:** right. Same as `NPC.IsSilenced` (26,985 of 26,985 looks, 1,625 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_silenced(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_silenced(ent) end

---Detects strong dispel effects, including Dark Pact pulses and Dazzle's physical body modifier.
---
---**In-game check:** answers, gave `false`: 26,853, `true`: 34.
---
---**Not there since 24 December.** The 34 yes are all from the match of 23 December with a Slark, which fits his Dark Pact. What was on the hero then was not written down.
---
---Example `LIB_HEROES_DATA.helpers.is_strong_dispeling(npc)`.
---@param npc userdata Unit handle.
---@return boolean
function LIB_HEROES_DATA.helpers.is_strong_dispeling(npc) end

---Checks stun and, by default, Hex. A true second flag checks only STUNNED.
---
---**In-game check:** right. Same as stunned or hexed (26,985 of 26,985 looks, 2,221 telling). With `only_stun`: `NPC.IsStunned` (26,985 of 26,985 looks, 2,092 telling).
---
---**Not there since 24 December.** A hexed unit counts as stunned. Pass `true` as `only_stun` when you want the stun alone.
---
---Example `LIB_HEROES_DATA.helpers.is_stunned(ent, only_stun)`.
---@param ent userdata Entity under consideration.
---@param only_stun? any
---@return boolean
function LIB_HEROES_DATA.helpers.is_stunned(ent, only_stun) end

---Checks for a forced attack via TAUNTED.
---
---**In-game check:** right. Same as the state TAUNTED (26,990 of 26,990 looks, 356 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_taunted(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_taunted(ent) end

---Checks whether UNSELECTABLE prevents unit selection.
---
---**In-game check:** right. Same as the state UNSELECTABLE (26,991 of 26,991 looks, 1,582 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_unselectable(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_unselectable(ent) end

---Checks general targeting restrictions and those specific to either team.
---
---**In-game check:** right. Same as one of the states UNTARGETABLE, UNTARGETABLE_ALLIED or UNTARGETABLE_ENEMY (26,985 of 26,985 looks, 152 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_untargetable(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_untargetable(ent) end

---Tests whether allies are barred from targeting the unit.
---
---**In-game check:** right. Same as the state UNTARGETABLE_ALLIED (26,895 of 26,895 looks, 45 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.is_untargetable_to_ally(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_untargetable_to_ally(ent) end

---Tests whether enemies are barred from targeting the unit.
---
---**In-game check:** right. Same as the state UNTARGETABLE_ENEMY (26,892 of 26,892 looks, 81 telling).
---
---**Not there since 24 December.** It goes by that one state. For a unit that nobody can target (UNTARGETABLE), such as one in Ringmaster's box, it said no, in all 46 looks at one.
---
---Example `LIB_HEROES_DATA.helpers.is_untargetable_to_enemy(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.is_untargetable_to_enemy(ent) end

---Checks whether an inventory slot is active, accounting for Spirit Bear and Techies exceptions.
---
---**In-game check:** right. Same as an item in the slots 0 to 5, 15 or 16 (4,068 of 4,068 looks, 3,182 telling).
---
---**Not there since 24 December.** Slot 15 is the town portal scroll and 16 the neutral item. The rest, such as the backpack, is a no.
---
---Example `LIB_HEROES_DATA.helpers.item_slot_is_active(item_owner, slot, ignore_techies_facet)`.
---@param item_owner any
---@param slot integer Slot number.
---@param ignore_techies_facet? boolean
---@return boolean
function LIB_HEROES_DATA.helpers.item_slot_is_active(item_owner, slot, ignore_techies_facet) end

---Updates cached position and direction and estimates time since the last direction change.
---
---**In-game check:** answers, gave a time in seconds and a direction, for example 93.7 and a `Vector`.
---
---Example `LIB_HEROES_DATA.helpers.last_rotation_time(target, disable_calc_forward_by_move_direction)`.
---@param target userdata Target of the operation.
---@param disable_calc_forward_by_move_direction boolean
---@return number
---@return Vector|nil
function LIB_HEROES_DATA.helpers.last_rotation_time(target, disable_calc_forward_by_move_direction) end

---Checks targeted spell protection via NPC.IsLinkensProtected.
---
---**In-game check:** right. Same as `NPC.IsLinkensProtected` (26,979 of 26,979 looks, 215 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.linken_sphere(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.linken_sphere(ent) end

---Clamps a number to the supplied minimum and maximum.
---
---**In-game check:** right: 5, -1 and 2 clamped to 0 and 3 gave 3, 0 and 2.
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.math_clamp(val, min, max)`.
---@param val any
---@param min number
---@param max number
---@return any
function LIB_HEROES_DATA.helpers.math_clamp(val, min, max) end

---Rounds down to a multiple of the requested step using floor(x / step) * step.
---
---**In-game check:** right: 2.6 with step 1 gave 2, and 2.26 with step 0.5 gave 2.
---
---**Not there since 24 December.** It always rounds down. The name suggests something else.
---
---Example `LIB_HEROES_DATA.helpers.math_round(what, step)`.
---@param what any
---@param step any
---@return number
function LIB_HEROES_DATA.helpers.math_round(what, step) end

---Estimates damage after Mana Shield from available mana and shield parameters, retaining 2% when mana
---suffices.
---
---**In-game check:** right. Same as the damage handed in, unchanged, for a unit without Mana Shield (15,868 of 15,868 looks, 15,868 telling).
---
---**Not there since 24 December.** No Medusa has played yet, so the shield itself is not tested.
---
---Example `LIB_HEROES_DATA.helpers.medusa_shield(ent, damage)`.
---@param ent userdata Entity under consideration.
---@param damage number Damage amount.
---@return number
function LIB_HEROES_DATA.helpers.medusa_shield(ent, damage) end

---Checks Mirror Shield availability and readiness and returns item data on success.
---
---**In-game check:** agrees so far, not proven. Same as `NPC.IsMirrorProtected` (26,979 of 26,979 looks, none telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.mirror_shield(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
---@return table|nil
function LIB_HEROES_DATA.helpers.mirror_shield(ent) end

---Returns a nonnegative estimate of the modifier's remaining duration.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as the time left of the modifier `NPC.GetModifier` gives for the name (84,140 of 84,140 looks, 10,151 telling).
---
---**Not there since 24 December.** When a unit has several modifiers of one name, that is not the longest of them. In the two matches of 21 December it was off in 142 looks, for example 0.234 against 0.867 seconds of a stun and 1.067 against 29.833 of a stacking debuff. Use instead: `Modifier.GetDieTime` on the modifier you mean.
---
---Example `LIB_HEROES_DATA.helpers.modifier_duration(ent, name)`.
---@param ent userdata Entity under consideration.
---@param name string Lookup name.
---@return number
function LIB_HEROES_DATA.helpers.modifier_duration(ent, name) end

---Adds or subtracts 360 degrees once when yaw falls outside the range from -180 to 180.
---
---**In-game check:** right: 270 gave -90 and -190 gave 170.
---
---**Not there since 24 December.** By its description it corrects by one full turn only, so bring larger angles into range yourself.
---
---Example `LIB_HEROES_DATA.helpers.normalize_yaw(angle)`.
---@param angle number
---@return number
function LIB_HEROES_DATA.helpers.normalize_yaw(angle) end

---Adjusts the magic damage multiplier to avoid counting the strongest active vulnerability twice.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.pma(npc, self_buff, m_a)`.
---@param npc userdata Unit handle.
---@param self_buff any
---@param m_a any
---@return number
function LIB_HEROES_DATA.helpers.pma(npc, self_buff, m_a) end

---Tests a point against a circular ability area and returns the calculated distance as well.
---
---**In-game check:** right. Same as the point is at most the radius away from the middle (3,544 of 3,544 looks, 91 telling). The second result: the distance on the map plane (3,544 of 3,544 looks, 3,541 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.point_in_aoe_skill_area(my_ent, target_pos, cast_pos, cast_range, radius, need_debug)`.
---@param my_ent userdata
---@param target_pos Vector
---@param cast_pos any
---@param cast_range number
---@param radius number Radius around the center point.
---@param need_debug boolean
---@return boolean
---@return number
function LIB_HEROES_DATA.helpers.point_in_aoe_skill_area(my_ent, target_pos, cast_pos, cast_range, radius, need_debug) end

---Tests a point against a linear ability area using heading and distance to the segment, including the
---Bloodstone area bonus.
---
---**In-game check:** right. Same as the point is at most the cast range away (3,544 of 3,544 looks, 673 telling).
---
---**Not there since 24 December.** Only the length was tested: the point was always on the line. The second result is the distance.
---
---Example `LIB_HEROES_DATA.helpers.point_in_linear_skill_area(my_ent, pos, cast_range, cast_pos, min_radius, max_radius, need_debug, override_start_pos, allowed_angle)`.
---@param my_ent userdata
---@param pos Vector
---@param cast_range number
---@param cast_pos any
---@param min_radius number
---@param max_radius number
---@param need_debug boolean
---@param override_start_pos? any
---@param allowed_angle? number
---@return boolean
---@return number
function LIB_HEROES_DATA.helpers.point_in_linear_skill_area(my_ent, pos, cast_range, cast_pos, min_radius, max_radius, need_debug, override_start_pos, allowed_angle) end

---Estimates final magical damage after resistance, amplification, barriers, and defenses.
---
---**In-game check:** right. Same as the damage handed in x the target's documented multiplier (1,152 of 1,152 looks, 1,152 telling).
---
---**Not there since 24 December.** `GTD` has it now. It is your damage times the target's magic multiplier. It does not know what a spell does: hand it the real damage. For a spell of your own hero look at `GTD.get_true_damage`.
---
---Example `LIB_HEROES_DATA.helpers.predict_magic_damage(ent, caster, damage, time_offset, manual_mods)`.
---@param ent userdata Entity under consideration.
---@param caster userdata Unit that uses the ability.
---@param damage number Damage amount.
---@param time_offset? any
---@param manual_mods? any
---@return number
function LIB_HEROES_DATA.helpers.predict_magic_damage(ent, caster, damage, time_offset, manual_mods) end

---Estimates final physical damage after armor, attack immunity, damage block, and defensive modifiers.
---
---**In-game check:** right. Same as the damage handed in x the target's documented multiplier (1,152 of 1,152 looks, 1,152 telling).
---
---**Not there since 24 December.** `GTD` has it now. It is your damage times the target's armor multiplier.
---
---Example `LIB_HEROES_DATA.helpers.predict_physic_damage(ent, caster, damage, time_offset, minus_armor, ignore_items_minus_armor, ignore_brooch, ignore_shield)`.
---@param ent userdata Entity under consideration.
---@param caster userdata Unit that uses the ability.
---@param damage number Damage amount.
---@param time_offset? any
---@param minus_armor? any
---@param ignore_items_minus_armor? boolean
---@param ignore_brooch? boolean
---@param ignore_shield? boolean
---@return number
function LIB_HEROES_DATA.helpers.predict_physic_damage(ent, caster, damage, time_offset, minus_armor, ignore_items_minus_armor, ignore_brooch, ignore_shield) end

---Projects target position using movement, speed, and remaining control time.
---
---**In-game check:** answers: measured against where the heroes really went.
---
---No better than a straight line. For heroes on the move it was off by 247 units after 0.5 s and by 503 after 1.0 s in the two matches of 21 December, and by 79 to 93 and 185 to 242 in the matches since. "He runs straight on" was off by 3 to 6 units more each time.
---
---Example `LIB_HEROES_DATA.helpers.predict_pos(my_ent, target, max_time, passed_time, proj_speed, move_speed, debug, start_pos, forward, target_pos, need_z_proj_calc, disable_calc_forward_by_move_direction)`.
---@param my_ent userdata
---@param target userdata Target of the operation.
---@param max_time number
---@param passed_time? number
---@param proj_speed? number
---@param move_speed? number
---@param debug? any
---@param start_pos? Vector
---@param forward? any
---@param target_pos? Vector
---@param need_z_proj_calc? boolean
---@param disable_calc_forward_by_move_direction? boolean
---@return Vector
---@return any
---@return number
---@return any
function LIB_HEROES_DATA.helpers.predict_pos(my_ent, target, max_time, passed_time, proj_speed, move_speed, debug, start_pos, forward, target_pos, need_z_proj_calc, disable_calc_forward_by_move_direction) end

---Estimates final pure damage after amplification, universal barriers, and hero-specific defenses.
---
---**In-game check:** right. Same as the damage handed in, unchanged (1,152 of 1,152 looks, 1,152 telling).
---
---**Not there since 24 December.** `GTD` has it now. It gave the damage back unchanged every time, so barriers and other defenses are not tested.
---
---Example `LIB_HEROES_DATA.helpers.predict_pure_damage(ent, caster, damage, time_offset, manual_mods, axe_culling_blade)`.
---@param ent userdata Entity under consideration.
---@param caster userdata Unit that uses the ability.
---@param damage number Damage amount.
---@param time_offset? any
---@param manual_mods? any
---@param axe_culling_blade? any
---@return number
function LIB_HEROES_DATA.helpers.predict_pure_damage(ent, caster, damage, time_offset, manual_mods, axe_culling_blade) end

---Adds turn time to the distance divided by projectile speed.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as distance / projectile speed + `NPC.GetTimeToFacePosition` + 0.15 seconds (1,788 of 1,788 looks, 1,788 telling).
---
---**Not there since 24 December.** It adds 0.15 seconds to that, such as 3.698 for 3.421 of flight and 0.127 of turning. The method of the same name of the hero record leaves the 0.15 out.
---
---Example `LIB_HEROES_DATA.helpers.projectile_travel_time(ent, distance, target_pos, projectile_speed)`.
---@param ent userdata Entity under consideration.
---@param distance number
---@param target_pos Vector
---@param projectile_speed number
---@return number
function LIB_HEROES_DATA.helpers.projectile_travel_time(ent, distance, target_pos, projectile_speed) end

---Estimates remaining root time with BKB protection taken into account.
---
---**In-game check:** differs in some looks. Closest to the time left of the state ROOTED (26,705 of 26,974 looks, 527 of 795 telling). With `disable_bkb_check`: the time left of the state ROOTED (22,734 of 22,948 looks, 416 of 627 telling).
---
---**Not there since 24 December.** It goes by the modifier, so some roots are missing: 268 of the 795 looks at a rooted hero in the ten matches of 21 to 23 December. The worst is the root of Bex's Cosmic Horrors (`modifier_bex_cosmic_horrors_rooted`): with an enemy Bex on the map it said 0 in 48 of 49 looks, and with an allied one it left out the same root on all five enemies. Known by name are also Treant Protector's Leech Seed (`modifier_treant_leech_seed_slow`), the root a Meat Hook puts on Pudge himself (`modifier_pudge_meat_hook_followthrough`), the one of a neutral creep (`modifier_spawnlord_master_freeze_root`), and heroes in the middle of their own move: Void Spirit's Dissimilate (`modifier_void_spirit_dissimilate_phase`) and Techies' Blast Off (`modifier_techies_suicide_leap`). For a debuff immune hero it says 0 unless `disable_bkb_check` is `true` (6 looks). Use instead: `NPC.GetStatesDuration` with ROOTED.
---
---Example `LIB_HEROES_DATA.helpers.root_duration(ent, disable_bkb_check)`.
---@param ent userdata Entity under consideration.
---@param disable_bkb_check? any
---@return number
function LIB_HEROES_DATA.helpers.root_duration(ent, disable_bkb_check) end

---Estimates turn time from the angle to the target and the unit's turn rate.
---
---**In-game check:** right. Same as `NPC.GetTimeToFacePosition` (23,287 of 23,287 looks, 20,522 telling).
---
---**Not there since 24 December.** Give it a position, not a unit.
---
---Example `LIB_HEROES_DATA.helpers.rotate_time(attacker, target_pos, need_calc_time_rotate_for_move)`.
---@param attacker userdata Source of the attack.
---@param target_pos Vector
---@param need_calc_time_rotate_for_move? any
---@return any
---@return number
function LIB_HEROES_DATA.helpers.rotate_time(attacker, target_pos, need_calc_time_rotate_for_move) end

---Tries target combinations, predicts positions, and checks how many heroes the area around their centroid
---covers.
---
---**In-game check:** not called by a probe. **Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.scan_average_point(n, radius, my_team, array, time, min_count, allow_invul, allow_bkb, team_enum, need_debug)`.
---@param n any
---@param radius number Radius around the center point.
---@param my_team integer
---@param array table
---@param time number Time value used in the calculation.
---@param min_count any
---@param allow_invul any
---@param allow_bkb any
---@param team_enum any
---@param need_debug boolean
---@return any
function LIB_HEROES_DATA.helpers.scan_average_point(n, radius, my_team, array, time, min_count, allow_invul, allow_bkb, team_enum, need_debug) end

---Checks for the Shard upgrade via NPC.HasShard.
---
---**In-game check:** right. Same as `NPC.HasShard` (26,998 of 26,998 looks, 2,722 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.shard(ent)`.
---@param ent userdata Entity under consideration.
---@return boolean
function LIB_HEROES_DATA.helpers.shard(ent) end

---Returns remaining silence duration or zero.
---
---**In-game check:** differs in some looks. Closest to the time left of the state SILENCED (26,450 of 26,978 looks, 573 of 1,094 telling).
---
---**Not there since 24 December.** It depends on where the silence comes from: in the ten matches of 21 to 23 December it missed 475 of the 1,047 looks at a silenced hero. Mostly it leaves out a silence that is one part of something else: of a hex (46 of 47 looks in the demo games, and that of a Scythe of Vyse, `modifier_sheepstick_debuff`), of Legion Commander's Duel (`modifier_legion_commander_duel`), of a pull (`modifier_enigma_black_hole_pull`, `modifier_ringmaster_wheel_mesmerize_pull`, `modifier_void_spirit_aether_remnant_pull`), of a fear (`modifier_ringmaster_tame_the_beasts_fear`), of Ringmaster's box (`modifier_ringmaster_the_box_buff`) or of Void Spirit's own Dissimilate (`modifier_void_spirit_dissimilate_phase`). Known by name are also Kez's Talon Toss (`modifier_kez_talon_toss_silence`), `modifier_crystal_maiden_crystal_clone_statue`, `modifier_radigull_eggstremism_slow` and `modifier_hoodwink_decoy_illusion`. Use instead: `NPC.GetStatesDuration` with SILENCED.
---
---Example `LIB_HEROES_DATA.helpers.silence_duration(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.silence_duration(ent) end

---Returns elapsed cast preparation time and whether the local hero's ability is in its cast phase.
---
---**In-game check:** right with a limit. Same as the time since the cast began, and 0 while the spell is not being cast (1,986 of 1,986 looks, 25 telling).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.skill_cast_time(skill_name)`.
---@param skill_name string
---@return number
function LIB_HEROES_DATA.helpers.skill_cast_time(skill_name) end

---Reduces damage by a percentage using damage * (100 - percent) / 100.
---
---**In-game check:** right: 75 for 100 damage and 25 percent.
---
---**Not there since 24 December.**
---
---**Correction:** The second parameter is described as a number of entries. It is the percentage that comes off.
---
---Example `LIB_HEROES_DATA.helpers.spec_armor(damage, count)`.
---@param damage number Damage amount.
---@param count integer Number of entries.
---@return number
function LIB_HEROES_DATA.helpers.spec_armor(damage, count) end

---Applies hero-specific mitigation rules including Bristleback, Dispersion, and Bulwark.
---
---**In-game check:** right with a limit. Magical damage: the damage handed in, unchanged, for a hero without Bristleback, Dispersion or Bulwark (15,431 of 15,535 looks, 15,431 of 15,535 telling). Physical damage: the damage handed in, unchanged, for a hero without Bristleback, Dispersion or Bulwark (15,431 of 15,535 looks, 15,431 of 15,535 telling).
---
---**Not there since 24 December.** For Bristleback, one of the heroes its description names, it gave 60 to 92 of 100. It knows more than those: 20 for Ursa in his Enrage (`modifier_ursa_enrage`), 80 to 92 for Luna under the shield of her Moon Glaives (`modifier_luna_moon_glaive_shield`), and for Pudge 8, 14, 20 or 26 points less, the block of his Flesh Heap at the four levels. A hero with an invisibility rune (`modifier_rune_invis`) got 75. That modifier was written down for a Techies, and a Sniper and a Bex with 75 were invisible at that time too. The Dota 2 wiki has the same 25 percent less damage for this rune.
---
---Example `LIB_HEROES_DATA.helpers.special_hero_reduce_damage(ent, damage, damage_type)`.
---@param ent userdata Entity under consideration.
---@param damage number Damage amount.
---@param damage_type integer
---@return number
function LIB_HEROES_DATA.helpers.special_hero_reduce_damage(ent, damage, damage_type) end

---Estimates remaining stun duration, optionally including Hex.
---
---**In-game check:** differs in some looks. Closest to the longest time left of STUNNED and HEXED, 0 while invulnerable (22,729 of 22,952 looks, 1,106 of 1,165 telling). With `only_stun`: the time left of STUNNED, 0 while invulnerable (22,729 of 22,952 looks, 1,012 of 1,071 telling).
---
---**Not there since 24 December.** 0 for a unit that is invulnerable while it is stunned, although it can not act then: in Invoker's Tornado, under Eul's Scepter, in Phantom Lancer's Doppelganger, in the moment in which illusions are made (`modifier_manta_phase`, `modifier_rune_illusion`). In the ten matches of 21 to 23 December it missed 338 of the 1,635 looks at a stunned or hexed hero, and this is the reason for 173 of the 232 misses of the last two of those days. It does not know pushes (`modifier_knockback`, `modifier_beastmaster_prima_roar_push`), the hop of Snapfire's cookie (`modifier_snapfire_firesnap_cookie_short_hop`), Cold Embrace (`modifier_winter_wyvern_cold_embrace`), the stun of a neutral creep (`modifier_frogmen_arm_of_the_deep_stun`) and the moment in which Bex grows into Howling Mass (`modifier_bex_howling_mass_transform`). For four holds it knows more than the state. Enigma's Black Hole renews its modifier all the time: it gave 3.9 seconds and counted down, where the state had 0.4 left. And the game sets no stun for Winter's Curse (`modifier_winter_wyvern_winters_curse`), for the pull of Void Spirit's Aether Remnant (`modifier_void_spirit_aether_remnant_pull`) and for that of Ringmaster's Wheel of Wonder (`modifier_ringmaster_wheel_mesmerize_pull`), while this function gives the time. In the demo games it was right. Use instead: `NPC.GetStatesDuration` with STUNNED and HEXED.
---
---**Correction:** The text calls the hex an option. It is the other way round: a hex counts by default, and `only_stun` leaves it out.
---
---Example `LIB_HEROES_DATA.helpers.stun_duration(ent, only_stun)`.
---@param ent userdata Entity under consideration.
---@param only_stun? any
---@return number
function LIB_HEROES_DATA.helpers.stun_duration(ent, only_stun) end

---Returns remaining forced attack time or zero.
---
---**In-game check:** differs in some looks. Closest to the time left of the state TAUNTED (26,898 of 26,978 looks, 278 of 324 telling).
---
---**Not there since 24 December.** It knows Axe's Berserker's Call and Legion Commander's Duel, right in all 278 looks at a hero under one of them. For Legion Commander herself it gives the time of her Duel too, in 34 looks, although the game sets no taunt on her. It does not know Winter Wyvern's Winter's Curse: 0 in all 46 looks at a hero who had to attack because of it. Use instead: `NPC.GetStatesDuration` with TAUNTED.
---
---Example `LIB_HEROES_DATA.helpers.taunt_duration(ent)`.
---@param ent userdata Entity under consideration.
---@return number
function LIB_HEROES_DATA.helpers.taunt_duration(ent) end

---Calculates direction with atan2 and returns it as the yaw component of an Angle.
---
---**In-game check:** right: a yaw of 45 degrees for the direction (1, 1).
---
---**Not there since 24 December.**
---
---Example `LIB_HEROES_DATA.helpers.to_angle(input)`.
---@param input any
---@return Angle
function LIB_HEROES_DATA.helpers.to_angle(input) end

---Estimates remaining airborne duration with invulnerability and BKB protection taken into account.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as the longest time left of Eul's Scepter, Wind Waker, Invoker's Tornado and Brewmaster's Storm Cyclone (22,944 of 22,944 looks, 58 telling).
---
---**Not there since 24 December.** Right in all 58 looks at a lifted hero on 23 December, 32 of them in Invoker's Tornado and 26 under Eul's Scepter. Whether Wind Waker and Brewmaster's Storm Cyclone count as well is not tested. The 36 looks that differ are from a match of 21 December with an Invoker, when the probe did not ask about his Tornado yet.
---
---Example `LIB_HEROES_DATA.helpers.tornado_duration(ent, disable_bkb_check)`.
---@param ent userdata Entity under consideration.
---@param disable_bkb_check? any
---@return number
function LIB_HEROES_DATA.helpers.tornado_duration(ent, disable_bkb_check) end

---Reads a special ability value by key, optionally passing a level.
---
---**In-game check:** right. Same as `Ability.GetLevelSpecialValueFor` (16,973 of 16,973 looks, 16,973 telling).
---
---**Not there since 24 December.** Without `lvl` it takes the level the spell has now.
---
---Example `LIB_HEROES_DATA.helpers.value(ability, value, lvl)`.
---@param ability userdata Ability handle.
---@param value any
---@param lvl? any
---@return number
function LIB_HEROES_DATA.helpers.value(ability, value, lvl) end

---Returns the signed 2D cross product x1*y2 - y1*x2.
---
---**In-game check:** right: -3 for (1, 2, 3) and (4, 5, 6).
---
---**Not there since 24 December.** It is the z part of the cross product, one number. It is not the product of two vectors.
---
---Example `LIB_HEROES_DATA.helpers.vector_mult(vec1, vec2)`.
---@param vec1 Vector
---@param vec2 Vector
---@return number
function LIB_HEROES_DATA.helpers.vector_mult(vec1, vec2) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.aura_die_time(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_active(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_angle(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_blocked(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_discover(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_is_generic(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_report(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.incoming_scale(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.is_bex_mass_predicted(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.magic_damage_wasted(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.mod_number(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.no_magic_damage_duration(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known. Not there since 24 December.
---@param ... any
---@return any
function LIB_HEROES_DATA.helpers.predict_attack_damage(...) end
