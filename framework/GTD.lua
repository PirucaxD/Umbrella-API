---@meta

---Estimates damage using damage type, target modifiers and effects over time.
---@class GTD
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

---Totals periodic damage within the time limit using per-second, per-tick, instance, or custom formulas.
---
---Example `GTD.compute_dot_total(caster_data, name, ent, ability, instant_damage, dot_cap)`.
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
---@param a any
---@param t any
---@param d any
---@param ttd any
---@return number
function GTD.get_bonus_damage(a, t, d, ttd) end

---Estimates final damage for one item or ability, including damage type, target state, and other effects.
---
---Example `GTD.get_true_damage(caster_data, ent, name, ability, list, abilities, is_overall, ks_work_style_is_combo, dot_mode_full)`.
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
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param list table
---@param abilities table
---@param include_phylactery boolean
---@param dot_mode_full any
---@return number
---@return table
function GTD.get_true_damage_from_list(caster_data, ent, list, abilities, include_phylactery, dot_mode_full) end

---Finds the longest applicable damage-over-time effect in the supplied list.
---
---Example `GTD.list_max_dot_duration(caster_data, list, dot_cap)`.
---@param caster_data __HeroData Cached data for the caster.
---@param list table
---@param dot_cap? any
---@return number
function GTD.list_max_dot_duration(caster_data, list, dot_cap) end

---Checks whether debuff immunity blocks pure damage from a spell that cannot pierce it.
---
---Example `GTD.nulled_by_immunity(ability, ent)`.
---@param ability userdata Ability handle.
---@param ent userdata Entity under consideration.
---@return boolean
function GTD.nulled_by_immunity(ability, ent) end

---Selects the physical, magical, or pure damage formula and applies target adjustments.
---
---Example `GTD.predict_damage(caster_data, ent, ability, damage, name, list, abilities, force_damage_type, is_overall, ks_work_style_is_combo)`.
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

---Reads a numeric AbilityValues field from KeyValues at the ability's current level.
---
---Example `GTD.resolve_kv_field(ability, name, key)`.
---@param ability userdata Ability handle.
---@param name string Lookup name.
---@param key any
---@return number
function GTD.resolve_kv_field(ability, name, key) end

---Estimates time to impact for a single cast, including turning and projectile travel.
---
---Example `GTD.single_cast_time(caster_data, name, ent, ability)`.
---@param caster_data __HeroData Cached data for the caster.
---@param name string Lookup name.
---@param ent userdata Entity under consideration.
---@param ability userdata Ability handle.
---@return number
function GTD.single_cast_time(caster_data, name, ent, ability) end

---Estimates the duration of a sequence from cast types and available items and abilities.
---
---Example `GTD.total_cast_time(caster_data, ent, list, stop_name, ks_work_style_is_combo)`.
---@param caster_data __HeroData Cached data for the caster.
---@param ent userdata Entity under consideration.
---@param list table
---@param stop_name string
---@param ks_work_style_is_combo any
---@return number
function GTD.total_cast_time(caster_data, ent, list, stop_name, ks_work_style_is_combo) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function GTD.can_reuse_prefix_damage(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function GTD.magic_damage_wasted(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function GTD.predict_attack_damage(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function GTD.prepare_plan(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function GTD.set_ignore_barriers(...) end

---It stood in `LIB_HEROES_DATA.helpers` before. We have not called it at its new place.
GTD.predict_magic_damage = LIB_HEROES_DATA.helpers.predict_magic_damage

---It stood in `LIB_HEROES_DATA.helpers` before. We have not called it at its new place.
GTD.predict_physic_damage = LIB_HEROES_DATA.helpers.predict_physic_damage

---It stood in `LIB_HEROES_DATA.helpers` before. We have not called it at its new place.
GTD.predict_pure_damage = LIB_HEROES_DATA.helpers.predict_pure_damage

---A table of functions seen in the game. Each one is kept under the internal name of a spell or an item. By our reading these are the ones whose damage has a rule of its own, so look twice at what `GTD.get_true_damage` says about them.
---@class GTD.custom_damage
---@field abaddon_death_coil fun(...: any): any
---@field abyssal_underlord_firestorm fun(...: any): any
---@field alchemist_unstable_concoction_throw fun(...: any): any
---@field ancient_apparition_chilling_touch fun(...: any): any
---@field ancient_apparition_ice_blast fun(...: any): any
---@field antimage_mana_void fun(...: any): any
---@field arc_warden_flux fun(...: any): any
---@field bloodseeker_rupture fun(...: any): any
---@field bounty_hunter_jinada fun(...: any): any
---@field bounty_hunter_shuriken_toss fun(...: any): any
---@field brewmaster_cinder_brew fun(...: any): any
---@field bristleback_bristleback fun(...: any): any
---@field bristleback_hairball fun(...: any): any
---@field bristleback_quill_spray fun(...: any): any
---@field centaur_double_edge fun(...: any): any
---@field dark_willow_shadow_realm fun(...: any): any
---@field dawnbreaker_fire_wreath fun(...: any): any
---@field dawnbreaker_solar_guardian fun(...: any): any
---@field dazzle_shadow_wave fun(...: any): any
---@field disruptor_electromagnetic_repulsion fun(...: any): any
---@field doom_bringer_infernal_blade fun(...: any): any
---@field dragon_knight_breathe_fire fun(...: any): any
---@field earth_spirit_rolling_boulder fun(...: any): any
---@field earthshaker_echo_slam fun(...: any): any
---@field earthshaker_enchant_totem fun(...: any): any
---@field earthshaker_fissure fun(...: any): any
---@field elder_titan_earth_splitter fun(...: any): any
---@field elder_titan_echo_stomp fun(...: any): any
---@field ember_spirit_activate_fire_remnant fun(...: any): any
---@field ember_spirit_sleight_of_fist fun(...: any): any
---@field enchantress_impetus fun(...: any): any
---@field enigma_midnight_pulse fun(...: any): any
---@field gyrocopter_call_down fun(...: any): any
---@field gyrocopter_homing_missile fun(...: any): any
---@field hoodwink_acorn_shot fun(...: any): any
---@field hoodwink_sharpshooter fun(...: any): any
---@field hoodwink_sharpshooter_release fun(...: any): any
---@field huskar_life_break fun(...: any): any
---@field invoker_cataclysm fun(...: any): any
---@field invoker_chaos_meteor fun(...: any): any
---@field invoker_cold_snap fun(...: any): any
---@field invoker_deafening_blast fun(...: any): any
---@field invoker_emp fun(...: any): any
---@field invoker_ice_wall fun(...: any): any
---@field invoker_sun_strike fun(...: any): any
---@field invoker_tornado fun(...: any): any
---@field item_blood_grenade fun(...: any): any
---@field item_bloodslinger fun(...: any): any
---@field item_bloodthorn fun(...: any): any
---@field item_ethereal_blade fun(...: any): any
---@field item_fallen_sky fun(...: any): any
---@field item_meteor_hammer fun(...: any): any
---@field item_orchid fun(...: any): any
---@field item_overwhelming_blink fun(...: any): any
---@field item_spirit_vessel fun(...: any): any
---@field item_starforge fun(...: any): any
---@field jakiro_ice_path_detonate fun(...: any): any
---@field juggernaut_omni_slash fun(...: any): any
---@field kez_echo_slash fun(...: any): any
---@field kez_kazurai_katana fun(...: any): any
---@field kez_raptor_dance fun(...: any): any
---@field kez_talon_toss fun(...: any): any
---@field kunkka_tidebringer fun(...: any): any
---@field legion_commander_duel fun(...: any): any
---@field legion_commander_overwhelming_odds fun(...: any): any
---@field lich_frost_nova fun(...: any): any
---@field lina_dragon_slave fun(...: any): any
---@field lina_laguna_blade fun(...: any): any
---@field lion_finger_of_death fun(...: any): any
---@field lion_mana_drain fun(...: any): any
---@field luna_eclipse fun(...: any): any
---@field luna_lunar_orbit fun(...: any): any
---@field magnataur_shockwave fun(...: any): any
---@field mars_gods_rebuke fun(...: any): any
---@field meepo_poof fun(...: any): any
---@field mirana_arrow fun(...: any): any
---@field mirana_starfall fun(...: any): any
---@field monkey_king_boundless_strike fun(...: any): any
---@field monkey_king_primal_spring_early fun(...: any): any
---@field morphling_adaptive_strike_agi fun(...: any): any
---@field morphling_waveform fun(...: any): any
---@field muerta_spectral_slug fun(...: any): any
---@field necrolyte_death_seeker fun(...: any): any
---@field necrolyte_reapers_scythe fun(...: any): any
---@field nevermore_requiem fun(...: any): any
---@field nevermore_shadowraze1 fun(...: any): any
---@field nevermore_shadowraze2 fun(...: any): any
---@field nevermore_shadowraze3 fun(...: any): any
---@field nyx_assassin_jolt fun(...: any): any
---@field nyx_assassin_vendetta fun(...: any): any
---@field obsidian_destroyer_arcane_orb fun(...: any): any
---@field obsidian_destroyer_sanity_eclipse fun(...: any): any
---@field ogre_bruiser_ogre_smash fun(...: any): any
---@field ogre_magi_unrefined_fireblast fun(...: any): any
---@field omniknight_hammer_of_purity fun(...: any): any
---@field oracle_purifying_flames fun(...: any): any
---@field pangolier_gyroshell fun(...: any): any
---@field pangolier_swashbuckle fun(...: any): any
---@field phantom_assassin_fan_of_knives fun(...: any): any
---@field phantom_assassin_stifling_dagger fun(...: any): any
---@field phoenix_sun_ray fun(...: any): any
---@field primal_beast_pulverize fun(...: any): any
---@field primal_beast_rock_throw fun(...: any): any
---@field primal_beast_trample fun(...: any): any
---@field primal_beast_uproar fun(...: any): any
---@field puck_dream_coil fun(...: any): any
---@field puck_phase_shift fun(...: any): any
---@field pudge_dismember fun(...: any): any
---@field pudge_meat_hook fun(...: any): any
---@field rattletrap_power_cogs fun(...: any): any
---@field razor_plasma_field fun(...: any): any
---@field riki_blink_strike fun(...: any): any
---@field sandking_burrowstrike fun(...: any): any
---@field shadow_demon_shadow_poison_release fun(...: any): any
---@field shadow_shaman_mass_serpent_ward fun(...: any): any
---@field shadow_shaman_urnaconda fun(...: any): any
---@field shredder_chakram fun(...: any): any
---@field shredder_whirling_death fun(...: any): any
---@field silencer_glaives_of_wisdom fun(...: any): any
---@field skywrath_mage_arcane_bolt fun(...: any): any
---@field skywrath_mage_concussive_shot fun(...: any): any
---@field slardar_slithereen_crush fun(...: any): any
---@field snapfire_lil_shredder fun(...: any): any
---@field snapfire_scatterblast fun(...: any): any
---@field sniper_assassinate fun(...: any): any
---@field spectre_haunt fun(...: any): any
---@field spectre_shadow_step fun(...: any): any
---@field spirit_breaker_charge_of_darkness fun(...: any): any
---@field spirit_breaker_nether_strike fun(...: any): any
---@field storm_spirit_ball_lightning fun(...: any): any
---@field sven_storm_bolt fun(...: any): any
---@field techies_land_mines fun(...: any): any
---@field techies_suicide fun(...: any): any
---@field templar_assassin_meld fun(...: any): any
---@field terrorblade_sunder fun(...: any): any
---@field tidehunter_anchor_smash fun(...: any): any
---@field tinker_laser fun(...: any): any
---@field tiny_toss fun(...: any): any
---@field tiny_toss_tree fun(...: any): any
---@field treant_leech_seed fun(...: any): any
---@field tusk_walrus_punch fun(...: any): any
---@field undying_bite fun(...: any): any
---@field undying_decay fun(...: any): any
---@field undying_soul_rip fun(...: any): any
---@field visage_soul_assumption fun(...: any): any
---@field void_spirit_astral_step fun(...: any): any
---@field weaver_geminate_attack fun(...: any): any
---@field windrunner_powershot fun(...: any): any
---@field winter_wyvern_arctic_burn fun(...: any): any
---@field witch_doctor_death_ward fun(...: any): any
---@field witch_doctor_voodoo_switcheroo fun(...: any): any
---@field zuus_arc_lightning fun(...: any): any
---@field zuus_cloud fun(...: any): any
---@field zuus_heavenly_jump fun(...: any): any
---@field zuus_lightning_bolt fun(...: any): any
---@field zuus_thundergods_wrath fun(...: any): any
GTD.custom_damage = {}
