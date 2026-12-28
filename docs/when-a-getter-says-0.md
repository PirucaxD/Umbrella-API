# When a getter says 0

`XHelpers.XAbility:GetRadius(ability)` and its relatives know the usual names for a radius, a width, a speed or a stun time. When a spell keeps the
value under another name they say 0. [Game data by name](game-data.md) has the way around it, and this page has the spells.

These 399 spells and items have a value with such a name all the same. Read it yourself with the key: `Ability.GetLevelSpecialValueFor(ability, key)`. The name is all we went by, so a few are no miss: `leap_speed` is the speed of a hero in the air, not of a projectile.

| Spell or item | The key it has, and the getters that said 0 |
| --- | --- |
| `abaddon_aphotic_shield` | `radius`: `GetAOERadius` |
| `abaddon_death_coil` | `effect_radius`: `GetRadius` |
| `ancient_apparition_cold_feet` | `stun_duration`: `GetStunDuration` |
| `ancient_apparition_ice_blast` | `cold_feet_stun_duration_pct`: `GetStunDuration`; `path_radius`: `GetRadius` |
| `ancient_apparition_ice_vortex` | `drag_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `antimage_mana_void` | `mana_void_aoe_radius`: `GetRadius` |
| `arc_warden_flux` | `search_radius`: `GetAOERadius`, `GetRadius` |
| `arc_warden_magnetic_field` | `rune_pull_max_speed_as_multiplier_of_pull_strength`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `arc_warden_spark_wraith` | `base_activation_delay`: `GetImpactDelay`; `ministun_duration`: `GetStunDuration` |
| `axe_berserkers_call` | `radius`: `GetAOERadius` |
| `axe_counter_helix` | `radius`: `GetAOERadius` |
| `axe_culling_blade` | `charge_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `speed_aoe`: `GetAOERadius`, `GetRadius` |
| `axe_one_man_army` | `radius`: `GetAOERadius` |
| `batrider_firefly` | `radius`: `GetAOERadius` |
| `batrider_flamebreak` | `collision_radius`: `GetRadius`; `stun_duration`: `GetStunDuration` |
| `batrider_flaming_lasso` | `grab_radius_scepter`: `GetAOERadius`, `GetRadius` |
| `beastmaster_inner_beast` | `radius`: `GetAOERadius` |
| `beastmaster_primal_roar` | `damage_radius`: `GetAOERadius`, `GetRadius` |
| `beastmaster_summon_raptor` | `attack_radius`: `GetAOERadius`, `GetRadius`; `dive_root_duration`: `GetRootDuration` |
| `beastmaster_wild_axes` | `radius`: `GetAOERadius` |
| `bex_cosmic_horrors` | `horror_search_radius`: `GetAOERadius`, `GetRadius`; `horror_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `min_range`: `GetMinCastRange`; `root_duration`: `GetRootDuration` |
| `bex_eldritch_grasp` | `latch_first_tick_delay`: `GetImpactDelay`; `pull_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `bex_engorge` | `radius`: `GetAOERadius` |
| `bex_howling_mass` | `damage_radius`: `GetAOERadius`, `GetRadius`; `tentacle_pull_delay`: `GetImpactDelay` |
| `bex_madness` | `madness_recovery_delay`: `GetImpactDelay` |
| `bex_shriek` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `projectile_width_end`: `GetEndWidth`, `GetStartWidth`; `radial_blast_radius`: `GetAOERadius`, `GetRadius` |
| `bex_tendril` | `spawn_projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `bloodseeker_sanguivore` | `half_bonus_aoe`: `GetAOERadius`, `GetRadius` |
| `bounty_hunter_shuriken_toss` | `bounce_aoe`: `GetAOERadius`, `GetRadius` |
| `bounty_hunter_track` | `bonus_gold_radius`: `GetAOERadius`, `GetRadius` |
| `bristleback_bristleback` | `activation_delay`: `GetImpactDelay` |
| `bristleback_quill_spray` | `radius`: `GetAOERadius` |
| `centaur_hoof_stomp` | `radius`: `GetAOERadius` |
| `centaur_horsepower` | `current_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `centaur_return` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `centaur_stampede` | `radius`: `GetAOERadius` |
| `chaos_knight_armageddon` | `charge_accel_time`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `charge_speed_multiplier`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `formation_width`: `GetEndWidth`, `GetStartWidth`; `hit_radius`: `GetAOERadius`, `GetRadius` |
| `chaos_knight_phantasm` | `vision_radius`: `GetAOERadius`, `GetRadius` |
| `clinkz_strafe` | `strafe_skeleton_radius`: `GetAOERadius`, `GetRadius` |
| `crystal_maiden_brilliance_aura` | `proximity_bonus_radius`: `GetAOERadius`, `GetRadius` |
| `crystal_maiden_crystal_clone` | `anim_delay`: `GetImpactDelay`; `frostbite_radius`: `GetAOERadius`, `GetRadius` |
| `crystal_maiden_freezing_field` | `explosion_radius`: `GetAOERadius`; `frostbite_delay`: `GetImpactDelay` |
| `dark_willow_bedlam` | `attack_radius`: `GetAOERadius`, `GetRadius`; `travel_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `dark_willow_bramble_maze` | `initial_creation_delay`: `GetImpactDelay` |
| `dark_willow_cursed_crown` | `shard_spawn_radius`: `GetAOERadius`, `GetRadius`; `stun_radius`: `GetAOERadius`, `GetRadius` |
| `dark_willow_terrorize` | `destination_radius`: `GetRadius` |
| `dawnbreaker_celestial_hammer` | `flare_radius`: `GetAOERadius`, `GetRadius` |
| `dawnbreaker_fire_wreath` | `self_stun_duration`: `GetStunDuration`; `smash_radius`: `GetAOERadius`, `GetRadius` |
| `dawnbreaker_luminosity` | `heal_radius`: `GetAOERadius`, `GetRadius` |
| `dawnbreaker_solar_guardian` | `land_stun_duration`: `GetStunDuration` |
| `dazzle_nothl_projection` | `initial_travel_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `poison_touch_hex`: `GetHexDuration` |
| `dazzle_poison_touch` | `end_radius`: `GetAOERadius`, `GetRadius` |
| `dazzle_shadow_wave` | `bounce_radius`: `GetAOERadius`, `GetRadius` |
| `death_prophet_carrion_swarm` | `end_radius`: `GetAOERadius`, `GetRadius` |
| `death_prophet_exorcism` | `radius`: `GetAOERadius`; `spirit_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `death_prophet_witchcraft` | `radius`: `GetAOERadius`; `spirit_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `disruptor_electromagnetic_repulsion` | `effect_radius`: `GetAOERadius`, `GetRadius` |
| `disruptor_thunder_strike` | `radius`: `GetAOERadius`; `shard_ground_delay`: `GetImpactDelay` |
| `dragon_knight_breathe_fire` | `end_radius`: `GetAOERadius`, `GetRadius` |
| `dragon_knight_dragon_tail` | `aoe`: `GetAOERadius`, `GetRadius`; `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `dragon_knight_elder_dragon_form` | `ranged_splash_radius`: `GetAOERadius`, `GetRadius` |
| `dragon_knight_wyrms_wrath` | `bonus_aoe`: `GetAOERadius`, `GetRadius` |
| `drow_ranger_trueshot` | `radius`: `GetAOERadius` |
| `earth_spirit_boulder_smash` | `radius`: `GetAOERadius` |
| `earth_spirit_geomagnetic_grip` | `radius`: `GetAOERadius` |
| `earth_spirit_magnetize` | `cast_radius`: `GetAOERadius`; `rock_explosion_delay`: `GetImpactDelay`; `silence_duration`: `GetSilenceDuration` |
| `earth_spirit_rolling_boulder` | `radius`: `GetAOERadius`; `rock_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `earthshaker_enchant_totem` | `scepter_acceleration_horizontal`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration` |
| `earthshaker_fissure` | `fissure_radius`: `GetAOERadius`, `GetRadius` |
| `earthshaker_slugger` | `projectile_body_initial_impact_radius`: `GetAOERadius`, `GetRadius` |
| `elder_titan_ancestral_spirit` | `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `elder_titan_earth_splitter` | `crack_width`: `GetEndWidth`, `GetStartWidth`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `elder_titan_echo_stomp` | `radius`: `GetAOERadius` |
| `elder_titan_natural_order` | `radius`: `GetAOERadius` |
| `enchantress_natures_attendants` | `radius`: `GetAOERadius` |
| `enigma_black_hole` | `pull_rotate_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `enigma_event_horizon` | `radius`: `GetAOERadius` |
| `faceless_void_time_dilation` | `radius`: `GetAOERadius` |
| `faceless_void_time_lock` | `delay`: `GetImpactDelay` |
| `faceless_void_time_walk` | `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `furion_spirit_of_the_forest` | `radius_base`: `GetAOERadius`, `GetRadius` |
| `furion_sprout` | `sprout_damage_radius`: `GetAOERadius`, `GetRadius` |
| `furion_wrath_of_nature` | `jump_delay`: `GetImpactDelay` |
| `grimstroke_dark_artistry` | `end_radius`: `GetAOERadius`, `GetRadius` |
| `grimstroke_ink_creature` | `infection_search_radius`: `GetAOERadius`, `GetRadius`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `grimstroke_soul_chain` | `chain_latch_radius`: `GetRadius` |
| `grimstroke_spirit_walk` | `max_stun`: `GetStunDuration`; `radius`: `GetAOERadius` |
| `gyrocopter_call_down` | `missile_delay_tooltip`: `GetImpactDelay` |
| `gyrocopter_flak_cannon` | `radius`: `GetAOERadius` |
| `gyrocopter_rocket_barrage` | `radius`: `GetAOERadius` |
| `hoodwink_acorn_shot` | `bounce_delay`: `GetImpactDelay` |
| `hoodwink_bushwhack` | `trap_radius`: `GetRadius` |
| `hoodwink_decoy` | `decoy_detonate_radius`: `GetAOERadius`, `GetRadius`; `decoy_stun_duration`: `GetStunDuration`; `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `hoodwink_hunters_boomerang` | `radius`: `GetAOERadius` |
| `hoodwink_mistwoods_wayfarer` | `radius`: `GetAOERadius` |
| `hoodwink_scurry` | `radius`: `GetAOERadius` |
| `invoker_deafening_blast` | `radius_end`: `GetAOERadius`, `GetRadius` |
| `invoker_emp` | `delay`: `GetImpactDelay` |
| `invoker_ice_wall` | `glacier_formation_delay`: `GetImpactDelay`; `glacier_formation_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `wall_width`: `GetEndWidth`, `GetStartWidth` |
| `invoker_sun_strike` | `cataclysm_max_range`: `GetMaxCastRange`; `cataclysm_min_range`: `GetMinCastRange`; `delay`: `GetImpactDelay` |
| `invoker_tornado` | `twister_radius`: `GetAOERadius`, `GetRadius` |
| `item_ancient_janggo` | `radius`: `GetAOERadius` |
| `item_arcane_boots` | `aura_radius`: `GetAOERadius` |
| `item_ash_legion_shield` | `block_radius`: `GetAOERadius`, `GetRadius` |
| `item_assault` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_bfury` | `cleave_ending_width`: `GetEndWidth`, `GetStartWidth` |
| `item_bloodslinger` | `radius`: `GetAOERadius`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `item_bloodstone` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_boots_of_bearing` | `radius`: `GetAOERadius` |
| `item_brick` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `item_buckler` | `bonus_aoe_armor`: `GetAOERadius`, `GetRadius` |
| `item_ceremonial_robe` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_chasm_stone` | `aoe_bonus`: `GetAOERadius`, `GetRadius` |
| `item_conjurers_catalyst` | `damage_aoe`: `GetAOERadius`, `GetRadius` |
| `item_crellas_crozier` | `active_radius`: `GetAOERadius` |
| `item_crimson_guard` | `aura_radius`: `GetAOERadius` |
| `item_devastator` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `item_dezun_bloodrite` | `aoe_pct`: `GetAOERadius`, `GetRadius` |
| `item_diffusal_blade` | `purge_root_duration`: `GetRootDuration` |
| `item_disperser` | `purge_root_duration`: `GetRootDuration` |
| `item_dust` | `radius`: `GetAOERadius` |
| `item_essence_distiller` | `soul_radius`: `GetAOERadius`, `GetRadius` |
| `item_fallen_sky` | `impact_radius`: `GetRadius` |
| `item_foragers_kit` | `old_destroy_radius`: `GetAOERadius` |
| `item_giants_ring` | `damage_radius`: `GetAOERadius`, `GetRadius` |
| `item_glimmer_cape` | `initial_fade_delay`: `GetImpactDelay` |
| `item_guardian_greaves` | `aura_radius`: `GetAOERadius` |
| `item_gunpowder_gauntlets` | `splash_radius`: `GetAOERadius`, `GetRadius` |
| `item_headdress` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_holy_locket` | `charge_radius`: `GetAOERadius`, `GetRadius` |
| `item_jidi_pollen_bag` | `debuff_radius`: `GetAOERadius`, `GetRadius` |
| `item_kobold_cup` | `buff_radius`: `GetAOERadius`, `GetRadius` |
| `item_maelstrom` | `chain_delay`: `GetImpactDelay`; `chain_radius`: `GetAOERadius`, `GetRadius` |
| `item_magic_stick` | `charge_radius`: `GetAOERadius`, `GetRadius` |
| `item_magic_wand` | `charge_radius`: `GetAOERadius`, `GetRadius` |
| `item_mana_draught` | `water_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration` |
| `item_manta` | `vision_radius`: `GetAOERadius`, `GetRadius` |
| `item_mekansm` | `aura_radius`: `GetAOERadius` |
| `item_meteor_hammer` | `impact_radius`: `GetRadius` |
| `item_mjollnir` | `chain_delay`: `GetImpactDelay`; `chain_radius`: `GetAOERadius`, `GetRadius` |
| `item_nullifier` | `mute_duration`: `GetMuteDuration` |
| `item_overwhelming_blink` | `radius`: `GetAOERadius` |
| `item_pipe` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_pogo_stick` | `leap_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `leap_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `item_prophets_pendulum` | `delay_pct`: `GetImpactDelay` |
| `item_radiance` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_rattlecage` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `radius`: `GetAOERadius` |
| `item_ring_of_basilius` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_ristuls_devotion` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_seeds_of_serenity` | `radius`: `GetAOERadius` |
| `item_sheepstick` | `upgrade_radius`: `GetAOERadius`, `GetRadius` |
| `item_shivas_guard` | `aura_radius`: `GetRadius` |
| `item_silver_edge` | `visibility_radius`: `GetAOERadius`, `GetRadius` |
| `item_skypiercer` | `buff_cooldown_acceleration_pct`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `close_radius`: `GetAOERadius`, `GetRadius` |
| `item_smoke_of_deceit` | `application_radius`: `GetAOERadius` |
| `item_spirit_vessel` | `soul_radius`: `GetAOERadius`, `GetRadius` |
| `item_tpscroll` | `vision_radius`: `GetAOERadius`, `GetRadius` |
| `item_travel_boots` | `vision_radius`: `GetAOERadius`, `GetRadius` |
| `item_travel_boots_2` | `vision_radius`: `GetAOERadius`, `GetRadius` |
| `item_urn_of_shadows` | `soul_radius`: `GetAOERadius`, `GetRadius` |
| `item_veil_of_discord` | `debuff_radius`: `GetAOERadius`, `GetRadius` |
| `item_vladmir` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `item_ward_dispenser` | `true_sight_range`: `GetTrueSightRadius` |
| `item_witch_blade` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `jakiro_double_trouble` | `second_attack_delay`: `GetImpactDelay` |
| `jakiro_dual_breath` | `end_radius`: `GetAOERadius`, `GetRadius`; `fire_delay`: `GetImpactDelay` |
| `jakiro_ice_path` | `path_radius`: `GetAOERadius`, `GetRadius` |
| `jakiro_liquid_fire` | `radius`: `GetAOERadius` |
| `jakiro_macropyre` | `path_width`: `GetEndWidth`, `GetStartWidth` |
| `juggernaut_blade_fury` | `blade_fury_radius`: `GetAOERadius` |
| `juggernaut_healing_ward` | `healing_ward_aura_radius`: `GetRadius` |
| `juggernaut_omni_slash` | `omni_slash_radius`: `GetAOERadius`, `GetRadius` |
| `kez_echo_slash` | `katana_radius`: `GetAOERadius`, `GetRadius` |
| `kez_falcon_rush` | `rush_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `kez_grappling_claw` | `grapple_speed`: `GetLinearProjectileSpeed` |
| `kez_raptor_dance` | `radius`: `GetAOERadius` |
| `kez_ravens_veil` | `blast_radius`: `GetAOERadius`; `blast_speed`: `GetTrackingProjectileSpeed` |
| `kez_shodo_sai` | `parry_stun_duration`: `GetStunDuration`; `speed_penalty`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `kunkka_ghostship` | `cannon_ball_radius`: `GetAOERadius`, `GetRadius`; `cannon_ball_speed`: `GetTrackingProjectileSpeed`; `tooltip_delay`: `GetImpactDelay` |
| `kunkka_tidal_wave` | `radius`: `GetAOERadius` |
| `kunkka_tidebringer` | `cleave_ending_width`: `GetEndWidth`, `GetStartWidth` |
| `legion_commander_outfight_them` | `radius`: `GetAOERadius` |
| `legion_commander_overwhelming_odds` | `radius`: `GetAOERadius` |
| `leshrac_defilement` | `aoe_per_int`: `GetAOERadius`, `GetRadius` |
| `leshrac_diabolic_edict` | `radius`: `GetAOERadius` |
| `leshrac_greater_lightning_storm` | `radius`: `GetAOERadius` |
| `leshrac_lightning_storm` | `jump_delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `leshrac_pulse_nova` | `radius`: `GetAOERadius` |
| `leshrac_split_earth` | `delay`: `GetImpactDelay` |
| `lich_chain_frost` | `initial_projectile_speed`: `GetLinearProjectileSpeed`; `vision_radius`: `GetAOERadius`, `GetRadius` |
| `lich_frost_shield` | `radius`: `GetAOERadius` |
| `lich_ice_spire` | `aura_radius`: `GetRadius` |
| `life_stealer_infest` | `radius`: `GetAOERadius` |
| `life_stealer_open_wounds` | `spread_radius`: `GetAOERadius`, `GetRadius` |
| `lina_flame_cloak` | `zchangespeed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `lina_laguna_blade` | `damage_delay`: `GetImpactDelay` |
| `lina_light_strike_array` | `light_strike_array_aoe`: `GetRadius` |
| `lion_finger_of_death` | `cleave_ending_width`: `GetEndWidth`, `GetStartWidth`; `damage_delay`: `GetImpactDelay`; `splash_radius`: `GetAOERadius`, `GetRadius` |
| `lone_druid_entangle` | `active_radius`: `GetAOERadius`, `GetRadius` |
| `lone_druid_savage_roar` | `radius`: `GetAOERadius` |
| `lone_druid_savage_roar_bear` | `radius`: `GetAOERadius` |
| `luna_lunar_blessing` | `radius`: `GetAOERadius` |
| `luna_lunar_orbit` | `rotating_glaives_hit_radius`: `GetAOERadius`; `rotating_glaives_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `lycan_howl` | `radius`: `GetAOERadius`, `GetRadius` |
| `lycan_shapeshift` | `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `lycan_summon_wolves` | `bash_chance`: `GetBashDuration` |
| `magnataur_empower` | `cleave_ending_width`: `GetEndWidth`, `GetStartWidth` |
| `magnataur_reverse_polarity` | `pull_radius`: `GetAOERadius` |
| `magnataur_shockwave` | `shock_speed`: `GetTrackingProjectileSpeed` |
| `magnataur_skewer` | `skewer_radius`: `GetAOERadius`, `GetRadius`; `skewer_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `marci_companion_run` | `landing_radius`: `GetRadius`; `max_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration` |
| `marci_grapple` | `landing_radius`: `GetAOERadius`, `GetRadius` |
| `marci_unleash` | `pulse_radius`: `GetAOERadius`, `GetRadius` |
| `medusa_mystic_snake` | `jump_delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `meepo_divided_we_stand` | `radius_tooltip`: `GetAOERadius`, `GetRadius` |
| `meepo_fling_release` | `impact_radius`: `GetAOERadius`, `GetRadius` |
| `meepo_geomancy` | `tree_radius`: `GetAOERadius`, `GetRadius` |
| `meepo_poof` | `radius`: `GetAOERadius` |
| `mirana_invis` | `fade_delay`: `GetImpactDelay` |
| `mirana_leap` | `leap_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `leap_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `mirana_starfall` | `starfall_radius`: `GetAOERadius` |
| `monkey_king_boundless_strike` | `acceleration_z`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `strike_radius`: `GetAOERadius`, `GetRadius` |
| `monkey_king_mischief` | `reveal_radius`: `GetAOERadius`, `GetRadius` |
| `monkey_king_primal_spring` | `impact_radius`: `GetRadius` |
| `monkey_king_tree_dance` | `leap_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `unperched_stunned_duration`: `GetStunDuration` |
| `monkey_king_wukongs_command` | `first_radius`: `GetRadius` |
| `naga_siren_eelskin` | `radius`: `GetAOERadius` |
| `naga_siren_reel_in` | `radius`: `GetAOERadius` |
| `naga_siren_rip_tide` | `radius`: `GetAOERadius` |
| `naga_siren_song_of_the_siren` | `radius`: `GetAOERadius` |
| `necrolyte_ghost_shroud` | `slow_aoe`: `GetAOERadius` |
| `necrolyte_heartstopper_aura` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `nevermore_dark_lord` | `presence_radius`: `GetAOERadius`, `GetRadius` |
| `nevermore_frenzy` | `soul_collection_radius`: `GetAOERadius`, `GetRadius` |
| `nevermore_necromastery` | `shard_fear_duration`: `GetFearDuration` |
| `nevermore_requiem` | `requiem_fear_duration`: `GetFearDuration`; `requiem_radius`: `GetAOERadius` |
| `nevermore_shadowraze1` | `shadowraze_radius`: `GetAOERadius` |
| `nevermore_shadowraze2` | `shadowraze_radius`: `GetAOERadius` |
| `nevermore_shadowraze3` | `shadowraze_radius`: `GetAOERadius` |
| `night_stalker_crippling_fear` | `radius`: `GetAOERadius` |
| `night_stalker_void` | `cast_radius`: `GetRadius` |
| `nyx_assassin_burrow` | `carapace_radius`: `GetAOERadius`, `GetRadius` |
| `obsidian_destroyer_astral_imprisonment` | `damage_radius`: `GetRadius` |
| `ogre_magi_bloodlust` | `multicast_bloodlust_aoe`: `GetAOERadius`, `GetRadius` |
| `ogre_magi_fireblast` | `multicast_delay`: `GetImpactDelay` |
| `ogre_magi_ignite` | `ignite_multicast_aoe`: `GetAOERadius`, `GetRadius`; `multicast_delay`: `GetImpactDelay` |
| `ogre_magi_multicast` | `ability_draft_multicast_delay`: `GetImpactDelay`; `multicast_radius`: `GetAOERadius`, `GetRadius` |
| `ogre_magi_smash` | `multicast_fireshield_aoe`: `GetAOERadius`, `GetRadius`; `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `ogre_magi_unrefined_fireblast` | `multicast_delay`: `GetImpactDelay` |
| `omniknight_degen_aura` | `radius`: `GetAOERadius` |
| `oracle_false_promise` | `radius`: `GetAOERadius` |
| `pangolier_fortune_favors_the_bold` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `pangolier_gyroshell` | `hit_radius`: `GetAOERadius` |
| `pangolier_shield_crash` | `radius`: `GetAOERadius` |
| `pangolier_swashbuckle` | `dash_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `end_radius`: `GetAOERadius`, `GetRadius` |
| `phantom_assassin_blur` | `radius`: `GetAOERadius` |
| `phantom_lancer_doppelwalk` | `delay`: `GetImpactDelay`; `search_radius`: `GetRadius` |
| `primal_beast_colossal` | `aoe_per_threshold`: `GetAOERadius`, `GetRadius` |
| `primal_beast_onslaught` | `charge_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `knockback_radius`: `GetAOERadius`, `GetRadius`; `stun_duration`: `GetStunDuration` |
| `primal_beast_pulverize` | `ministun`: `GetStunDuration`; `splash_radius`: `GetRadius` |
| `primal_beast_rock_throw` | `fragment_impact_radius`: `GetRadius`; `stun_duration`: `GetStunDuration` |
| `primal_beast_trample` | `effect_radius`: `GetAOERadius` |
| `primal_beast_uproar` | `radius`: `GetAOERadius` |
| `pudge_meat_hook` | `self_stun_duration_percent`: `GetStunDuration`; `vision_radius`: `GetAOERadius`, `GetRadius` |
| `pudge_rot` | `rot_radius`: `GetAOERadius` |
| `pugna_nether_ward` | `radius`: `GetAOERadius` |
| `queenofpain_blink` | `shard_aoe`: `GetAOERadius`, `GetRadius` |
| `queenofpain_shadow_strike` | `aoe_radius`: `GetRadius` |
| `queenofpain_sonic_wave` | `final_aoe`: `GetAOERadius`, `GetRadius`; `speed`: `GetTrackingProjectileSpeed` |
| `queenofpain_succubus` | `close_radius`: `GetAOERadius`, `GetRadius` |
| `rattletrap_battery_assault` | `overclocking_radius`: `GetAOERadius` |
| `rattletrap_hookshot` | `latch_radius`: `GetAOERadius`, `GetRadius` |
| `rattletrap_overclocking` | `battery_assault_radius`: `GetAOERadius`, `GetRadius` |
| `rattletrap_power_cogs` | `cogs_radius`: `GetAOERadius`; `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `razor_eye_of_the_storm` | `radius`: `GetAOERadius` |
| `razor_plasma_field` | `radius`: `GetAOERadius` |
| `razor_static_link` | `radius`: `GetAOERadius`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `razor_storm_surge` | `strike_search_radius`: `GetAOERadius`, `GetRadius` |
| `riki_backstab` | `fade_delay`: `GetImpactDelay` |
| `ringmaster_funhouse_mirror` | `vision_radius`: `GetAOERadius`, `GetRadius` |
| `ringmaster_summon_unicycle` | `acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `impact_radius`: `GetAOERadius`, `GetRadius`; `max_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `ringmaster_tame_the_beasts` | `end_width`: `GetEndWidth`, `GetStartWidth` |
| `ringmaster_the_box` | `leap_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `leap_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `leash_radius`: `GetAOERadius`, `GetRadius` |
| `ringmaster_wheel` | `knockback_radius`: `GetRadius`; `wheel_stun`: `GetStunDuration` |
| `ringmaster_whoopee_cushion` | `fart_cloud_radius`: `GetAOERadius`, `GetRadius`; `leap_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `leap_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `rubick_curiosity` | `charge_radius`: `GetAOERadius`, `GetRadius` |
| `rubick_fade_bolt` | `jump_delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `rubick_spell_steal` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `rubick_telekinesis` | `radius`: `GetAOERadius` |
| `sandking_burrowstrike` | `burrow_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `burrow_width`: `GetEndWidth`, `GetStartWidth`; `spine_radius`: `GetAOERadius`, `GetRadius` |
| `sandking_caustic_finale` | `caustic_finale_radius`: `GetAOERadius`, `GetRadius` |
| `sandking_epicenter` | `epicenter_radius_base`: `GetAOERadius` |
| `sandking_sand_storm` | `fade_delay`: `GetImpactDelay`; `sand_storm_radius`: `GetAOERadius` |
| `seasonal_dark_carnival_balloon` | `bounce_delay`: `GetImpactDelay`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `seasonal_dark_carnival_firework` | `radius`: `GetAOERadius`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `seasonal_dark_carnival_pie` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `shadow_shaman_ether_shock` | `end_radius`: `GetAOERadius`, `GetRadius` |
| `shadow_shaman_fowl_play` | `hex_duration`: `GetHexDuration` |
| `shadow_shaman_mass_serpent_ward` | `spawn_radius`: `GetRadius` |
| `shadow_shaman_shackles` | `scepter_shock_radius`: `GetAOERadius`, `GetRadius` |
| `shadow_shaman_urnaconda` | `impact_radius`: `GetAOERadius`, `GetRadius`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `shredder_flamethrower` | `width`: `GetEndWidth`, `GetStartWidth` |
| `shredder_reactive_armor` | `explosion_radius`: `GetAOERadius` |
| `shredder_timber_chain` | `chain_radius`: `GetAOERadius` |
| `shredder_whirling_death` | `whirling_radius`: `GetAOERadius` |
| `silencer_brain_drain` | `silenced_bonus_int_steal_amount`: `GetSilenceDuration` |
| `silencer_glaives_of_wisdom` | `silence_duration`: `GetSilenceDuration` |
| `skeleton_king_reincarnation` | `slow_radius`: `GetAOERadius`, `GetRadius` |
| `skywrath_mage_arcane_bolt` | `extra_bolt_search_radius`: `GetAOERadius`, `GetRadius` |
| `skywrath_mage_concussive_shot` | `launch_radius`: `GetAOERadius` |
| `slardar_amplify_damage` | `puddle_radius`: `GetAOERadius`, `GetRadius` |
| `slardar_seaborn_sentinel` | `river_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `scepter_puddle_radius_tooltip`: `GetAOERadius`, `GetRadius` |
| `slardar_slithereen_crush` | `crush_radius`: `GetAOERadius` |
| `slardar_sprint` | `speed_burst_max_duration`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `slark_dark_pact` | `delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `slark_essence_shift` | `steal_radius`: `GetAOERadius`, `GetRadius` |
| `slark_pounce` | `leash_radius`: `GetAOERadius`, `GetRadius`; `pounce_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `pounce_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `slark_shadow_dance` | `activation_delay`: `GetImpactDelay` |
| `snapfire_firesnap_cookie` | `impact_radius`: `GetAOERadius`, `GetRadius`; `impact_stun_duration`: `GetStunDuration`; `self_cast_delay`: `GetImpactDelay` |
| `snapfire_mortimer_kisses` | `delay_after_last_projectile`: `GetImpactDelay`; `dist_change_speed`: `GetTrackingProjectileSpeed`; `impact_radius`: `GetRadius`; `projectile_width`: `GetEndWidth`, `GetStartWidth` |
| `snapfire_scatterblast` | `shard_stun_duration`: `GetStunDuration` |
| `snapfire_spit_creep` | `impact_radius`: `GetRadius`; `max_acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration`; `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `projectile_width`: `GetEndWidth`, `GetStartWidth`; `stun_duration`: `GetStunDuration` |
| `sniper_shrapnel` | `damage_delay`: `GetImpactDelay` |
| `spectre_desolate` | `radius`: `GetAOERadius` |
| `spectre_dispersion` | `max_radius`: `GetAOERadius`, `GetRadius` |
| `spectre_reality` | `min_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `spectre_spectral_dagger` | `dagger_radius`: `GetAOERadius`, `GetRadius` |
| `spirit_breaker_charge_of_darkness` | `bash_radius`: `GetAOERadius`, `GetBashDuration`, `GetRadius` |
| `spirit_breaker_planar_pocket` | `radius`: `GetAOERadius` |
| `storm_spirit_ball_lightning` | `ball_lightning_aoe`: `GetAOERadius`, `GetRadius` |
| `storm_spirit_electric_vortex` | `radius_scepter`: `GetAOERadius` |
| `storm_spirit_galvanized` | `aoe`: `GetRadius` |
| `storm_spirit_overload` | `overload_aoe`: `GetAOERadius`, `GetRadius` |
| `storm_spirit_static_remnant` | `static_remnant_damage_radius`: `GetAOERadius`; `static_remnant_travel_speed`: `GetTrackingProjectileSpeed` |
| `sven_great_cleave` | `cleave_ending_width`: `GetEndWidth`, `GetStartWidth` |
| `sven_storm_bolt` | `bolt_aoe`: `GetRadius` |
| `sven_warcry` | `radius`: `GetAOERadius` |
| `techies_land_mines` | `activation_delay`: `GetImpactDelay` |
| `techies_minefield_sign` | `aura_radius`: `GetRadius` |
| `techies_mutually_assured_destruction` | `explosion_delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `techies_reactive_tazer` | `explosion_radius`: `GetAOERadius`, `GetRadius` |
| `techies_sticky_bomb` | `acceleration`: `GetLinearProjectileAcceleration`, `GetTrackingProjectileAcceleration` |
| `techies_suicide` | `stun_duration`: `GetStunDuration` |
| `templar_assassin_psi_blades` | `attack_spill_width`: `GetEndWidth`, `GetStartWidth` |
| `templar_assassin_psionic_trap` | `trap_radius`: `GetAOERadius`, `GetRadius` |
| `terrorblade_dark_unity` | `inside_radius_bonus_damage_pct`: `GetAOERadius` |
| `tidehunter_dead_in_the_water` | `projectile_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `tidehunter_gush` | `aoe_scepter`: `GetAOERadius`, `GetRadius` |
| `tidehunter_ravage` | `radius`: `GetAOERadius` |
| `treant_eyes_in_the_forest` | `vision_aoe`: `GetAOERadius`, `GetRadius` |
| `treant_natures_grasp` | `initial_latch_delay`: `GetImpactDelay` |
| `treant_natures_guise` | `radius`: `GetAOERadius` |
| `treant_overgrowth` | `radius`: `GetAOERadius` |
| `troll_warlord_whirling_axes_melee` | `hit_radius`: `GetAOERadius`; `max_range`: `GetMaxCastRange` |
| `tusk_snowball` | `snowball_grab_radius`: `GetAOERadius`, `GetRadius` |
| `tusk_tag_team` | `radius`: `GetAOERadius` |
| `tusk_walrus_kick` | `search_radius`: `GetAOERadius`, `GetRadius` |
| `undying_ceaseless_dirge` | `respawn_delay`: `GetImpactDelay` |
| `undying_soul_rip` | `radius`: `GetAOERadius` |
| `undying_tombstone` | `radius`: `GetAOERadius`; `tombstone_stun_penalty`: `GetStunDuration` |
| `ursa_earthshock` | `shock_radius`: `GetAOERadius` |
| `vengefulspirit_command_aura` | `aura_radius`: `GetAOERadius`, `GetRadius` |
| `vengefulspirit_wave_of_terror` | `vision_aoe`: `GetAOERadius`, `GetRadius` |
| `venomancer_noxious_plague` | `debuff_radius`: `GetAOERadius`, `GetRadius` |
| `venomancer_venomous_gale` | `radius`: `GetAOERadius` |
| `viper_corrosive_skin` | `max_range`: `GetMaxCastRange` |
| `viper_nose_dive` | `corrosive_radius`: `GetRadius`; `dive_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `visage_grave_chill` | `radius`: `GetAOERadius` |
| `visage_gravekeepers_cloak` | `radius`: `GetAOERadius` |
| `visage_soul_assumption` | `radius`: `GetAOERadius` |
| `visage_stone_form_self_cast` | `stun_damage`: `GetStunDuration`; `stun_radius`: `GetAOERadius`, `GetRadius` |
| `visage_summon_familiars` | `additional_target_search_radius`: `GetAOERadius`, `GetRadius` |
| `visage_summon_familiars_stone_form` | `stun_damage`: `GetStunDuration`; `stun_radius`: `GetAOERadius`, `GetRadius` |
| `void_spirit_aether_remnant` | `activation_delay`: `GetImpactDelay`; `end_radius`: `GetAOERadius` |
| `void_spirit_astral_step` | `pop_damage_delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `void_spirit_dissimilate` | `damage_radius`: `GetAOERadius`, `GetRadius` |
| `void_spirit_resonant_pulse` | `radius`: `GetAOERadius` |
| `warlock_eldritch_summoning` | `imp_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `tooltip_imp_explode_radius`: `GetAOERadius`, `GetRadius` |
| `warlock_fatal_bonds` | `search_aoe`: `GetAOERadius`, `GetRadius` |
| `warlock_rain_of_chaos` | `aoe`: `GetRadius` |
| `warlock_shadow_word` | `spell_aoe`: `GetAOERadius`, `GetRadius` |
| `warlock_upheaval` | `aoe`: `GetRadius` |
| `weaver_geminate_attack` | `delay`: `GetImpactDelay` |
| `weaver_shukuchi` | `radius`: `GetAOERadius`; `speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `weaver_the_swarm` | `radius`: `GetAOERadius` |
| `windrunner_powershot` | `arrow_speed`: `GetTrackingProjectileSpeed`; `vision_radius`: `GetAOERadius`, `GetRadius` |
| `winter_wyvern_arctic_burn` | `tree_destruction_radius`: `GetAOERadius`, `GetRadius` |
| `winter_wyvern_splinter_blast` | `split_radius`: `GetRadius` |
| `wisp_spirits` | `default_radius`: `GetAOERadius`, `GetRadius`; `max_range`: `GetMaxCastRange`; `min_range`: `GetMinCastRange` |
| `wisp_tether` | `latch_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed`; `radius`: `GetAOERadius` |
| `witch_doctor_death_ward` | `bounce_radius`: `GetAOERadius`, `GetRadius` |
| `witch_doctor_maledict` | `spread_speed`: `GetLinearProjectileSpeed`, `GetTrackingProjectileSpeed` |
| `witch_doctor_paralyzing_cask` | `bounce_delay`: `GetImpactDelay` |
| `witch_doctor_voodoo_restoration` | `radius`: `GetAOERadius` |
| `zuus_arc_lightning` | `jump_delay`: `GetImpactDelay`; `radius`: `GetAOERadius` |
| `zuus_cloud` | `cloud_radius`: `GetRadius` |
| `zuus_heavenly_jump` | `vision_radius`: `GetAOERadius` |
| `zuus_lightning_bolt` | `sight_radius_day`: `GetAOERadius`, `GetRadius` |
| `zuus_thundergods_wrath` | `sight_radius_day`: `GetAOERadius` |

## When a getter gives a number of its own

Here the answer is no value of the spell. That can be right, because some getters add things up or know a spell by its name.

| Getter | Answer | Spells and items |
| --- | --- | --- |
| `GetAOERadius` | not a number (NaN) | `ancient_apparition_ice_blast`, `ancient_apparition_ice_blast_release` |
| `GetAOERadius` | `300` | `ancient_apparition_ice_blast_release` |
| `GetBashDuration` | `0.500` | `spirit_breaker_nether_strike` |
| `GetDisableDuration` | `3.500` | `death_prophet_silence` |
| `GetDisableDuration` | `4` | `death_prophet_silence` |
| `GetDisableDuration` | `4.500` | `death_prophet_silence`, `night_stalker_crippling_fear` |
| `GetDisableDuration` | `5` | `death_prophet_silence` |
| `GetDisableDuration` | `1.300` | `earthshaker_aftershock`, `earthshaker_enchant_totem` |
| `GetDisableDuration` | `5.500` | `night_stalker_crippling_fear` |
| `GetDisableDuration` | `0.100` | `rattletrap_battery_assault` |
| `GetDisableDuration` | `0.033` | `sniper_assassinate` |
| `GetDisableDuration` | `0.500` | `spirit_breaker_nether_strike` |
| `GetDisableDuration` | `1.200` | `visage_gravekeepers_cloak` |
| `GetDisableDuration` | `0.350` | `zuus_cloud` |
| `GetImpactDelay` | `4` | `ancient_apparition_cold_feet` |
| `GetLinearProjectileLength` | `-1` | `ancient_apparition_ice_blast` |
| `GetLinearProjectileLength` | `649` | `drow_ranger_multishot` |
| `GetLinearProjectileLength` | `779` | `drow_ranger_multishot` |
| `GetLinearProjectileLength` | `1100` | `jakiro_ice_path` |
| `GetLinearProjectileLength` | `1325` | `lion_impale` |
| `GetLinearProjectileLength` | `1525` | `lion_impale` |
| `GetLinearProjectileLength` | `275` | `lion_impale` |
| `GetLinearProjectileLength` | `925` | `lion_impale` |
| `GetLinearProjectileLength` | `2000` | `rattletrap_hookshot` |
| `GetLinearProjectileLength` | `2500` | `rattletrap_hookshot` |
| `GetLinearProjectileLength` | `3000` | `rattletrap_hookshot`, `weaver_the_swarm` |
| `GetLinearProjectileLength` | `2400` | `ringmaster_impalement` |
| `GetLinearProjectileLength` | `1500` | `shadow_demon_shadow_poison` |
| `GetLinearProjectileLength` | `1800` | `spectre_spectral_dagger` |
| `GetLinearProjectileLength` | `700` | `tidehunter_gush` |
| `GetLinearProjectileLength` | `1400` | `vengefulspirit_wave_of_terror` |
| `GetLinearProjectileSpeed` | `750` | `ancient_apparition_ice_blast_release` |
| `GetLinearProjectileSpeed` | `1200` | `beastmaster_wild_axes`, `clinkz_burning_barrage` |
| `GetLinearProjectileSpeed` | `636` | `razor_plasma_field` |
| `GetLinearProjectileSpeed` | `2500` | `sniper_concussive_grenade` |
| `GetRadius` | `350` | `earthshaker_enchant_totem` |
| `GetRadius` | `600` | `life_stealer_consume` |
| `GetRadius` | `1300` | `nevermore_requiem` |
| `GetRadius` | `300` | `nevermore_requiem` |
| `GetRadius` | `-1` | `spectre_haunt`, `zuus_thundergods_wrath` |
| `GetRadius` | `400` | `templar_assassin_trap` |
| `GetSilenceDuration` | `3.500` | `death_prophet_silence` |
| `GetSilenceDuration` | `4` | `death_prophet_silence` |
| `GetSilenceDuration` | `4.500` | `death_prophet_silence`, `night_stalker_crippling_fear` |
| `GetSilenceDuration` | `5` | `death_prophet_silence` |
| `GetSilenceDuration` | `5.500` | `night_stalker_crippling_fear` |
| `GetSilenceDuration` | not a number (NaN) | `templar_assassin_trap`, `templar_assassin_trap_teleport` |
| `GetStunDuration` | `1.300` | `earthshaker_aftershock`, `earthshaker_enchant_totem` |
| `GetStunDuration` | `0.100` | `rattletrap_battery_assault` |
| `GetStunDuration` | `0.033` | `sniper_assassinate` |
| `GetStunDuration` | `1.200` | `visage_gravekeepers_cloak` |
| `GetStunDuration` | `0.350` | `zuus_cloud` |
| `GetTrackingProjectileSpeed` | `1900` | `item_gungir`, `item_rod_of_atos` |
| `GetTrackingProjectileSpeed` | `900` | `necrolyte_death_seeker` |
