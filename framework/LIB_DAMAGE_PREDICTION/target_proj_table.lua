---@meta

---One entry per numeric projectile key. Each captured formula is described below.
---@class ProjectileDamageRule
---@field custom_damage fun(context: any, attacker: userdata, target: userdata, ability: userdata, projectile: any, time: number): any, any
local ProjectileDamageRule = {}

---Use a numeric key from the snapshot to select a projectile rule.
---@class LIB_DAMAGE_PREDICTION.target_proj_table
---@field [integer] ProjectileDamageRule
LIB_DAMAGE_PREDICTION.target_proj_table = {}

---Formula for projectile key 3389845738169149041.
---@class Rule_3389845738169149041: ProjectileDamageRule
local Rule_3389845738169149041 = {}

---Resolves the bound projectile formula and returns the mitigated result as both damage bounds.
---
---**In-game check:** answers, gave `187.005`, `187.005` for `necrolyte_death_pulse`.
---
---The number stands for the projectile of `necrolyte_death_pulse`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[3389845738169149041].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[3389845738169149041].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_3389845738169149041.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key 353502322412572794.
---@class Rule_353502322412572794: ProjectileDamageRule
local Rule_353502322412572794 = {}

---Calculates magical projectile damage from hero attributes and damage_min and damage_max limits.
---
---**In-game check:** answers, gave `113.116`, `309.557` for `morphling_adaptive_strike_agi`.
---
---The number stands for the projectile of `morphling_adaptive_strike_agi`, `particles/units/heroes/hero_morphling/morphling_adaptive_strike_agi_proj.vpcf`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[353502322412572794].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[353502322412572794].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param arg6 any Positional argument. The original name is unavailable or repeated.
---@return any
---@return any
function Rule_353502322412572794.custom_damage(_, attacker, target, ability, arg5, arg6) end

---Formula for projectile key 4812065056218056128.
---@class Rule_4812065056218056128: ProjectileDamageRule
local Rule_4812065056218056128 = {}

---Returns equal lower and upper damage bounds after applying the bound formula and target defenses.
---
---**In-game check:** answers, gave `198.566`, `198.566` for `alchemist_unstable_concoction_throw`.
---
---The number stands for the projectile of `alchemist_unstable_concoction_throw`, `particles/econ/items/alchemist/alchemist_smooth_criminal/alchemist_smooth_criminal_unstable_concoction_projectile.vpcf`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[4812065056218056128].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[4812065056218056128].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_4812065056218056128.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key 7155563501833808415.
---@class Rule_7155563501833808415: ProjectileDamageRule
local Rule_7155563501833808415 = {}

---Combines the magical component and a share of basic attack damage from attack_factor_tooltip.
---
---**In-game check:** answers, gave `0`, `0` for `sniper_assassinate`.
---
---The number stands for the projectile of `sniper_assassinate`, `particles/units/heroes/hero_sniper/sniper_assassinate.vpcf`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[7155563501833808415].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[7155563501833808415].custom_damage`.
---@param dp LIB_DAMAGE_PREDICTION
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param _ any Unused argument retained for positional compatibility.
---@param time number Time value used in the calculation.
---@return number
---@return number
function Rule_7155563501833808415.custom_damage(dp, attacker, target, ability, _, time) end

---Formula for projectile key 8286738553796497658.
---@class Rule_8286738553796497658: ProjectileDamageRule
local Rule_8286738553796497658 = {}

---Applies target mitigation to the supplied projectile formula, returning zero bounds for nonpositive
---damage.
---
---**In-game check:** differs: `320.77`, and the blast did 418. The blade makes its target take 30 percent more magic damage before the blast counts, and that is not in it.
---
---The number stands for the projectile of `item_ethereal_blade`, `particles/items_fx/ethereal_blade.vpcf`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[8286738553796497658].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[8286738553796497658].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return number
---@return number
function Rule_8286738553796497658.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -1971187689999900278.
---@class Rule_neg_1971187689999900278: ProjectileDamageRule
local Rule_neg_1971187689999900278 = {}

---Increases Paralyzing Cask magical damage for each recorded bounce.
---
---**In-game check:** right: `base_damage` of Paralyzing Cask, more after bounces, less what the target's magic resistance takes, by the values in the game (`71`, `71` for `witch_doctor_paralyzing_cask`).
---
---The number stands for the projectile of `witch_doctor_paralyzing_cask`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-1971187689999900278].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-1971187689999900278].custom_damage`.
---@param dp LIB_DAMAGE_PREDICTION
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param projectile any
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_1971187689999900278.custom_damage(dp, attacker, target, ability, projectile, time) end

---Formula for projectile key -2183691961099474929.
---@class Rule_neg_2183691961099474929: ProjectileDamageRule
local Rule_neg_2183691961099474929 = {}

---Resolves magical projectile damage using damage_max and time to impact.
---
---**In-game check:** agrees so far, not proven: it said `229.6`, `229.6` for `chaos_knight_chaos_bolt`, which fits the rule: `damage_max` of Chaos Bolt, less what the target's magic resistance takes.
---
---The number stands for the projectile of `chaos_knight_chaos_bolt`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-2183691961099474929].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-2183691961099474929].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_2183691961099474929.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -2841703993284225185.
---@class Rule_neg_2841703993284225185: ProjectileDamageRule
local Rule_neg_2841703993284225185 = {}

---Combines base damage and damage per soul, respecting stack_limit.
---
---**In-game check:** right with a limit: `soul_base_damage` + souls x `soul_charge_damage`, less what the target's magic resistance takes, by the values in the game (`256.025`, `256.025` for `visage_soul_assumption`); 4 of 5 hits in the game did the damage it said.
---
---The number stands for the projectile of `visage_soul_assumption`, `particles/units/heroes/hero_visage/visage_soul_assumption_bolt6.vpcf`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-2841703993284225185].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-2841703993284225185].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param arg6 any Positional argument. The original name is unavailable or repeated.
---@return number
---@return number
function Rule_neg_2841703993284225185.custom_damage(_, attacker, target, ability, arg5, arg6) end

---Formula for projectile key -3711020744312398251.
---@class Rule_neg_3711020744312398251: ProjectileDamageRule
local Rule_neg_3711020744312398251 = {}

---Applies target mitigation to the supplied projectile formula, returning zero bounds for nonpositive
---damage.
---
---**In-game check:** right with a limit: 1 of 2 hits in the game did the damage it said.
---
---The number stands for the projectile of `hoodwink_acorn_shot`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-3711020744312398251].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-3711020744312398251].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_3711020744312398251.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -389986858811396734.
---@class Rule_neg_389986858811396734: ProjectileDamageRule
local Rule_neg_389986858811396734 = {}

---Resolves the bound projectile formula and returns the mitigated result as both damage bounds.
---
---**In-game check:** right: `impact_damage` of the Blood Grenade, by the values in the game (`50`, `50` for `item_blood_grenade`).
---
---The number stands for the projectile of `item_blood_grenade`, `particles/items2_fx/blood_grenade_projectile.vpcf`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-389986858811396734].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-389986858811396734].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_389986858811396734.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -4362141407655630742.
---@class Rule_neg_4362141407655630742: ProjectileDamageRule
local Rule_neg_4362141407655630742 = {}

---Reads AbilityDamage and calculates magical damage against the target.
---
---**In-game check:** right: `AbilityDamage` of Storm Hammer, less what the target's magic resistance takes, by the values in the game (`186.2`, `186.2` for `sven_storm_bolt`).
---
---The number stands for the projectile of `sven_storm_bolt`, `particles/units/heroes/hero_sven/sven_spell_storm_bolt.vpcf`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-4362141407655630742].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-4362141407655630742].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param arg6 any Positional argument. The original name is unavailable or repeated.
---@return any
---@return any
function Rule_neg_4362141407655630742.custom_damage(_, attacker, target, ability, arg5, arg6) end

---Formula for projectile key -4698125738156223980.
---@class Rule_neg_4698125738156223980: ProjectileDamageRule
local Rule_neg_4698125738156223980 = {}

---Combines base physical damage and attack damage scaled by attack_factor_tooltip.
---
---**In-game check:** right: `base_damage` + attack x `attack_factor_tooltip` %, less what the target's armor takes, by the values in the game (`109.377`, `495.67`, `false` for `phantom_assassin_stifling_dagger`); all 3 hits in the game did the damage it said.
---
---The number stands for the projectile of `phantom_assassin_stifling_dagger`, `particles/econ/items/phantom_assassin/pa_ti8_immortal_head/pa_ti8_immortal_stifling_dagger.vpcf`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-4698125738156223980].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-4698125738156223980].custom_damage`.
---@param dp LIB_DAMAGE_PREDICTION
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param _ any Unused argument retained for positional compatibility.
---@param time number Time value used in the calculation.
---@return number
---@return number
function Rule_neg_4698125738156223980.custom_damage(dp, attacker, target, ability, _, time) end

---Formula for projectile key -5370560336444782884.
---@class Rule_neg_5370560336444782884: ProjectileDamageRule
local Rule_neg_5370560336444782884 = {}

---Combines spell damage and a share of the attack using attack_factor_tooltip.
---
---**In-game check:** answers, gave `0`, `0` for `sniper_assassinate`.
---
---The number stands for the projectile of `sniper_assassinate`, `particles/econ/items/sniper/sniper_charlie/sniper_assassinate_charlie.vpcf`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-5370560336444782884].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-5370560336444782884].custom_damage`.
---@param dp LIB_DAMAGE_PREDICTION
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param _ any Unused argument retained for positional compatibility.
---@param time number Time value used in the calculation.
---@return number
---@return number
function Rule_neg_5370560336444782884.custom_damage(dp, attacker, target, ability, _, time) end

---Formula for projectile key -7127313166521953921.
---@class Rule_neg_7127313166521953921: ProjectileDamageRule
local Rule_neg_7127313166521953921 = {}

---Computes magical bolt damage from bolt_damage and caster intellect.
---
---**In-game check:** right: `bolt_damage` + intellect x `int_multiplier`, less what the target's magic resistance takes, by the values in the game (`245.65`, `245.65` for `skywrath_mage_arcane_bolt`).
---
---The number stands for the projectile of `skywrath_mage_arcane_bolt`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-7127313166521953921].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-7127313166521953921].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param arg6 any Positional argument. The original name is unavailable or repeated.
---@return any
---@return any
function Rule_neg_7127313166521953921.custom_damage(_, attacker, target, ability, arg5, arg6) end

---Formula for projectile key -8450133479669364131.
---@class Rule_neg_8450133479669364131: ProjectileDamageRule
local Rule_neg_8450133479669364131 = {}

---Calculates magical damage using damage_max at the specified time to impact.
---
---**In-game check:** agrees so far, not proven: it said `229.6`, `229.6` for `chaos_knight_chaos_bolt`, which fits the rule: `damage_max` of Chaos Bolt, less what the target's magic resistance takes.
---
---The number stands for the projectile of `chaos_knight_chaos_bolt`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-8450133479669364131].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-8450133479669364131].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_8450133479669364131.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -8636603936973031040.
---@class Rule_neg_8636603936973031040: ProjectileDamageRule
local Rule_neg_8636603936973031040 = {}

---Returns equal lower and upper damage bounds after applying the bound formula and target defenses.
---
---**In-game check:** right: the one hit in the game did the damage it said.
---
---The number stands for the projectile of `enchantress_impetus`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-8636603936973031040].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-8636603936973031040].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_8636603936973031040.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -8920496237733462635.
---@class Rule_neg_8920496237733462635: ProjectileDamageRule
local Rule_neg_8920496237733462635 = {}

---Applies target mitigation to the supplied projectile formula, returning zero bounds for nonpositive
---damage.
---
---**In-game check:** right with a limit: `burn_damage` for half a second, less what the target's magic resistance takes (`14.547`). Three ticks did 15. The other 14 did 19, which is 30 percent more, and those came right after a Revenge Roar of Roshan.
---
---The number stands for the projectile of `ice_shaman_incendiary_bomb`. It read `target` from `arg5`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-8920496237733462635].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-8920496237733462635].custom_damage`.
---@param _ any Unused argument retained for positional compatibility.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@param time number Time value used in the calculation.
---@return number
---@return number
function Rule_neg_8920496237733462635.custom_damage(_, attacker, target, ability, arg5, time) end

---Formula for projectile key -9030758672415031029.
---@class Rule_neg_9030758672415031029: ProjectileDamageRule
local Rule_neg_9030758672415031029 = {}

---Adds Chain Frost bonus damage for every hop between targets.
---
---**In-game check:** right: `damage` of Chain Frost, more after jumps, less what the target's magic resistance takes, by the values in the game (`318.125`, `318.125` for `lich_chain_frost`).
---
---The number stands for the projectile of `lich_chain_frost`, `particles/econ/items/lich/lich_ti8_immortal_arms/lich_ti8_chain_frost.vpcf`.
---
---Example `LIB_DAMAGE_PREDICTION.target_proj_table[-9030758672415031029].custom_damage(dp, attacker, target, ability, projectile, time)`.
---Observed as `LIB_DAMAGE_PREDICTION.<metatable>.target_proj_table[-9030758672415031029].custom_damage`.
---@param dp LIB_DAMAGE_PREDICTION
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param ability userdata Ability handle.
---@param projectile any
---@param time number Time value used in the calculation.
---@return any
---@return any
function Rule_neg_9030758672415031029.custom_damage(dp, attacker, target, ability, projectile, time) end
