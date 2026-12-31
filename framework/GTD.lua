---@meta

---Estimates damage using damage type, target modifiers and effects over time.
---@class GTD
---@field custom_damage GTD.custom_damage
---@field dot_meta GTD.dot_meta
---@field abilities_list table Ability data used in damage calculations.
GTD = {}

---Builds damage adjustments from source and target modifiers, including amplification and resistance
---changes.
---
---Example `GTD.build_manual_mods(caster_data, ent, abilities, damage_type_key)`.
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param abilities table
---@param damage_type_key any
---@return table|nil
function GTD.build_manual_mods(caster_data, ent, abilities, damage_type_key) end

---Observed in the game, not documented yet.
---
---Example `GTD.can_reuse_prefix_damage(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function GTD.can_reuse_prefix_damage(...) end

---Totals periodic damage within the time limit using per-second, per-tick, instance, or custom formulas.
---
---Example `GTD.compute_dot_total(caster_data, name, ent, ability, instant_damage, dot_cap)`.
---Returns the raw damage of all ticks, before resistance and without the first hit.
---@param caster_data __HeroData Cached data for the caster.
---@param name string Lookup name.
---@param ent userdata Entity under consideration.
---@param ability userdata Ability handle.
---@param instant_damage number Immediate damage component.
---@param dot_cap? any
---@return number
function GTD.compute_dot_total(caster_data, name, ent, ability, instant_damage, dot_cap) end

---Delegates bonus damage calculation to the underlying get_bonus_damage method.
---
---Example `GTD.get_bonus_damage(a, t, d, ttd)`.
---Removed from the game on 29 December 2026.
---@param a any
---@param t any
---@param d any
---@param ttd any
---@return number
function GTD.get_bonus_damage(a, t, d, ttd) end

---Estimates final damage for one item or ability, including damage type, target state, and other effects.
---
---Example `GTD.get_true_damage(caster_data, ent, name, ability, list, abilities, is_overall, ks_work_style_is_combo, dot_mode_full)`.
---Within 1 point of the real damage for 2,736 of 3,255 hits in the test games.
---The game rounds each hit up to a whole point, and down when the target has a barrier.
---Returns a single tick for Flux, Shrapnel, Ink Swell, Viper Strike, Corrosive Skin and Urn of Shadows.
---Returns the whole channel for Shackles and the whole wave for Sonic Wave.
---Returns 0 for most items, and the damage before resistance for a Dagon above level 1.
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param name string Lookup name.
---@param ability userdata Ability handle.
---@param list? table
---@param abilities? table
---@param is_overall? boolean
---@param ks_work_style_is_combo? any
---@param dot_mode_full? any
---@return number
function GTD.get_true_damage(caster_data, ent, name, ability, list, abilities, is_overall, ks_work_style_is_combo, dot_mode_full) end

---Returns total damage and a breakdown by name for a list of abilities and items, optionally including
---Phylactery.
---
---Example `GTD.get_true_damage_from_list(caster_data, ent, list, abilities, include_phylactery, dot_mode_full)`.
---Returns 0 when `list` is a set instead of an array.
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param list table Ability names in order.
---@param abilities table Maps each name to its ability or record.
---@param include_phylactery boolean
---@param dot_mode_full any
---@return number
---@return table
function GTD.get_true_damage_from_list(caster_data, ent, list, abilities, include_phylactery, dot_mode_full) end

---Finds the longest applicable damage-over-time effect in the supplied list.
---
---Example `GTD.list_max_dot_duration(caster_data, list, dot_cap)`.
---Returns 0 for Cold Feet, Ice Vortex, Ice Blast, Corrosive Skin, Shackles and Blood Grenade.
---@param caster_data __HeroData Cached data for the caster.
---@param list table
---@param dot_cap? any
---@return number
function GTD.list_max_dot_duration(caster_data, list, dot_cap) end

---Observed in the game, not documented yet.
---
---Example `GTD.magic_damage_wasted(...)`.
---Only the name was recovered.
---Moved from `LIB_HEROES_DATA.helpers` on 24 December 2026.
---@param ... any
---@return any
function GTD.magic_damage_wasted(...) end

---Checks whether debuff immunity blocks pure damage from a spell that cannot pierce it.
---
---Example `GTD.nulled_by_immunity(ability, ent)`.
---Verified in game.
---@param ability userdata Ability handle.
---@param ent userdata Entity under consideration.
---@return boolean
function GTD.nulled_by_immunity(ability, ent) end

---Observed in the game, not documented yet.
---
---Example `GTD.pass_close(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function GTD.pass_close(...) end

---Observed in the game, not documented yet.
---
---Example `GTD.pass_open(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function GTD.pass_open(...) end

---Observed in the game, not documented yet.
---
---Example `GTD.predict_attack_damage(...)`.
---Only the name was recovered.
---Moved from `LIB_HEROES_DATA.helpers` on 24 December 2026.
---@param ... any
---@return any
function GTD.predict_attack_damage(...) end

---Selects the physical, magical, or pure damage formula and applies target adjustments.
---
---Example `GTD.predict_damage(caster_data, ent, ability, damage, name, list, abilities, force_damage_type, is_overall, ks_work_style_is_combo)`.
---Requires `list` and `abilities`.
---Returns `damage` unchanged for a Dagon above level 1.
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param ability userdata Ability handle.
---@param damage number Damage amount.
---@param name string Lookup name.
---@param list table
---@param abilities table
---@param force_damage_type any
---@param is_overall boolean
---@param ks_work_style_is_combo any
---@return number
function GTD.predict_damage(caster_data, ent, ability, damage, name, list, abilities, force_damage_type, is_overall, ks_work_style_is_combo) end

---Estimates final magical damage after resistance, amplification, barriers, and defenses.
---
---Example `GTD.predict_magic_damage(ent, caster, damage, time_offset, manual_mods)`.
---Moved from `LIB_HEROES_DATA.helpers` on 24 December 2026.
---@param ent userdata Entity under consideration.
---@param caster userdata Unit that uses the ability.
---@param damage number Damage amount.
---@param time_offset? any
---@param manual_mods? any
---@return number
function GTD.predict_magic_damage(ent, caster, damage, time_offset, manual_mods) end

---Estimates final physical damage after armor, attack immunity, damage block, and defensive modifiers.
---
---Example `GTD.predict_physic_damage(ent, caster, damage, time_offset, minus_armor, ignore_items_minus_armor, ignore_brooch, ignore_shield)`.
---Moved from `LIB_HEROES_DATA.helpers` on 24 December 2026.
---@param ent userdata Entity under consideration.
---@param caster userdata Unit that uses the ability.
---@param damage number Damage amount.
---@param time_offset? any
---@param minus_armor? any
---@param ignore_items_minus_armor? boolean
---@param ignore_brooch? boolean
---@param ignore_shield? boolean
---@return number
function GTD.predict_physic_damage(ent, caster, damage, time_offset, minus_armor, ignore_items_minus_armor, ignore_brooch, ignore_shield) end

---Estimates final pure damage after amplification, universal barriers, and hero-specific defenses.
---
---Example `GTD.predict_pure_damage(ent, caster, damage, time_offset, manual_mods, axe_culling_blade)`.
---Moved from `LIB_HEROES_DATA.helpers` on 24 December 2026.
---@param ent userdata Entity under consideration.
---@param caster userdata Unit that uses the ability.
---@param damage number Damage amount.
---@param time_offset? any
---@param manual_mods? any
---@param axe_culling_blade? any
---@return number
function GTD.predict_pure_damage(ent, caster, damage, time_offset, manual_mods, axe_culling_blade) end

---Observed in the game, not documented yet.
---
---Example `GTD.prepare_plan(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function GTD.prepare_plan(...) end

---Reads a numeric AbilityValues field from KeyValues at the ability's current level.
---
---Example `GTD.resolve_kv_field(ability, name, key)`.
---Reads the base value from the game files, without talents.
---@param ability userdata Ability handle.
---@param name string Lookup name.
---@param key any
---@return number
function GTD.resolve_kv_field(ability, name, key) end

---Observed in the game, not documented yet.
---
---Example `GTD.set_ignore_barriers(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function GTD.set_ignore_barriers(...) end

---Estimates time to impact for a single cast, including turning and projectile travel.
---
---Example `GTD.single_cast_time(caster_data, name, ent, ability)`.
---Does not include the cast point.
---@param caster_data __HeroData Cached data for the caster.
---@param name string Lookup name.
---@param ent userdata Entity under consideration.
---@param ability userdata Ability handle.
---@return number
function GTD.single_cast_time(caster_data, name, ent, ability) end

---Estimates the duration of a sequence from cast types and available items and abilities.
---
---Example `GTD.total_cast_time(caster_data, ent, list, stop_name, ks_work_style_is_combo)`.
---Counted one cast point for a combo of four abilities, so the result is too short.
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param list table
---@param stop_name string
---@param ks_work_style_is_combo any
---@return number
function GTD.total_cast_time(caster_data, ent, list, stop_name, ks_work_style_is_combo) end
