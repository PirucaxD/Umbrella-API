---@meta

---Damage prediction rules for modifier_custom_damage.
---@class LIB_DAMAGE_PREDICTION.modifier_custom_damage
LIB_DAMAGE_PREDICTION.modifier_custom_damage = {}

---Caches Firestorm percentage burn damage and applies target magic resistance.
---
---**In-game check:** answers, gave `48.084`, asked with `modifier_abyssal_underlord_raid_boss` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_abyssal_underlord_firestorm_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_abyssal_underlord_firestorm_burn(attack_info, target, unit_info, hp, risk_hp) end

---Adjusts Death Rime damage for other Ancient Apparition debuff durations.
---
---**In-game check:** answers, gave `0` for `ancient_apparition_cold_feet`.
---
---It read `mod_info`, `time_to_damage` and `delta` from `attack_info`, and read `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_ancient_apparition_death_rime(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_ancient_apparition_death_rime(attack_info, target, unit_info, hp, risk_hp) end

---Checks for nearby allies before calculating Flux magical damage.
---
---**In-game check:** answers, gave `0`, asked with `modifier_arc_warden_runic_infusion` in place of its own effect.
---
---It read `mod_info` from `attack_info`, and read `json_info`, `mod` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_arc_warden_flux(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_arc_warden_flux(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Fiend's Grip pure tick damage from damage and tick interval.
---
---**In-game check:** answers, gave `75`, asked with `modifier_bane_ichor_of_nyctasha` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_bane_fiends_grip(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_bane_fiends_grip(attack_info, target, unit_info, hp, risk_hp) end

---Converts a share of attack damage to pure Smoldering Resin tick damage.
---
---**In-game check:** answers, gave `32.4`.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_batrider_smoldering_resin_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_batrider_smoldering_resin_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Reads Cinder Brew's m_flDamagePerTick or estimates it from total ignite damage.
---
---**In-game check:** answers, gave `56.75`, asked with `modifier_brewmaster_liquid_courage_passive` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_brewmaster_cinder_brew(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_brewmaster_cinder_brew(attack_info, target, unit_info, hp, risk_hp) end

---Applies Frostbite's separate creep multiplier.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_crystal_maiden_frostbite(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_crystal_maiden_frostbite(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Thunder Strike damage from strike number, start time and bonus.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker`, `damage_special_value` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_disruptor_thunder_strike(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_disruptor_thunder_strike(attack_info, target, unit_info, hp, risk_hp) end

---Combines flat and percentage components of Infernal Blade burn.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_doom_bringer_infernal_blade_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_doom_bringer_infernal_blade_burn(attack_info, target, unit_info, hp, risk_hp) end

---Applies magical mitigation to Magnetize damage per second.
---
---**In-game check:** answers, gave `51.005`, asked with `modifier_earth_spirit_stone_caller_innate` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_earth_spirit_magnetize(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_earth_spirit_magnetize(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Ember Spirit's periodic magical burn damage from modifier data.
---
---**In-game check:** differs: `4.655` for a tick, and the ticks did 6. That is 8 before resistances, where the spell's `damage` of 50 a second makes 10 for each 0.2 seconds.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_ember_spirit_immolation_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_ember_spirit_immolation_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Computes Black Hole pure damage including the Scepter percentage component.
---
---**In-game check:** answers, gave `348.8`, asked with `modifier_enigma_event_horizon_aura` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker`, `damage_special_value` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_enigma_black_hole_pull(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_enigma_black_hole_pull(attack_info, target, unit_info, hp, risk_hp) end

---Accounts for base and variable Midnight Pulse magical damage.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It gives the tick of the moment. The spell takes a share of the health, so the ticks get smaller while the target loses it: one Midnight Pulse went from 186 to 98 in three seconds. A sum over several ticks to come is too high. It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_enigma_midnight_pulse_damage(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_enigma_midnight_pulse_damage(attack_info, target, unit_info, hp, risk_hp) end

---Scales Time Dilation damage with the number of affected abilities.
---
---**In-game check:** answers, gave `0`, asked with `modifier_faceless_void_time_walk_tracker` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_faceless_void_time_dilation_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_faceless_void_time_dilation_slow(attack_info, target, unit_info, hp, risk_hp) end

---Counts nearby permanent and temporary trees for Curse of the Forest.
---
---**In-game check:** differs: `13.965` for a tick, by the `damage_per_second` of 24. Most ticks did 7 or 9, which fits the 12 of `treant_damage_per_second`, and two of ten did 14 and 17.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_furion_curse_of_the_forest(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_furion_curse_of_the_forest(attack_info, target, unit_info, hp, risk_hp) end

---Reads gnoll poison damage per second from the modifier or ability, defaulting to zero.
---
---**In-game check:** answers, gave `100`.
---
---It read `mod_info` from `attack_info`, and read `mod`, `mod_abil` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_gnoll_assassin_envenomed_weapon_poison(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_gnoll_assassin_envenomed_weapon_poison(attack_info, target, unit_info, hp, risk_hp) end

---Includes periodic Phantom's Embrace damage and its final burst.
---
---**In-game check:** right with a limit: 11 of 12 hits in the game did the damage it said.
---
---It read `mod_info`, `time_to_damage` and `delta` from `attack_info`, and read `json_info`, `damage_special_value`, `die_time` and `attacker` from `attack_info.mod_info`, and read `interval` from `attack_info.mod_info.json_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_grimstroke_ink_creature_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_grimstroke_ink_creature_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Spreads Bushwhack damage over the trap's tick intervals.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker`, `mod_abil` and `json_info` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_hoodwink_bushwhack_trap(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_hoodwink_bushwhack_trap(attack_info, target, unit_info, hp, risk_hp) end

---Accounts for Burning Spear stacks and percentage burn bonuses.
---
---**In-game check:** right: all 11 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_huskar_burning_spear_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_huskar_burning_spear_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Scales Chaos Meteor burn with Exort level.
---
---**In-game check:** answers, gave `23.275`, asked with `modifier_invoker_attack_visuals` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_invoker_chaos_meteor_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_invoker_chaos_meteor_burn(attack_info, target, unit_info, hp, risk_hp) end

---Resolves Ice Wall damage per second from Exort level.
---
---**In-game check:** answers, gave `20.947`, asked with `modifier_invoker_attack_visuals` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_invoker_ice_wall_slow_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_invoker_ice_wall_slow_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Estimates periodic magical damage from the innate Quas effect.
---
---**In-game check:** answers, gave `0`, asked with `modifier_invoker_attack_visuals` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_invoker_quas_intrinsic_dot(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_invoker_quas_intrinsic_dot(attack_info, target, unit_info, hp, risk_hp) end

---Caches Giant's Ring damage as a fraction of owner strength.
---
---**In-game check:** differs: `83.319` for a tick, and each of 13 ticks did 42. It ticks every half second, so this is the damage of a whole second.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_giants_ring_visual(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_giants_ring_visual(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Hydra's Breath poison damage using a 2.5 percent factor.
---
---**In-game check:** right: all 4 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_hydras_breath_poison(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_hydras_breath_poison(attack_info, target, unit_info, hp, risk_hp) end

---Determines Jidi Pollen Bag item damage from health, duration and tick interval.
---
---**In-game check:** answers, gave `69.8`.
---
---It read `mod_info` from `attack_info` and wrote `dmg_per_maxhp` into it, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_jidi_pollen_bag(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_jidi_pollen_bag(attack_info, target, unit_info, hp, risk_hp) end

---Uses one sixth of caster strength as raw Overwhelming Blink tick damage.
---
---**In-game check:** differs: `15.417` for a tick, a sixth of the strength of its hero. The ticks did 21, which is the strength divided by the 4.5 seconds of `duration`.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_overwhelming_blink_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_overwhelming_blink_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Combines Spirit Vessel's flat damage and enemy_hp_drain health component.
---
---**In-game check:** answers, gave `249.561`, asked with `modifier_lion_to_hell_and_back` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_spirit_vessel_damage(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_spirit_vessel_damage(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Witch Blade damage from caster intellect and item multiplier.
---
---**In-game check:** answers, gave `10299.657`, asked with `modifier_lion_to_hell_and_back` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_witch_blade_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_witch_blade_slow(attack_info, target, unit_info, hp, risk_hp) end

---Applies magical mitigation to Liquid Fire burn damage.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jakiro_liquid_fire_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jakiro_liquid_fire_burn(attack_info, target, unit_info, hp, risk_hp) end

---Estimates magical damage from the active Liquid Ice debuff.
---
---**In-game check:** answers, gave `0`, asked with `modifier_jakiro_double_trouble` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jakiro_liquid_ice_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jakiro_liquid_ice_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Selects pure or magical Macropyre damage using pure_damage_type.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod_abil`, `mod`, `damage_special_value` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jakiro_macropyre_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jakiro_macropyre_burn(attack_info, target, unit_info, hp, risk_hp) end

---Distributes Jidi Pollen Bag percentage damage over the effect's tick intervals.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jidi_pollen_bag(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_jidi_pollen_bag(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Kez katana physical bleed damage using remaining duration.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_kez_katana_bleed(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_kez_katana_bleed(attack_info, target, unit_info, hp, risk_hp) end

---Resolves Lina's burn from observed damage, initial magnitude and source ability.
---
---**In-game check:** answers, gave `71.056`, asked with `modifier_lina_slow_burn_intrinsic` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_lina_slow_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_lina_slow_burn(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Maledict bonus damage from the difference between starting and current health.
---
---**In-game check:** answers, gave `0`, asked with `modifier_item_grisgris` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_maledict(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_maledict(attack_info, target, unit_info, hp, risk_hp) end

---Calculates ordinary Maledict tick damage from AbilityDamage.
---
---**In-game check:** answers, gave `1022.4`, asked with `modifier_item_grisgris` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_maledict_dot(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_maledict_dot(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Heartstopper Aura damage from health percentage and regeneration contributions.
---
---**In-game check:** answers, gave `6.753`, asked with `modifier_necrolyte_sadist` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_necrolyte_heartstopper_aura_effect(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_necrolyte_heartstopper_aura_effect(attack_info, target, unit_info, hp, risk_hp) end

---Scales Dying Light pulse damage with Phoenix's missing health.
---
---**In-game check:** answers, gave `0`, asked with `modifier_phoenix_dying_light` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_phoenix_dying_light_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_phoenix_dying_light_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Dismember damage from Pudge's strength and tick count.
---
---**In-game check:** differs: `75.299` for a tick, and the ticks did 67, 67, 72 and 72.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_pudge_dismember(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_pudge_dismember(attack_info, target, unit_info, hp, risk_hp) end

---Distinguishes fixed Impalement creep damage from percentage health damage.
---
---**In-game check:** answers, gave `122.688`, asked with `modifier_ringmaster_dark_carnival_souvenirs` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_ringmaster_impalement_bleed(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_ringmaster_impalement_bleed(attack_info, target, unit_info, hp, risk_hp) end

---Distributes Shackles damage over channel time and tick intervals.
---
---**In-game check:** answers, gave `4.388`, asked with `modifier_shadow_shaman_fowl_play` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_shadow_shaman_shackles(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_shadow_shaman_shackles(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Last Word magical damage from its base and intellect multiplier.
---
---**In-game check:** answers, gave `310.848`, asked with `modifier_silencer_brain_drain` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_silencer_last_word(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_silencer_last_word(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Wraith King's physical curse damage from initial hit magnitude and critical multiplier.
---
---**In-game check:** answers, gave `181.853`, asked with `modifier_skeleton_king_vampiric_spirit_aura` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_skeleton_king_curse(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_skeleton_king_curse(attack_info, target, unit_info, hp, risk_hp) end

---Accounts for Shrapnel's faster tick mode when estimating magical damage.
---
---**In-game check:** right: all 3 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `attacker` and `damage_special_value` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_sniper_shrapnel_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_sniper_shrapnel_slow(attack_info, target, unit_info, hp, risk_hp) end

---Calculates Spear of Mars trail damage per tick from shard_dps and shard_interval.
---
---**In-game check:** answers, gave `0`, asked with `modifier_mars_dauntless` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_special_mars_spear_burning_trail_burn(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_special_mars_spear_burning_trail_burn(attack_info, target, unit_info, hp, risk_hp) end

---Divides Avalanche damage by tick count and applies magical mitigation.
---
---**In-game check:** answers, gave `40.86`, asked with `modifier_tiny_insurmountable` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_tiny_avalanche_stun(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_tiny_avalanche_stun(attack_info, target, unit_info, hp, risk_hp) end

---Resolves Tornado damage using near and far radii and tick cadence.
---
---**In-game check:** answers, gave `0`.
---
---It read `mod_info` from `attack_info`, and read `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_tornado_tempest_debuff(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_tornado_tempest_debuff(attack_info, target, unit_info, hp, risk_hp) end

---Scales primary Noxious Plague damage with target maximum health.
---
---**In-game check:** right: all 12 hits in the game did the damage it said.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `damage_special_value` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_noxious_plague_primary(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_noxious_plague_primary(attack_info, target, unit_info, hp, risk_hp) end

---Scales secondary Noxious Plague damage with the infected unit's maximum health.
---
---**In-game check:** answers, gave `6220`, asked with `modifier_venomancer_poison_sting_applier` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_noxious_plague_secondary(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_noxious_plague_secondary(attack_info, target, unit_info, hp, risk_hp) end

---Reads Poison Sting damage from m_iDamage or the fallback ability value.
---
---**In-game check:** agrees so far, not proven: it said `39`, and the spell has a value `damage` of the same size.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `damage_special_value` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_poison_sting(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_poison_sting(attack_info, target, unit_info, hp, risk_hp) end

---Reads Plague Ward poison damage from m_flDamage and applies magical mitigation.
---
---**In-game check:** answers, gave `19.5`.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_poison_sting_ward(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return number
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_venomancer_poison_sting_ward(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Nethertoxin damage growth from minimum to maximum over elapsed time.
---
---**In-game check:** answers, gave `0`, asked with `modifier_viper_predator` in place of its own effect.
---
---It read `mod_info`, `time_to_damage` and `delta` from `attack_info`, and read `mod`, `create_time` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_viper_nethertoxin(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_viper_nethertoxin(attack_info, target, unit_info, hp, risk_hp) end

---Accounts for Poison Attack stacks and a target-specific multiplier.
---
---**In-game check:** answers, gave `0`, asked with `modifier_viper_predator` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `json_info`, `mod`, `damage_special_value` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_viper_poison_attack_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_viper_poison_attack_slow(attack_info, target, unit_info, hp, risk_hp) end

---Computes Viper Strike magical damage from the live modifier.
---
---**In-game check:** answers, gave `1.308`, asked with `modifier_viper_predator` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_viper_viper_strike_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_viper_viper_strike_slow(attack_info, target, unit_info, hp, risk_hp) end

---Estimates Upheaval damage from elapsed time and damage per second.
---
---**In-game check:** our calls raised an error: attempt to index a nil value (field '?').
---
---It read `mod_info` from `attack_info`, and read `json_info`, `mod` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_warlock_upheaval(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_warlock_upheaval(attack_info, target, unit_info, hp, risk_hp) end

---Calculates half a second of Arctic Burn damage from forecast remaining health.
---
---**In-game check:** answers, gave `180.963`, asked with `modifier_special_bonus_attributes` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `mod_abil` and `attacker` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_winter_wyvern_arctic_burn_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_winter_wyvern_arctic_burn_slow(attack_info, target, unit_info, hp, risk_hp) end

---Computes Tether contact damage from the base value and tick rate.
---
---**In-game check:** answers, gave `34.912`, asked with `modifier_wisp_equilibrium` in place of its own effect.
---
---It read `mod_info` and `delta` from `attack_info`, and read `mod`, `attacker` and `mod_abil` from `attack_info.mod_info`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_wisp_tether_slow(attack_info, target, unit_info, hp, risk_hp)`.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_wisp_tether_slow(attack_info, target, unit_info, hp, risk_hp) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_death_prophet_spirit_siphon_slow(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_damage.modifier_item_vile_phial_poison(...) end
