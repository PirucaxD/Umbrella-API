---@meta

---Damage prediction rules for bonus_damage_modifiers.
---@class LIB_DAMAGE_PREDICTION.bonus_damage_modifiers
LIB_DAMAGE_PREDICTION.bonus_damage_modifiers = {}

---Applies Atrophy Aura's attack reduction according to target type.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_abyssal_underlord_atrophy_aura_effect(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_abyssal_underlord_atrophy_aura_effect(attacker, terpila, attacker_damage, args) end

---Estimates Mana Break damage from mana, burn percentage and illusion modifiers.
---
---**In-game check:** right: (`mana_per_hit` + `mana_per_hit_pct` % of the most mana), as a whole number, x `percent_damage_per_burn` %, less what the target's armor takes, by the values in the game (`50.193`).
---
---It read `is_team`, `terpila_is_tower`, `passive_disable`, `attack_modifier`, `attacker_is_illusion` and `time_to_damage` from `args`, and read `modifier_antimage_mana_break` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_antimage_mana_break(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_antimage_mana_break(attacker, terpila, attacker_damage, args) end

---Accounts for Sticky Napalm stacks and reduced creep damage.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `damage` x stacks, `creep_damage_pct` % of it on a creep.
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion` and `terpila_modifier` from `args`, and read `modifier_batrider_sticky_napalm` from `args.terpila_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_batrider_sticky_napalm_application(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_batrider_sticky_napalm_application(attacker, terpila, attacker_damage, args) end

---Resolves Jinada bonus from readiness and saved swing state.
---
---**In-game check:** right: `bonus_damage`, less what the target's armor takes, by the values in the game (`65.573`).
---
---It read `is_team`, `attacker_is_illusion`, `passive_disable`, `attack_modifier`, `policy`, `skip_cd_proc` and `time_to_damage` from `args`, and read `modifier_bounty_hunter_jinada` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_bounty_hunter_jinada(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_bounty_hunter_jinada(attacker, terpila, attacker_damage, args) end

---Adds Chilling Touch magical damage under the selected policy and autocast state.
---
---**In-game check:** right: `damage`, less what the target's magic resistance takes, by the values in the game (`115.83` for `ancient_apparition_chilling_touch`).
---
---It read `policy`, `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier`, `ignore_autocast` and `time_to_damage` from `args`, and read `modifier_chilling_touch` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_chilling_touch(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_chilling_touch(attacker, terpila, attacker_damage, args) end

---Applies Searing Arrows physical bonus for the current projectile phase.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `damage_bonus`.
---
---It read `policy`, `is_team`, `terpila_is_tower` and `ignore_autocast` from `args`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_clinkz_searing_arrows(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_clinkz_searing_arrows(attacker, terpila, attacker_damage, args) end

---Estimates Shadow Realm charge at attack time and caps the bonus.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: up to `damage`, with the time in the Realm.
---
---It read `terpila_is_tower`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_dark_willow_shadow_realm_buff` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dark_willow_shadow_realm_buff(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dark_willow_shadow_realm_buff(attacker, terpila, attacker_damage, args) end

---Calculates the charged Luminosity strike's physical bonus.
---
---**In-game check:** right: attack x `bonus_damage` %, or what is over 100 of it, before resistances, by the values in the game (`100`).
---
---It read `is_team`, `terpila_is_tower` and `attack_modifier` from `args`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dawnbreaker_luminosity_attack_buff(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dawnbreaker_luminosity_attack_buff(attacker, terpila, attacker_damage, args) end

---Estimates Wyrm's Wrath magical damage while checking for disabled passives.
---
---**In-game check:** right: `magic_damage`, less what the target's magic resistance takes, by the values in the game (`30`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_dragon_knight_wyrms_wrath` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dragon_knight_wyrms_wrath(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dragon_knight_wyrms_wrath(attacker, terpila, attacker_damage, args) end

---Applies Breathe Fire attack reduction where eligible.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dragonknight_breathefire_reduction(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_dragonknight_breathefire_reduction(attacker, terpila, attacker_damage, args) end

---Adds Frost Arrows damage based on shot mode and autocast.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `damage`.
---
---It read `policy`, `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier` and `ignore_autocast` from `args`, and read `modifier_drow_ranger_frost_arrows` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_drow_ranger_frost_arrows(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_drow_ranger_frost_arrows(attacker, terpila, attacker_damage, args) end

---Calculates Impetus damage using travel distance, distance cap and swing state.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: distance (at most `distance_cap`) x `distance_damage_pct` %.
---
---It read `policy`, `terpila_is_tower`, `is_team`, `attacker_is_illusion`, `attack_modifier` and `ignore_autocast` from `args`, and read `modifier_enchantress_impetus` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_enchantress_impetus(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_enchantress_impetus(attacker, terpila, attacker_damage, args) end

---Checks Riki's position against the victim's facing for Backstab.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: agility x `damage_multiplier`.
---
---It read `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier`, `is_team` and `time_to_damage` from `args`, and read `modifier_innate_riki_backstab` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_innate_riki_backstab(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_innate_riki_backstab(attacker, terpila, attacker_damage, args) end

---Estimates Diffusal Blade mana burn with separate melee and ranged illusion values.
---
---**In-game check:** right: `feedback_mana_burn` x `damage_per_burn`, less what the target's armor takes, by the values in the game (`32.258`).
---
---It read `is_team`, `terpila_is_tower`, `attack_modifier`, `attacker_is_illusion` and `time_to_damage` from `args`, and read `modifier_item_diffusal_blade` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_diffusal_blade(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_diffusal_blade(attacker, terpila, attacker_damage, args) end

---Converts Disperser mana burn to damage using the attacker type and burn multiplier.
---
---**In-game check:** right: `feedback_mana_burn` x `damage_per_burn`, less what the target's armor takes, by the values in the game (`32.258`).
---
---It read `is_team`, `terpila_is_tower`, `attack_modifier`, `attacker_is_illusion` and `time_to_damage` from `args`, and read `modifier_item_disperser` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_disperser(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_disperser(attacker, terpila, attacker_damage, args) end

---Adds Audacious magical damage with illusion and building checks.
---
---**In-game check:** right: `magic_damage`, by the values in the game (`80`).
---
---It read `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_item_enhancement_audacious` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_enhancement_audacious(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_enhancement_audacious(attacker, terpila, attacker_damage, args) end

---Applies Giant Maul's critical strike multiplier.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_giant_maul(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_giant_maul(attacker, terpila, attacker_damage, args) end

---Estimates bonus magical damage from Gunpowder Gauntlets.
---
---**In-game check:** right: `bonus_damage`, by the values in the game (`40`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `phase`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_item_gunpowder_gauntlets` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_gunpowder_gauntlets(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_gunpowder_gauntlets(attacker, terpila, attacker_damage, args) end

---Applies Shadow Blade's physical bonus for attacking from invisibility.
---
---**In-game check:** right: `windwalk_bonus_damage`, less what the target's armor takes, by the values in the game (`141.129` for `item_invis_sword`).
---
---It read `terpila_is_tower`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_item_invisibility_edge_windwalk` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_invisibility_edge_windwalk(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_invisibility_edge_windwalk(attacker, terpila, attacker_damage, args) end

---Scales Misericorde physical damage with missing health.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `missing_hp` % of the health the target lost.
---
---It read `attacker_is_illusion`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_item_misericorde` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_misericorde(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_misericorde(attacker, terpila, attacker_damage, args) end

---Selects Quelling Blade's melee or ranged damage bonus.
---
---**In-game check:** right: `damage_bonus`, or `damage_bonus_ranged`, less what the target's armor takes, by the values in the game (`3.226`).
---
---It read `is_team`, `terpila_is_tower`, `terpila_is_hero`, `attacker_is_illusion`, `attack_modifier`, `is_ranged` and `time_to_damage` from `args`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_quelling_blade(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_quelling_blade(attacker, terpila, attacker_damage, args) end

---Applies Silver Edge's physical bonus for attacking from invisibility.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `windwalk_bonus_damage`.
---
---It read `terpila_is_tower`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_item_silver_edge_windwalk` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_silver_edge_windwalk(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return any
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_silver_edge_windwalk(attacker, terpila, attacker_damage, args) end

---Computes Vladmir's Offering aura contribution from damage_aura.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_vladmir_aura(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return any
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_vladmir_aura(attacker, terpila, attacker_damage, args) end

---Checks whether Tidebringer's bonus is already included in the attack.
---
---**In-game check:** right: `damage_bonus`, less what the target's armor takes, by the values in the game (`78.431`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier`, `ignore_autocast`, `skip_cd_proc` and `time_to_damage` from `args`, and read `modifier_kunkka_tidebringer` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_kunkka_tidebringer(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_kunkka_tidebringer(attacker, terpila, attacker_damage, args) end

---Computes Feast physical damage from target health.
---
---**In-game check:** right: `hp_damage_percent` % of the target's health, less what the target's armor takes, by the values in the game (`27.933`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_life_stealer_feast` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_life_stealer_feast(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_life_stealer_feast(attacker, terpila, attacker_damage, args) end

---Adjusts Apex Predator physical damage for neutral team membership.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_lycan_apex_predator(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_lycan_apex_predator(attacker, terpila, attacker_damage, args) end

---Reduces attack damage if Howl remains active at impact.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_lycan_howl(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_lycan_howl(attacker, terpila, attacker_damage, args) end

---Reads Mystic Snake's physical bonus from m_nProcDamage.
---
---**In-game check:** our calls raised an error: attempt to compare nil with number.
---
---It read `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_medusa_mystic_snake_buff` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_medusa_mystic_snake_buff(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return any
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_medusa_mystic_snake_buff(attacker, terpila, attacker_damage, args) end

---Computes pure Ransack damage from the health steal value.
---
---**In-game check:** right: `health_steal_heroes`, by the values in the game (`16`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_meepo_ransack` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_meepo_ransack(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_meepo_ransack(attacker, terpila, attacker_damage, args) end

---Calculates bonus magical damage from Celestial Quiver.
---
---**In-game check:** right: `bonus_damage`, or that % of the attack, less what the target's magic resistance takes, by the values in the game (`55.278`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_mirana_celestial_quiver` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_mirana_celestial_quiver(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_mirana_celestial_quiver(attacker, terpila, attacker_damage, args) end

---Estimates the active Jingu Mastery physical attack bonus.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `bonus_damage`.
---
---It read `attack_modifier` and `time_to_damage` from `args`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_monkey_king_quadruple_tap_bonuses(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_monkey_king_quadruple_tap_bonuses(attacker, terpila, attacker_damage, args) end

---Accounts for Arcane Orb's mana percentage and projectile phase.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: mana x `mana_pool_damage_pct` %.
---
---It read `policy`, `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier` and `ignore_autocast` from `args`, and read `modifier_obsidian_destroyer_arcane_orb` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_obsidian_destroyer_arcane_orb(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_obsidian_destroyer_arcane_orb(attacker, terpila, attacker_damage, args) end

---Checks Hammer of Purity charge from the attack snapshot and autocast mode.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `base_damage` + attack x `bonus_damage` %.
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier`, `attack_snapshot` and `ignore_autocast` from `args`, and read `modifier_omniknight_hammer_of_purity` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_omniknight_hammer_of_purity(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_omniknight_hammer_of_purity(attacker, terpila, attacker_damage, args) end

---Applies Mark of Death's critical bonus while active.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: attack x (`crit_bonus` - 100) %.
---
---It read `is_team`, `terpila_is_tower`, `phase`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_phantom_assassin_mark_of_death` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_phantom_assassin_mark_of_death(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_phantom_assassin_mark_of_death(attacker, terpila, attacker_damage, args) end

---Estimates Puck's magical Shard attack bonus.
---
---**In-game check:** answers, gave `14.2` for `puck_illusory_orb`.
---
---It read `attack_modifier` and `time_to_damage` from `args`, and read `modifier_puck_shard_attack_bonus` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_puck_shard_attack_bonus(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_puck_shard_attack_bonus(attacker, terpila, attacker_damage, args) end

---Converts Clockwerk's armor to attack damage through damage_per_armor.
---
---**In-game check:** right: armor x `damage_per_armor`, before resistances, by the values in the game (`1.768`).
---
---It read `attacker_is_illusion`, `passive_disable` and `attack_modifier` from `args`, and read `modifier_rattletrap_armor_power` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_rattletrap_armor_power(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_rattletrap_armor_power(attacker, terpila, attacker_damage, args) end

---Applies Roshan Bash's physical bonus according to cooldown handling.
---
---**In-game check:** right: `bonus_damage`, less what the target's armor takes, by the values in the game (`27.579`).
---
---It read `is_team`, `skip_cd_proc`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_roshan_bash` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_roshan_bash(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_roshan_bash(attacker, terpila, attacker_damage, args) end

---Reduces attacker damage if Fade Bolt remains active at impact.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_rubick_fade_bolt_debuff(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_rubick_fade_bolt_debuff(attacker, terpila, attacker_damage, args) end

---Accounts for Glaives of Wisdom's intellect scaling and projectile phase.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: intellect x `intellect_damage_pct` %.
---
---It read `policy`, `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier` and `ignore_autocast` from `args`, and read `modifier_silencer_glaives_of_wisdom` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_silencer_glaives_of_wisdom(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_silencer_glaives_of_wisdom(attacker, terpila, attacker_damage, args) end

---Applies Mortal Strike's multiplier when the critical strike is available.
---
---**In-game check:** right: attack x (`crit_mult` - 100) %, before resistances, by the values in the game (`180`).
---
---It read `is_team`, `terpila_is_tower`, `passive_disable`, `attack_modifier` and `skip_cd_proc` from `args`, and read `modifier_skeleton_king_mortal_strike` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_skeleton_king_mortal_strike(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_skeleton_king_mortal_strike(attacker, terpila, attacker_damage, args) end

---Calculates the physical bonus of a prepared Bash of the Deep.
---
---**In-game check:** right: `bonus_damage`, less what the target's armor takes, by the values in the game (`107.527`).
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable` and `attack_modifier` from `args`, and read `modifier_slardar_bash_active` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_slardar_bash_active(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_slardar_bash_active(attacker, terpila, attacker_damage, args) end

---Resolves Boomstick damage from target distance and Lil' Shredder state.
---
---**In-game check:** agrees so far, not proven: it said `35`, which fits the rule: up to `damage_amp_max` % of the attack, with the distance, before resistances.
---
---It read `is_team`, `passive_disable` and `attack_modifier` from `args`, and read `modifier_snapfire_lil_shredder_attack` and `modifier_snapfire_boomstick` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_snapfire_boomstick(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_snapfire_boomstick(attacker, terpila, attacker_damage, args) end

---Compares Lil' Shredder shot damage to Snapfire's regular attack.
---
---**In-game check:** answers, gave `-48.472`.
---
---It read `is_team`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_snapfire_lil_shredder_attack` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_snapfire_lil_shredder_attack(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_snapfire_lil_shredder_attack(attacker, terpila, attacker_damage, args) end

---Checks Keen Scope's distance threshold for a physical damage bonus.
---
---**In-game check:** agrees so far, not proven: it said `4.65`, which fits the rule: `bonus_damage_for_range` for each `bonus_damage_distance`, before resistances.
---
---It read `is_team`, `terpila_is_tower`, `passive_disable` and `attack_modifier` from `args`, and read `modifier_sniper_keen_scope` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_sniper_keen_scope(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_sniper_keen_scope(attacker, terpila, attacker_damage, args) end

---Includes Headshot physical damage during Take Aim.
---
---**In-game check:** answers, gave `0`, asked with `modifier_sniper_keen_scope` in place of its own effect.
---
---It read `attack_modifier`, `is_team` and `terpila_is_tower` from `args`, and read `modifier_sniper_headshot` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_sniper_take_aim_bonus(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return any
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_sniper_take_aim_bonus(attacker, terpila, attacker_damage, args) end

---Adjusts talent mana burn for melee and ranged illusions.
---
---**In-game check:** our calls raised an error: attempt to compare number with nil.
---
---It read `terpila_is_tower`, `is_team`, `attack_modifier` and `attacker_is_illusion` from `args`, and read `modifier_special_bonus_mana_break` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_special_bonus_mana_break(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return any
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_special_bonus_mana_break(attacker, terpila, attacker_damage, args) end

---Checks nearby allies before adding Desolate pure damage.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `bonus_damage`.
---
---It read `terpila_is_tower`, `passive_disable` and `attack_modifier` from `args`, and read `modifier_spectre_desolate` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_spectre_desolate(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_spectre_desolate(attacker, terpila, attacker_damage, args) end

---Includes Overload damage added by Electric Rave.
---
---**In-game check:** right: `overload_damage`, less what the target's magic resistance takes, by the values in the game (`65.813` for `storm_spirit_electric_vortex`).
---
---It read `is_team`, `terpila_is_tower`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_storm_spirit_overload_passive` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_storm_spirit_electric_rave(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_storm_spirit_electric_rave(attacker, terpila, attacker_damage, args) end

---Calculates magical damage from a stored Overload charge.
---
---**In-game check:** right: `overload_damage`, less what the target's magic resistance takes, by the values in the game (`65.813`).
---
---It read `is_team`, `terpila_is_tower`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_storm_spirit_overload` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_storm_spirit_overload(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_storm_spirit_overload(attacker, terpila, attacker_damage, args) end

---Includes Meld's physical bonus and target armor adjustment.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `bonus_damage`, more with the armor it takes off.
---
---It read `terpila_is_tower`, `attacker_is_illusion`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_templar_assassin_meld` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_templar_assassin_meld(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_templar_assassin_meld(attacker, terpila, attacker_damage, args) end

---Applies physical damage from an active Refraction bonus.
---
---**In-game check:** right: `damage_bonus` of Refraction, less what the target's armor takes.
---
---It read `is_team`, `attacker_is_illusion`, `attack_modifier` and `time_to_damage` from `args`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_templar_assassin_refraction_damage(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_templar_assassin_refraction_damage(attacker, terpila, attacker_damage, args) end

---Estimates passive Leech Seed magical damage with autocast checks.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: `leech_damage`.
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier` and `ignore_autocast` from `args`, and read `modifier_treant_leech_seed_passive` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_treant_leech_seed_passive(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_treant_leech_seed_passive(attacker, terpila, attacker_damage, args) end

---Checks attack and animation state before applying the Walrus Punch multiplier.
---
---**In-game check:** agrees so far, not proven: it said `0`, and that can be so here. The rule is: attack x (`crit_multiplier` - 100) %, with `bonus_damage`.
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `attack_modifier` and `ignore_autocast` from `args`, and read `modifier_tusk_walrus_punch` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_tusk_walrus_punch(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_tusk_walrus_punch(attacker, terpila, attacker_damage, args) end

---Computes Fury Swipes damage from target stacks at impact.
---
---**In-game check:** agrees so far, not proven: it said `19.857`, which fits the rule: `damage_per_stack` x stacks, less what the target's armor takes.
---
---It read `is_team`, `terpila_is_tower`, `attacker_is_illusion`, `passive_disable`, `terpila_modifier`, `time_to_damage` and `attack_modifier` from `args`, and read `modifier_ursa_fury_swipes` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_ursa_fury_swipes(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_ursa_fury_swipes(attacker, terpila, attacker_damage, args) end

---Scales Lightning Hands magical damage from Arc Lightning.
---
---**In-game check:** right: `arc_damage` x `arc_lightning_damage_pct` %, less what the target's magic resistance takes, by the values in the game (`52.369`).
---
---It read `is_team`, `terpila_is_tower`, `passive_disable`, `attack_modifier` and `time_to_damage` from `args`, and read `modifier_zuus_lightning_hands` from `args.attack_modifier`.
---
---Example `LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_zuus_lightning_hands(attacker, terpila, attacker_damage, args)`.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param args AttackContext Arguments supplied by the caller.
---@return number
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_zuus_lightning_hands(attacker, terpila, attacker_damage, args) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.bonus_damage_modifiers.modifier_item_imp_claw(...) end
