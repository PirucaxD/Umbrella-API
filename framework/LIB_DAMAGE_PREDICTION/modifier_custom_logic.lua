---@meta

---Damage prediction rules for modifier_custom_logic.
---@class LIB_DAMAGE_PREDICTION.modifier_custom_logic
LIB_DAMAGE_PREDICTION.modifier_custom_logic = {}

---Detects Cinder Brew ignition using activity, tick damage and changes to expiry.
---
---**In-game check:** our calls raised an error: bad argument #1 to 'mod_die_time' (arg is not a Modifier).
---
---It read `mod` from `info_about_mod`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_brewmaster_cinder_brew(target, time, info_about_mod)`.
---@param target userdata Target of the operation.
---@param time number Time value used in the calculation.
---@param info_about_mod any
---@return any
function LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_brewmaster_cinder_brew(target, time, info_about_mod) end

---Checks whether the Astral Imprisonment caster and target are teammates.
---
---**In-game check:** answers, gave `false`.
---
---It read `attacker` from `info_about_mod`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_obsidian_destroyer_astral_imprisonment_prison(target, time, info_about_mod)`.
---@param target userdata Target of the operation.
---@param time number Time value used in the calculation.
---@param info_about_mod any
---@return boolean
function LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_obsidian_destroyer_astral_imprisonment_prison(target, time, info_about_mod) end

---Checks whether the Demonic Purge caster and target are teammates.
---
---**In-game check:** answers, gave `false` for `shadow_demon_demonic_purge`.
---
---It read `attacker` from `info_about_mod`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_shadow_demon_purge_slow(target, time, info_about_mod)`.
---@param target userdata Target of the operation.
---@param time number Time value used in the calculation.
---@param info_about_mod any
---@return boolean
function LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_shadow_demon_purge_slow(target, time, info_about_mod) end

---Tracks whether Psionic Trap has reached stage 3.5.
---
---**In-game check:** answers, gave `true`.
---
---It read `mod` from `info_about_mod`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_templar_assassin_trap_slow(target, time, info_about_mod)`.
---@param target userdata Target of the operation.
---@param time number Time value used in the calculation.
---@param info_about_mod any
---@return boolean
function LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_templar_assassin_trap_slow(target, time, info_about_mod) end

---Matches Plague Ward poison to active Poison Sting and application time.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_venomancer_poison_sting_ward(target, time, info_about_mod)`.
---@param target userdata Target of the operation.
---@param time number Time value used in the calculation.
---@param info_about_mod any
---@return boolean
function LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_venomancer_poison_sting_ward(target, time, info_about_mod) end

---Checks whether Tether has positive damage in the modifier or associated ability.
---
---**In-game check:** answers, gave `false`.
---
---It read `mod` and `mod_abil` from `info_about_mod`.
---
---Example `LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_wisp_tether_slow(target, time, info_about_mod)`.
---@param target userdata Target of the operation.
---@param time number Time value used in the calculation.
---@param info_about_mod any
---@return boolean
function LIB_DAMAGE_PREDICTION.modifier_custom_logic.modifier_wisp_tether_slow(target, time, info_about_mod) end
