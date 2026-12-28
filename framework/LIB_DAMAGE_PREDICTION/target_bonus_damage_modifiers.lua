---@meta

---Damage prediction rules for target_bonus_damage_modifiers.
---@class LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers
LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers = {}

---Scales physical damage with Wild Axes stacks on the target.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: attack x `damage_amp` % for each stack.
---
---It read `is_team` and `terpila_modifier` from `args`, and read `modifier_beastmaster_axe_stack_counter` from `args.terpila_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_beastmaster_axe_stack_counter(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args table Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_beastmaster_axe_stack_counter(attacker, terpila, attacker_damage, args) end

---Estimates the physical bonus against a target affected by Incapacitating Bite.
---
---**In-game check:** right: `attack_damage`, less what the target's armor takes, by the values in the game (`6.138`).
---
---It read `is_team`, `terpila_is_tower`, `terpila_modifier` and `time_to_damage` from `args`.
---
---Example `LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_broodmother_incapacitating_bite_orb(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args table Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_broodmother_incapacitating_bite_orb(attacker, terpila, attacker_damage, args) end

---Includes bonus physical damage against a target affected by Tar Bomb.
---
---**In-game check:** answers, gave `0`, asked with `modifier_enchantress_rabblerouser_aura` in place of its own effect.
---
---It read `is_team`, `terpila_modifier` and `time_to_damage` from `args`, and read `modifier_clinkz_tar_bomb_slow` from `args.terpila_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_clinkz_tar_bomb_slow(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args table Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_clinkz_tar_bomb_slow(attacker, terpila, attacker_damage, args) end

---Chooses Ripper's Lash bonus according to whether the attacker is a hero or creep.
---
---**In-game check:** right: `bonus_damage_hero`, or `bonus_damage_creep`, less what the target's armor takes (`8.172`): exact with the resistance the game gave without Shadow Fiend's aura.
---
---It read `is_team`, `terpila_modifier`, `attacker_is_hero` and `time_to_damage` from `args`, and read `modifier_item_rippers_lash` from `args.terpila_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_item_rippers_lash(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args table Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_item_rippers_lash(attacker, terpila, attacker_damage, args) end

---Accounts for Shadow Demon Menace stacks on the target.
---
---**In-game check:** agrees so far, not proven: it said `9.8`, which fits the rule: attack x `stack` % for each stack, before resistances.
---
---It read `terpila_modifier` from `args`, and read `modifier_shadow_demon_menace_crushed` from `args.terpila_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_shadow_demon_menace_crushed(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args table Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_shadow_demon_menace_crushed(attacker, terpila, attacker_damage, args) end

---Applies Flesh Golem damage amplification on the target.
---
---**In-game check:** our calls raised an error: attempt to perform arithmetic on a nil value.
---
---It read `terpila_modifier` from `args`, and read `modifier_undying_flesh_golem_slow` from `args.terpila_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_undying_flesh_golem_slow(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args table Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_undying_flesh_golem_slow(attacker, terpila, attacker_damage, args) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers.modifier_lycan_pack_hunter_marked(...) end
