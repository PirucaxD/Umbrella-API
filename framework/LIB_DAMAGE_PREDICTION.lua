---@meta

---Predicts health changes by correlating attacks, projectiles, modifiers and effects over time. Its methods
---were found in the metatable.
---@class LIB_DAMAGE_PREDICTION
---@field aura_event_dots LIB_DAMAGE_PREDICTION.aura_event_dots
---@field bonus_damage_modifiers LIB_DAMAGE_PREDICTION.bonus_damage_modifiers
---@field exact_orb_specs LIB_DAMAGE_PREDICTION.exact_orb_specs
---@field modifier_custom_damage LIB_DAMAGE_PREDICTION.modifier_custom_damage
---@field modifier_custom_die_time LIB_DAMAGE_PREDICTION.modifier_custom_die_time
---@field modifier_custom_info LIB_DAMAGE_PREDICTION.modifier_custom_info
---@field modifier_custom_logic LIB_DAMAGE_PREDICTION.modifier_custom_logic
---@field modifier_tracking_particles_custom_logic LIB_DAMAGE_PREDICTION.modifier_tracking_particles_custom_logic
---@field multi_attack_units LIB_DAMAGE_PREDICTION.multi_attack_units
---@field particle_cast_inject_map LIB_DAMAGE_PREDICTION.particle_cast_inject_map
---@field reflect_handlers LIB_DAMAGE_PREDICTION.reflect_handlers
---@field target_bonus_damage_modifiers LIB_DAMAGE_PREDICTION.target_bonus_damage_modifiers
---@field target_proj_by_ability LIB_DAMAGE_PREDICTION.target_proj_by_ability
---@field target_proj_table LIB_DAMAGE_PREDICTION.target_proj_table
---@field targets table<userdata,DamageForecast> Forecasts keyed by the target handle.
---@field aether_remnants any Referenced by 6_damage_prediction.
---@field attack_types table Referenced by armlet_toggle.
---@field call_down_strikes any Referenced by 6_damage_prediction.
---@field call_down_track any Referenced by 6_damage_prediction.
---@field cinder_brew_ignite any Referenced by 6_damage_prediction.
---@field debug any Referenced by armlet_toggle.
---@field deploy_turret_drops any Referenced by 6_damage_prediction.
---@field dot_create_magnitude any Referenced by 6_damage_prediction.
---@field frame_seq number Referenced by 2_dangerouses_data.
---@field frogstomp_zones any Referenced by 6_damage_prediction.
---@field gorgon_grasp_zones any Referenced by 6_damage_prediction.
---@field homing_missiles any Referenced by 6_damage_prediction.
---@field linear_name_map any Referenced by 6_damage_prediction.
---@field magma_kisses_globs any Referenced by 6_damage_prediction.
---@field magma_kisses_impacts any Referenced by 6_damage_prediction.
---@field magma_kisses_last_glob_hurt any Referenced by 6_damage_prediction.
---@field magma_kisses_launch_track any Referenced by 6_damage_prediction.
---@field magma_kisses_particle_track any Referenced by 6_damage_prediction.
---@field maledict_start_hp any Referenced by 6_damage_prediction.
---@field march_caster_params any Referenced by 6_damage_prediction.
---@field march_machines any Referenced by armlet_toggle.
---@field observed_ability_damage any Referenced by 6_damage_prediction.
---@field particle_cp any Referenced by 6_damage_prediction.
---@field particle_cp_n any Referenced by 6_damage_prediction.
---@field plasma_field_rings any Referenced by 6_damage_prediction.
---@field primal_spring_thinkers any Referenced by 6_damage_prediction.
---@field solar_guardian_after_land any Referenced by 6_damage_prediction.
---@field solar_guardian_particle_track any Referenced by 6_damage_prediction.
---@field spark_wraith_placements any Referenced by 6_damage_prediction.
---@field spit_creep_arcs any Referenced by 6_damage_prediction.
---@field spit_creep_last_impact any Referenced by 6_damage_prediction.
---@field split_earth_points any Referenced by 6_damage_prediction.
---@field static_remnant_thinkers any Referenced by 6_damage_prediction.
---@field static_storm_thinkers any Referenced by 6_damage_prediction.
---@field turret_missiles any Referenced by 6_damage_prediction.
---@field turret_spawn any Referenced by 6_damage_prediction.
---@field unit_ability_casts any Referenced by 6_damage_prediction.
---@field unit_attack any Referenced by 6_damage_prediction.
LIB_DAMAGE_PREDICTION = {}

---Resets prediction state, clears animation, projectile and target caches and checks modifier settings.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:__init()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.__init(self) end

---Creates a damage predictor instance using the method metatable.
---
---**In-game check:** answers, gave an empty table.
---
---Example `LIB_DAMAGE_PREDICTION:__new()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@return table
function LIB_DAMAGE_PREDICTION.__new(self) end

---Records cast animation, caster and expected impact data.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `unit`, `activity` and `sequenceName` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_ability_cast_animation(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_ability_cast_animation(self, e) end

---Draws enabled diagnostics for attackers, caches and damage events.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:__on_draw()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.__on_draw(self) end

---Clears attack, target, animation and cast records tied to a destroyed entity.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:__on_entity_destroy(ent)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param ent userdata Entity under consideration.
function LIB_DAMAGE_PREDICTION.__on_entity_destroy(self, ent) end

---Matches actual damage to forecasts and confirms pending impacts.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability`, `target`, `source`, `damage` and `damage_type` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_entity_hurt(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_entity_hurt(self, e) end

---Links a tracked particle to its modifier or ability on creation.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `name` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_particle_create(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_particle_create(self, e) end

---Removes a destroyed particle's modifier association by index.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `index` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_particle_destroy(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_particle_destroy(self, e) end

---Updates particle control point positions and calls the associated handler.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `index` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_particle_update(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_particle_update(self, e) end

---Registers attack, extra hit, bounce and ability projectile launches.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `isAttack`, `handle`, `source`, `target`, `particleSystemHandle` and `ability` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_projectile(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_projectile(self, e) end

---Records projectile destruction time for later impact confirmation.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `isAttack` and `handle` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_projectile_destroy(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_projectile_destroy(self, e) end

---Saves the latest projectile position and tracks Splinter Blast's primary flight separately.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `isAttack` and `handle` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_projectile_loc(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_projectile_loc(self, e) end

---Records attack windups and recognized cast animations.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `npc`, `unit`, `activity` and `sequenceName` from `e` and wrote `unit` into it.
---
---Example `LIB_DAMAGE_PREDICTION:__on_unit_animation(e, from_gesture)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
---@param from_gesture any
function LIB_DAMAGE_PREDICTION.__on_unit_animation(self, e, from_gesture) end

---Closes finished animations, releases manual order bindings and clears cached angles.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `unit` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:__on_unit_animation_end(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.__on_unit_animation_end(self, e) end

---Unbinds a manual Chilling Touch order and resets the stored attack bonus flags.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_aa_clear_manual_order(attacker, expected_anim)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param expected_anim any
function LIB_DAMAGE_PREDICTION._aa_clear_manual_order(self, attacker, expected_anim) end

---Recognizes manually targeted Chilling Touch orders and tracks cancellation.
---
---**In-game check:** runs: our calls went through without an error.
---
---It read `queue`, `npc`, `order` and `ability` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:_aa_observe_manual_order(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION._aa_observe_manual_order(self, e) end

---Finds summoned aura hosts and caches the current scan.
---
---**In-game check:** answers, gave `0`.
---
---It read `host_npc_name` and `source_modifier` from `info`.
---
---Example `LIB_DAMAGE_PREDICTION:_aura_summon_hosts(target, info, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param info table
---@param now any
---@return number
function LIB_DAMAGE_PREDICTION._aura_summon_hosts(self, target, info, now) end

---Finalizes completed attack projectiles and drops stale records and traces.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_auto_proj_frame_trim(now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param now any
function LIB_DAMAGE_PREDICTION._auto_proj_frame_trim(self, now) end

---Links an attack projectile launch to its swing, attacker, target and handle.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `isAttack` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:_auto_proj_launch(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION._auto_proj_launch(self, e) end

---Updates attack projectile flight, expected impact time and damage range.
---
---**In-game check:** answers, gave a table with `attacker`, `attacker_index`, `damage`, `deadline`, `handle`, `impact`, `is_tower`, `launch_time` and more.
---
---It read `handle` from `projectile`.
---
---Example `LIB_DAMAGE_PREDICTION:_auto_proj_poll(projectile, attacker, victim, flight)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param projectile any
---@param attacker userdata Source of the attack.
---@param victim userdata
---@param flight any
---@return table|nil
function LIB_DAMAGE_PREDICTION._auto_proj_poll(self, projectile, attacker, victim, flight) end

---Finds a live projectile handle by attacker and swing timestamp.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_auto_proj_swing_handle(attacker, swing_anchor)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param swing_anchor any
---@return any
function LIB_DAMAGE_PREDICTION._auto_proj_swing_handle(self, attacker, swing_anchor) end

---Checks whether a projectile already owns a swing to avoid double counting.
---
---**In-game check:** answers, gave `true`.
---
---Example `LIB_DAMAGE_PREDICTION:_auto_proj_swing_owned(attacker, swing_anchor)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param swing_anchor any
---@return boolean
function LIB_DAMAGE_PREDICTION._auto_proj_swing_owned(self, attacker, swing_anchor) end

---Computes attack damage from attack phase, saved bonuses, calculation policy and target defenses.
---
---**In-game check:** answers, gave `93.216`.
---
---Example `LIB_DAMAGE_PREDICTION:_calculate_attack_damage(attacker, target, time_to_damage, need_max_damage, scale, skip_cd_proc, ignore_autocast, policy, phase, intent, orb_ability, attack_snapshot)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param time_to_damage number Estimated time until impact.
---@param need_max_damage? number
---@param scale? number
---@param skip_cd_proc? boolean
---@param ignore_autocast? boolean
---@param policy? any
---@param phase? any
---@param intent? any
---@param orb_ability? any
---@param attack_snapshot? any
---@return number
function LIB_DAMAGE_PREDICTION._calculate_attack_damage(self, attacker, target, time_to_damage, need_max_damage, scale, skip_cd_proc, ignore_autocast, policy, phase, intent, orb_ability, attack_snapshot) end

---Captures Solar Guardian's center, pulse interval, flight time and landing data.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_capture_dawnbreaker_solar_guardian(caster, origin, ability)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param caster userdata Unit that uses the ability.
---@param origin Vector
---@param ability userdata Ability handle.
function LIB_DAMAGE_PREDICTION._capture_dawnbreaker_solar_guardian(self, caster, origin, ability) end

---Saves an attack modifier's launch state and validates required numeric values.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `launch_capture` from `spec`.
---
---Example `LIB_DAMAGE_PREDICTION:_capture_orb_launch(spec, attacker, ability, projectile_name, rec)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param spec any
---@param attacker userdata Source of the attack.
---@param ability userdata Ability handle.
---@param projectile_name string
---@param rec any
function LIB_DAMAGE_PREDICTION._capture_orb_launch(self, spec, attacker, ability, projectile_name, rec) end

---Decides whether to close a projectile from destruction, impact estimates and timeout.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `terminal`, `destroy_seen_at`, `seen`, `deadline` and `phase` from `rec` and wrote `phase`, `terminal`, `close_signal` and `retired_at` into it.
---
---Example `LIB_DAMAGE_PREDICTION:_complete_auto_proj(rec, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param rec any
---@param now any
function LIB_DAMAGE_PREDICTION._complete_auto_proj(self, rec, now) end

---Compares actual damage with predicted bounds and logs OK, LESS or MORE.
---
---**In-game check:** runs: our calls went through without an error.
---
---It read `damage`, `calc_damage`, `calc_max` and `source` from `pending`.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_damage_commit(pending)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param pending any
function LIB_DAMAGE_PREDICTION._debug_damage_commit(self, pending) end

---Collects actual and predicted damage for diagnostic comparison.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_damage_event(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION._debug_damage_event(self, e) end

---Placeholder for flushing damage diagnostics. The recovered body is empty.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_damage_flush()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_damage_flush(self) end

---Matches an actual hit to the nearest predicted impact for the debug panel.
---
---**In-game check:** runs: our calls went through without an error.
---
---It read `target`, `damage`, `source` and `ability` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_panel_hit_event(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION._debug_panel_hit_event(self, e) end

---Displays cache sizes for attacks, animations, targets and projectiles.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_cache_status()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_cache_status(self) end

---Displays current game time.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_curtime()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_curtime(self) end

---Displays recent damage records with actual values and predicted ranges.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_damage_log()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_damage_log(self) end

---Draws target health, upcoming attacks, recent hits and freshness indicators.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_dp_panel()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_dp_panel(self) end

---Displays Freezing Field sectors and the next pulse timing.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_ff_sectors()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_ff_sectors(self) end

---Displays per-target forecasts, remaining health and lethal damage times.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_process()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_process(self) end

---Marks attackers on screen and optionally draws lines to their targets.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_debug_render_visualize_attackers()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._debug_render_visualize_attackers(self) end

---Rate-limits diagnostic messages by key.
---
---**In-game check:** answers, gave `true`.
---
---Example `LIB_DAMAGE_PREDICTION:_dev_throttle(key)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param key any
---@return boolean
function LIB_DAMAGE_PREDICTION._dev_throttle(self, key) end

---Moves a pending delayed impact to a separate key when its caster starts another cast.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `damage` from `existing`.
---
---Example `LIB_DAMAGE_PREDICTION:_displace_delayed_cast(caster, existing)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param caster userdata Unit that uses the ability.
---@param existing any
function LIB_DAMAGE_PREDICTION._displace_delayed_cast(self, caster, existing) end

---Adds aura ticks using measured cadence or configured ability values.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_aura_observed(target, abil_name, info, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param abil_name string
---@param info table
---@param now any
function LIB_DAMAGE_PREDICTION._emit_aura_observed(self, target, abil_name, info, now) end

---Predicts each aura instance from host position, speed and lifetime.
---
---**In-game check:** right with a limit: 6 of 10 hits in the game came as its rows said.
---
---It read `host_npc_name`, `predict_horizon`, `damage_type`, `detonation`, `anchor_max_age` and `source_modifier` from `info`.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_aura_per_instance(target, abil_name, info, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param abil_name string
---@param info table
---@param now any
function LIB_DAMAGE_PREDICTION._emit_aura_per_instance(self, target, abil_name, info, now) end

---Adds active attack projectile impacts once per prediction pass.
---
---**In-game check:** right with a limit: 26 of 45 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_auto_proj_rows(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION._emit_auto_proj_rows(self, target) end

---Tests ground areas against the target and adds single or recurring damage events.
---
---**In-game check:** right with a limit: 4 of 5 hits in the game came as its rows said.
---
---It read `state` from `cfg`.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_ground_aoe(target, cfg)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param cfg any
function LIB_DAMAGE_PREDICTION._emit_ground_aoe(self, target, cfg) end

---Predicts impact from a cast marker, radius and projected target position.
---
---**In-game check:** right: the one hit in the game came as its rows said.
---
---It read `row_type_name`, `center_particle`, `freeze_center_on_marker` and `marker` from `cfg`.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_marker_windup(target, cfg)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param cfg any
function LIB_DAMAGE_PREDICTION._emit_marker_windup(self, target, cfg) end

---Adds a modifier tick with damage and timing tolerances.
---
---**In-game check:** right with a limit: 17 of 24 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_modifier_tick(attacker, target, mit, time, window_fwd, window_back, row_type, abil_name)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param mit any
---@param time number Time value used in the calculation.
---@param window_fwd any
---@param window_back any
---@param row_type any
---@param abil_name string
---@return any
function LIB_DAMAGE_PREDICTION._emit_modifier_tick(self, attacker, target, mit, time, window_fwd, window_back, row_type, abil_name) end

---Adds delayed extra attacks and multipliers, excluding projectiles already counted.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_multi_attack_extras(attacker, target, base_time_to_damage, attack_info, is_ranged, target_ground_z, base_anim_time, start_time_arg)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param base_time_to_damage number
---@param attack_info table Attack record.
---@param is_ranged boolean
---@param target_ground_z any
---@param base_anim_time number
---@param start_time_arg any
function LIB_DAMAGE_PREDICTION._emit_multi_attack_extras(self, attacker, target, base_time_to_damage, attack_info, is_ranged, target_ground_z, base_anim_time, start_time_arg) end

---Adds a turret missile impact through the shared damage event handler.
---
---**In-game check:** answers, gave a table with `attacker`, `damage`, `delta_damage`, `is_risk`, `is_tower`, `max_damage`, `time_to_damage`, `type` and more.
---
---Example `LIB_DAMAGE_PREDICTION:_emit_turret_missile(owner, target, mit, impact)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param owner userdata
---@param target userdata Target of the operation.
---@param mit any
---@param impact any
---@return any
function LIB_DAMAGE_PREDICTION._emit_turret_missile(self, owner, target, mit, impact) end

---Finds targets capable of reflecting damage back to the current hero.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_find_reflecting_victims(me)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param me any
---@return any
function LIB_DAMAGE_PREDICTION._find_reflecting_victims(self, me) end

---Snapshots attack bonuses at windup, including Impetus, Chilling Touch and Hammer of Purity.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_freeze_orb_composition(anim_rec, attacker)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param anim_rec any
---@param attacker userdata Source of the attack.
function LIB_DAMAGE_PREDICTION._freeze_orb_composition(self, anim_rec, attacker) end

---Returns the cached modifier field collection.
---
---**In-game check:** answers, gave an empty table.
---
---Example `LIB_DAMAGE_PREDICTION._get_modifier_cache_fields()`.
---@return table
function LIB_DAMAGE_PREDICTION._get_modifier_cache_fields() end

---Resolves Rocket Barrage radius for Gyrocopter's Shard-enhanced Homing Missile.
---
---**In-game check:** answers, gave `700`.
---
---Example `LIB_DAMAGE_PREDICTION._gyro_shard_radius(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION._gyro_shard_radius(ability, mod) end

---Checks for any supported reflection modifier on the victim.
---
---**In-game check:** answers, gave `false`.
---
---Example `LIB_DAMAGE_PREDICTION:_has_reflect_mod(victim)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param victim userdata
---@return boolean
function LIB_DAMAGE_PREDICTION._has_reflect_mod(self, victim) end

---Estimates whether Homing Missile is chasing the target using heading and nearby units.
---
---**In-game check:** answers, gave `true`.
---
---It wrote `_dp_ident_dropped` into `e`.
---
---Example `LIB_DAMAGE_PREDICTION:_homing_missile_chases_me(e, target, target_pos, mo, dist_raw, idx)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
---@param target userdata Target of the operation.
---@param target_pos Vector
---@param mo any
---@param dist_raw any
---@param idx any
---@return boolean
function LIB_DAMAGE_PREDICTION._homing_missile_chases_me(self, e, target, target_pos, mo, dist_raw, idx) end

---Checks continued aura host movement from successive positions and timestamps.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION:_host_motion_alive(unit, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param unit userdata
---@param now any
---@return any
function LIB_DAMAGE_PREDICTION._host_motion_alive(self, unit, now) end

---Checks enemy states and modifiers for an invisible aura source.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `LIB_DAMAGE_PREDICTION:_host_source_hidden(info)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param info table
---@return boolean
function LIB_DAMAGE_PREDICTION._host_source_hidden(self, info) end

---Checks Impetus level and cooldown and returns readiness, damage percentage and distance cap.
---
---**In-game check:** answers, gave `true`, `20`, `1750`.
---
---Example `LIB_DAMAGE_PREDICTION:_imp_decide_now(imp)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param imp any
---@return boolean|nil
---@return number|nil
---@return number|nil
function LIB_DAMAGE_PREDICTION._imp_decide_now(self, imp) end

---Closes the saved Jinada attack on a matching hit event.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:_jinada_committed_close(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION._jinada_committed_close(self, e) end

---Removes expired Jinada records and updates baseline attack bonuses.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_jinada_committed_purge()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._jinada_committed_purge(self) end

---Finds a committed Jinada swing by attacker and impact time.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_jinada_committed_swing(attacker, impact_time)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param impact_time number
---@return any
function LIB_DAMAGE_PREDICTION._jinada_committed_swing(self, attacker, impact_time) end

---Checks whether observed attack damage already includes Jinada.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_jinada_fold_state(attacker, jinada)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param jinada any
---@return any
function LIB_DAMAGE_PREDICTION._jinada_fold_state(self, attacker, jinada) end

---Counts tracked March of the Machines units.
---
---**In-game check:** answers, gave `0`.
---
---Example `LIB_DAMAGE_PREDICTION:_march_machine_count()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@return number
function LIB_DAMAGE_PREDICTION._march_machine_count(self) end

---Records baseline attack bonus damage for comparison with empowered attacks.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_orb_base_observe(attacker)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
function LIB_DAMAGE_PREDICTION._orb_base_observe(self, attacker) end

---Clears stale attack bonus baselines.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_orb_base_purge()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._orb_base_purge(self) end

---Compares a bonus against its baseline to detect damage already included in the attack.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_orb_fold_state(attacker, abil, kv_key, base_map)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param abil userdata
---@param kv_key string
---@param base_map table
---@return boolean|nil
function LIB_DAMAGE_PREDICTION._orb_fold_state(self, attacker, abil, kv_key, base_map) end

---Formats developer diagnostics and calls AI_BRIDGE_EMIT through a protected call when available.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION._probe(...)`.
---@param ... any
function LIB_DAMAGE_PREDICTION._probe(...) end

---Logs the difference between predicted and confirmed projectile impact times.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_proj_time_log_confirm(handle, abil_name)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param handle any
---@param abil_name string
function LIB_DAMAGE_PREDICTION._proj_time_log_confirm(self, handle, abil_name) end

---Captures predicted impact time, starting distance, participants and estimate source.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_proj_time_record(handle, time, attacker, target, target_pos, current_pos, source)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param handle any
---@param time number Time value used in the calculation.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param target_pos Vector
---@param current_pos any
---@param source any
function LIB_DAMAGE_PREDICTION._proj_time_record(self, handle, time, attacker, target, target_pos, current_pos, source) end

---Estimates a target's share as two divided by eligible target count, capped at one.
---
---**In-game check:** answers, gave `1`.
---
---Example `LIB_DAMAGE_PREDICTION._random_target_share(host, target, radius)`.
---@param host any
---@param target userdata Target of the operation.
---@param radius number Radius around the center point.
---@return number
function LIB_DAMAGE_PREDICTION._random_target_share(host, target, radius) end

---Closes projectile tracking, records the time and reason and releases cached target data.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `terminal` and `phase` from `rec` and wrote `phase`, `terminal`, `close_signal` and `retired_at` into it.
---
---Example `LIB_DAMAGE_PREDICTION:_retire_auto_proj(rec, reason, close_signal, at, why)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param rec any
---@param reason any
---@param close_signal any
---@param at any
---@param why any
function LIB_DAMAGE_PREDICTION._retire_auto_proj(self, rec, reason, close_signal, at, why) end

---Collects diagnostic data on previously unseen ability projectiles.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_scan_unknown_ability_projectiles()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._scan_unknown_ability_projectiles(self) end

---Collects active victim modifiers with registered damage reflection handlers.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_scan_victim_reflect_mods(victim)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param victim userdata
---@return table|nil
function LIB_DAMAGE_PREDICTION._scan_victim_reflect_mods(self, victim) end

---Estimates health spent on attacks, including Huskar's Burning Spear.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_self_attack_cost_amount(me)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param me any
---@return number
function LIB_DAMAGE_PREDICTION._self_attack_cost_amount(self, me) end

---Records Echo Slam's caster, team, ability and start time.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_snapshot_earthshaker_echo_slam(caster, ability, t0)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param caster userdata Unit that uses the ability.
---@param ability userdata Ability handle.
---@param t0 any
function LIB_DAMAGE_PREDICTION._snapshot_earthshaker_echo_slam(self, caster, ability, t0) end

---Captures a diving Beastmaster hawk's target, raw damage and impact time.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `unit` and `castpoint` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:_snapshot_hawk_dive(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION._snapshot_hawk_dive(self, e) end

---Solves linear projectile collisions with moving targets and nearby splash recipients.
---
---**In-game check:** answers, gave `0`, `0`, `0`, `0`, `4`, a point.
---
---It read `ally_x`, `ally_y`, `ally_hull`, `damage_field`, `splash_pct_field`, `owner_field`, `trace_flag` and `state` from `cfg`.
---
---Example `LIB_DAMAGE_PREDICTION:_solve_linear_projectiles(target, cfg)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param cfg any
---@return number
---@return number
---@return number
---@return number
---@return number
---@return Vector|nil
---@return any
---@return any
---@return any
function LIB_DAMAGE_PREDICTION._solve_linear_projectiles(self, target, cfg) end

---Fits a Spit Creep arc to observed positions and estimates landing time and center.
---
---**In-game check:** runs: our calls went through without an error.
---
---It read `solved_at`, `landed`, `unit`, `c_t` and `f_t` from `entry` and wrote `solved_at`, `f_z`, `f_y`, `f_x`, `f_t`, `c_z`, `c_y`, `c_x`, `c_t` and `z_span` into it.
---
---Example `LIB_DAMAGE_PREDICTION:_solve_spit_creep_arc(entry, target, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param entry table
---@param target userdata Target of the operation.
---@param now any
function LIB_DAMAGE_PREDICTION._solve_spit_creep_arc(self, entry, target, now) end

---Checks for a live projectile matching caster, ability and target.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_targetproj_live_owner(caster, ability_name, target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param caster userdata Unit that uses the ability.
---@param ability_name string Internal ability name.
---@param target userdata Target of the operation.
---@return any
function LIB_DAMAGE_PREDICTION._targetproj_live_owner(self, caster, ability_name, target) end

---Logs projectile lifecycle events with phase, damage and termination reason.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_trace_auto(event, record, handle, source, target, phase, owner, row, terminal, reason, extra)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param event any
---@param record table
---@param handle any
---@param source any
---@param target userdata Target of the operation.
---@param phase any
---@param owner userdata
---@param row any
---@param terminal any
---@param reason any
---@param extra any
function LIB_DAMAGE_PREDICTION._trace_auto(self, event, record, handle, source, target, phase, owner, row, terminal, reason, extra) end

---Creates a numbered projectile trace record.
---
---**In-game check:** answers, gave `nil`.
---
---Example `LIB_DAMAGE_PREDICTION:_trace_auto_open(record, handle)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param record table
---@param handle any
---@return any
function LIB_DAMAGE_PREDICTION._trace_auto_open(self, record, handle) end

---Restores tracing state for a previously seen projectile handle.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_trace_auto_recover(record, handle)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param record table
---@param handle any
function LIB_DAMAGE_PREDICTION._trace_auto_recover(self, record, handle) end

---Marks a suppressed projectile trace and records the reason.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_trace_auto_suppress(record, handle, source, target, phase, owner, reason)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param record table
---@param handle any
---@param source any
---@param target userdata Target of the operation.
---@param phase any
---@param owner userdata
---@param reason any
function LIB_DAMAGE_PREDICTION._trace_auto_suppress(self, record, handle, source, target, phase, owner, reason) end

---Tracks projectile hops and resets stale bounce chains.
---
---**In-game check:** answers, gave a table with `hop_by_handle`, `hops`, `last_seen`.
---
---It read `map_index` from `cfg`.
---
---Example `LIB_DAMAGE_PREDICTION:_track_bounce_chain(chain_key, map_key, handle, now, cfg)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param chain_key any
---@param map_key any
---@param handle any
---@param now any
---@param cfg any
---@return table
function LIB_DAMAGE_PREDICTION._track_bounce_chain(self, chain_key, map_key, handle, now, cfg) end

---Updates effects triggered by a caster's death using source position and radius.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:_update_death_anchor_casts()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION._update_death_anchor_casts(self) end

---Finds the nearest additional eligible target, excluding invulnerable and out-of-game units.
---
---**In-game check:** answers, gave `202.485`, `0`, `3`, a unit.
---
---Example `LIB_DAMAGE_PREDICTION:_zone_nearest_cotarget(target, cx, cy, radius, now)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param cx any
---@param cy any
---@param radius number Radius around the center point.
---@param now any
---@return number|nil
---@return number
---@return number
---@return userdata|nil
function LIB_DAMAGE_PREDICTION._zone_nearest_cotarget(self, target, cx, cy, radius, now) end

---Reports Chilling Touch state for a committed attack as known, absent or unknown.
---
---**In-game check:** answers, gave `"absent"`: 250, `"known"`: 3.
---
---It is about Chilling Touch, so it was asked for Ancient Apparition only. With `"known"` comes a table, with `"absent"` nothing.
---
---Example `LIB_DAMAGE_PREDICTION:aa_committed(attacker, target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@return string
---@return table|nil
function LIB_DAMAGE_PREDICTION.aa_committed(self, attacker, target) end

---Matches an ability name against a single entry or a list.
---
---**In-game check:** right: yes for the same name and for a name in the list, no for others.
---
---Example `LIB_DAMAGE_PREDICTION.abil_name_matches(v, name)`.
---@param v any
---@param name string Lookup name.
---@return boolean
function LIB_DAMAGE_PREDICTION.abil_name_matches(v, name) end

---Appends a damage event with bounds, timing, source, type and risk flag.
---
---**In-game check:** right: the hit we handed over stood in the forecast, with our damage and our time.
---
---**Correction:** The declared return is `number`. It gives the row that it put into the forecast.
---
---Example `LIB_DAMAGE_PREDICTION:add_damage(attacker, target, damage, max_damage, time_to_damage, is_tower, type, is_control_by_player, start_time, is_risk, anim_time)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param damage number Damage amount.
---@param max_damage number
---@param time_to_damage number Estimated time until impact.
---@param is_tower boolean
---@param type any
---@param is_control_by_player? boolean
---@param start_time? number
---@param is_risk? boolean
---@param anim_time? number
---@return DamageEvent
function LIB_DAMAGE_PREDICTION.add_damage(self, attacker, target, damage, max_damage, time_to_damage, is_tower, type, is_control_by_player, start_time, is_risk, anim_time) end

---Adds an external damage forecast to the target using opts.
---
---**In-game check:** answers, gave a table with `anim_time`, `attacker`, `damage`, `delta_damage`, `is_control_by_player`, `is_risk`, `is_tower`, `max_damage` and more.
---
---It read `attacker`, `damage`, `max_damage`, `time_to_damage`, `type`, `is_tower`, `is_control_by_player`, `start_time`, `is_risk` and `anim_time` from `opts`.
---
---**Correction:** The declared return is `number`. It gives the row that it put into the forecast.
---
---Example `LIB_DAMAGE_PREDICTION:add_external_damage(target, opts)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param opts any Options for this calculation.
---@return DamageEvent
function LIB_DAMAGE_PREDICTION.add_external_damage(self, target, opts) end

---Resets the target's forecast and initializes current and maximum health for a new pass.
---
---**In-game check:** right: a forecast with the health of the unit, empty again at each call.
---
---Example `LIB_DAMAGE_PREDICTION:begin(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param hp? number Health used for this calculation.
---@param max_hp? number
---@return DamageForecast
function LIB_DAMAGE_PREDICTION.begin(self, target, hp, max_hp) end

---Calls begin and selects the outgoing_exact damage policy.
---
---**In-game check:** answers, gave a table with `_dot_injected`, `attacks`, `begin_count`, `frame_seq`, `hp`, `max_hp`, `modifiers`, `outgoing_hp_unknown` and more.
---
---Example `LIB_DAMAGE_PREDICTION:begin_outgoing(target, hp, max_hp)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param hp number Health used for this calculation.
---@param max_hp any
---@return any
function LIB_DAMAGE_PREDICTION.begin_outgoing(self, target, hp, max_hp) end

---Measures time from attack animation start to melee impact or projectile release.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetAttackAnimPoint` / `NPC.GetAttackSpeed` (66,426 of 67,006 looks, 66,426 of 67,006 telling).
---
---The first result is the real time from the start of the attack to the launch. `NPC.GetAttackAnimPoint` alone is the base value, before attack speed. It goes by `calculate_attack_speed` and carries its misses, such as 0.289 against 0.318 for the Nyx Assassin named there and 0.248 against 0.272 for the Magnus. For a Winter Wyvern it knows more, 0.084 against 0.209: the quick launch of her Arctic Burn, which the documented call leaves out.
---
---Example `LIB_DAMAGE_PREDICTION.calculate_attack_point(npc)`.
---@param npc userdata Unit handle.
---@return number
---@return number
---@return number
function LIB_DAMAGE_PREDICTION.calculate_attack_point(npc) end

---Calculates attack speed with limits and Tiny's Grow adjustment.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetAttackSpeed` x 100 (66,490 of 67,009 looks, 66,490 of 67,009 telling).
---
---In the units of the hero panel: 100 is one attack per base attack time. It leaves out what takes a share of the whole attack speed, and that is what nearly all looks that differ have in common. With the enchantment Titanic, which costs 9 percent, a Nyx Assassin got 158.9 against 144.6 and a Magnus 201.8 against 183.6. A Hoodwink got 260.4 against 195.3, which is exactly 25 percent less, and so did a Beastmaster (263.4 against 197.55) and a Life Stealer (291.2 against 218.4). That is what an Eye of Skadi takes (`cold_attack_slow_melee` and `cold_attack_slow_ranged` are -25), and in each of these matches at least one of their enemies had one, but the slow on them was not written down. In three older looks at a heavy slow it said 20, 20 and 27.4 where `NPC.GetAttackSpeed` said 10, 35 and 35. 20 is the lowest attack speed of the game, so there it may be the better number, which is a guess. Use instead: `NPC.GetAttackSpeed(npc) * 100`.
---
---Example `LIB_DAMAGE_PREDICTION.calculate_attack_speed(npc)`.
---@param npc userdata Unit handle.
---@return number
function LIB_DAMAGE_PREDICTION.calculate_attack_speed(npc) end

---Estimates incoming attack damage using incoming_conservative.
---
---**In-game check:** answers: within 3 percent or 2 points of the real hit for 95 of 258 attacks (demo games up to 27 December).
---
---The least one attack does when nothing blocks it, and the game rolls a few percent more. For ten of the eleven pairs of heroes we have it was `NPC.GetTrueDamage` times `NPC.GetArmorDamageMultiplier` of the target. For Clockwerk on Lion it was 94.0 where those two give 86.1, and it was the better one: the attacks did 95 to 96. A critical hit that is sure to come is in it: 254 for a Dawnbreaker with her Luminosity ready, where the hits did 255 and 261 and 127 is her plain attack. What comes by chance is not: it said 106.5 for a Drow Ranger, and four of her eleven arrows did 271 to 290. The block that takes 16 points off about every second attack on a melee hero is not in it: 47.5 for Arc Warden on a Bloodseeker, where the attacks did 49 to 52 or 37 to 41. Lion has that block too while Finger of Death lets him fight with his fists, and in those 20 seconds many of the 95 were an 86.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_damage(attacker, target, time_to_damage, need_max_damage, scale, skip_cd_proc, ignore_autocast)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param time_to_damage number Estimated time until impact.
---@param need_max_damage? number
---@param scale? number
---@param skip_cd_proc? boolean
---@param ignore_autocast? boolean
---@return number
function LIB_DAMAGE_PREDICTION.calculate_damage(self, attacker, target, time_to_damage, need_max_damage, scale, skip_cd_proc, ignore_autocast) end

---Updates a modifier damage event using target health, damage type and special rules.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `mod_info` from `attack_info`.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_modifier_damage(attack_info, target, unit_info, hp, risk_hp)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attack_info table Attack record.
---@param target userdata Target of the operation.
---@param unit_info table State of the unit under evaluation.
---@param hp number Health used for this calculation.
---@param risk_hp number Health threshold used by the risk check.
function LIB_DAMAGE_PREDICTION.calculate_modifier_damage(self, attack_info, target, unit_info, hp, risk_hp) end

---Schedules future modifier damage from tick intervals and previous timestamps.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_modifiers_will_damage(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.calculate_modifiers_will_damage(self, target) end

---Returns whether movement is required, current distance and attack range.
---
---**In-game check:** answers, gave `true`, `293.277`, `174`.
---
---It read `ref`, `compensation_pos` and `attack_range` from `attacker_info`.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_need_go(attacker_info, target_ref)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker_info table
---@param target_ref userdata
---@return boolean
---@return number
---@return number
function LIB_DAMAGE_PREDICTION.calculate_need_go(self, attacker_info, target_ref) end

---Estimates outgoing damage from a committed attack and the selected attack modifier.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetTrueDamage` x `NPC.GetArmorDamageMultiplier` of the target (0 of 5,026 looks, 0 of 5,026 telling).
---
---nil in every look. `supports_outgoing_exact` said no for the six heroes we asked with, so it probably works only for heroes whose attacks the library knows in detail. That is a guess. Use instead: `LIB_DAMAGE_PREDICTION:calculate_damage`, an estimate for one attack.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_outgoing_attack(attacker, target, time_to_damage, need_max_damage, intent, orb_ability)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param time_to_damage number Estimated time until impact.
---@param need_max_damage number
---@param intent any
---@param orb_ability any
---@return any
function LIB_DAMAGE_PREDICTION.calculate_outgoing_attack(self, attacker, target, time_to_damage, need_max_damage, intent, orb_ability) end

---Previews outgoing damage for a prospective attack order.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetTrueDamage` x `NPC.GetArmorDamageMultiplier` of the target (0 of 5,027 looks, 0 of 5,027 telling).
---
---nil in every look, as `calculate_outgoing_attack`. Use instead: `LIB_DAMAGE_PREDICTION:calculate_damage`, an estimate for one attack.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_outgoing_preview(attacker, target, time_to_damage, need_max_damage, intent, orb_ability)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param time_to_damage number Estimated time until impact.
---@param need_max_damage number
---@param intent any
---@param orb_ability any
---@return any
function LIB_DAMAGE_PREDICTION.calculate_outgoing_preview(self, attacker, target, time_to_damage, need_max_damage, intent, orb_ability) end

---Estimates ranged impact time using animation, position and flight corrections.
---
---**In-game check:** differs in some looks. Closest to distance / `NPC.GetAttackProjectileSpeed` (664 of 4,040 looks, 664 of 4,040 telling).
---
---Close to the distance divided by the speed, with corrections of its own in both directions: 2.115 against 2.044 seconds, 0.631 against 0.708 and 2.198 against 1.465. What they stand for is not known. In about three of a thousand looks it raised an error inside the library ("attempt to index a nil value (local 'kp')"), so call it through `pcall`.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_range_attack_time(attacker, target, allow_anim_detect, is_unit_who_lasthit)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param allow_anim_detect any
---@param is_unit_who_lasthit boolean
---@return number
function LIB_DAMAGE_PREDICTION.calculate_range_attack_time(self, attacker, target, allow_anim_detect, is_unit_who_lasthit) end

---Assigns target priorities by unit type and siege attacker status.
---
---**In-game check:** answers, gave `4`.
---
---It read `is_creep`, `is_hero`, `is_siege` and `is_tower` from `info_path`.
---
---Example `LIB_DAMAGE_PREDICTION:calculate_unit_weight(info_path, attacker_is_siege)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param info_path any
---@param attacker_is_siege any
---@return number
function LIB_DAMAGE_PREDICTION.calculate_unit_weight(self, info_path, attacker_is_siege) end

---Checks modifier names and attributes against KeyValues and reports missing entries.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:check_modifier_custom_info_relevance()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.check_modifier_custom_info_relevance(self) end

---Adds expected impacts from observed ability cast animations.
---
---**In-game check:** right with a limit: 48 of 61 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_ability_animations(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_ability_animations(self, target) end

---Matches incoming ability projectiles to the target and predicts impacts.
---
---**In-game check:** right with a limit: 5 of 6 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_ability_projectiles(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_ability_projectiles(self, target) end

---Processes Pit of Malice through the shared ground area model.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_abyssal_underlord_pit_of_malice(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_abyssal_underlord_pit_of_malice(self, target) end

---Estimates Spark Wraith activation using radius, lifetime and competing targets.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_arc_warden_spark_wraith(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_arc_warden_spark_wraith(self, target) end

---Restores persistent on-hit effects without duplicating recorded events.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_attack_dot_persist(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_attack_dot_persist(self, target) end

---Collects ongoing attacks with windup, projectile travel and protection checks.
---
---**In-game check:** right with a limit: 66 of 99 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_attacks(target, outgoing_exact)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param outgoing_exact? any
function LIB_DAMAGE_PREDICTION.collect_attacks(self, target, outgoing_exact) end

---Adds recurring aura damage using observed cadence or individual sources.
---
---**In-game check:** right with a limit: 8 of 12 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_aura_event_dots(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_aura_event_dots(self, target) end

---Adds expected magical damage from a Beastmaster hawk dive.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_beastmaster_hawk_dive(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_beastmaster_hawk_dive(self, target) end

---Predicts Blood Rite impacts inside the marked area.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_bloodseeker_blood_rite(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_bloodseeker_blood_rite(self, target) end

---Accounts for Hoof Stomp windup and radius using its cast marker.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_centaur_hoof_stomp_windup(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_centaur_hoof_stomp_windup(self, target) end

---Separates Starbreaker swipes and final smash by radius and damage.
---
---**In-game check:** right with a limit: 1 of 2 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_dawnbreaker_fire_wreath(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_dawnbreaker_fire_wreath(self, target) end

---Includes lingering Solar Guardian effects after landing.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_dawnbreaker_solar_guardian_after_land(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_dawnbreaker_solar_guardian_after_land(self, target) end

---Checks Solar Guardian completion and adds landing damage.
---
---**In-game check:** right: the one hit in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_dawnbreaker_solar_guardian_land(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_dawnbreaker_solar_guardian_land(self, target) end

---Includes Solar Guardian pulses before channel completion.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_dawnbreaker_solar_guardian_pulses(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_dawnbreaker_solar_guardian_pulses(self, target) end

---Estimates increasing Static Storm damage from pulse timing and observations.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_disruptor_static_storm(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_disruptor_static_storm(self, target) end

---Adds expected magical damage from the recorded Echo Slam cast.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_earthshaker_echo_slam(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_earthshaker_echo_slam(self, target) end

---Uses the Time Walk cast marker to predict its landing area.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_faceless_void_time_walk_land(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_faceless_void_time_walk_land(self, target) end

---Adds Call Down strikes from registered ground areas.
---
---**In-game check:** right: the one hit in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_gyrocopter_call_down(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_gyrocopter_call_down(self, target) end

---Tracks Homing Missile direction and estimates whether it will hit this target.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_gyrocopter_homing_missile(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_gyrocopter_homing_missile(self, target) end

---Adds delayed Sun Strike damage inside its marked area.
---
---**In-game check:** differs: its row said 455 for the one strike we saw, and Lion took 114. That is a fourth: the damage is split among the units it hits, and the row has it whole.
---
---Example `LIB_DAMAGE_PREDICTION:collect_invoker_sun_strike(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_invoker_sun_strike(self, target) end

---Predicts Fallen Sky landing damage from its windup marker.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_item_fallen_sky_land(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_item_fallen_sky_land(self, target) end

---Adds Meteor Hammer impact within its marked area.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_item_meteor_hammer(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_item_meteor_hammer(self, target) end

---Adds delayed physical damage from Kez's Echo Slash repeat hit.
---
---**In-game check:** differs: its row said 131.7 for the one echo we saw, and Lion took 125.
---
---Example `LIB_DAMAGE_PREDICTION:collect_kez_echo_slash_echo(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_kez_echo_slash_echo(self, target) end

---Accounts for Kez's extra Falcon Rush hit.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_kez_falcon_echo(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_kez_falcon_echo(self, target) end

---Includes Kez's expected physical Grappling Claw strike.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_kez_grapple_strike(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_kez_grapple_strike(self, target) end

---Processes Largo's Frogstomp ground areas.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_largo_frogstomp(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_largo_frogstomp(self, target) end

---Adds expected hits from Gorgon's Grasp volleys.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_medusa_gorgon_grasp(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_medusa_gorgon_grasp(self, target) end

---Starts the target's future modifier tick calculation.
---
---**In-game check:** right: both hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_modifiers(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_modifiers(self, target) end

---Estimates Primal Spring impact using leap state and landing distance.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_monkey_king_primal_spring(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_monkey_king_primal_spring(self, target) end

---Forecasts a specified number of subsequent attacks against the target.
---
---**In-game check:** right with a limit: 50 of 83 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_predictions(target, count)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param count? integer Number of entries.
function LIB_DAMAGE_PREDICTION.collect_predictions(self, target, count) end

---Filters active attack projectiles and refreshes their flight records.
---
---**In-game check:** right with a limit: 26 of 45 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_projectiles(target, filter_fn)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param filter_fn? function
function LIB_DAMAGE_PREDICTION.collect_projectiles(self, target, filter_fn) end

---Estimates when Plasma Field crosses the target and damage at that distance.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_razor_plasma_field(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_razor_plasma_field(self, target) end

---Collects forecasts for reflecting victims and adds damage returned to the current hero.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_reflected_damage(me)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param me any
function LIB_DAMAGE_PREDICTION.collect_reflected_damage(self, me) end

---Adds periodic damage in Sand Storm ground areas.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_sandking_sand_storm(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_sandking_sand_storm(self, target) end

---Includes health spent by the current unit on its own attack.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_self_attack_cost(me)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param me any
function LIB_DAMAGE_PREDICTION.collect_self_attack_cost(self, me) end

---Estimates Dark Pact onset from delay, radius and pulse duration.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_slark_dark_pact_onset(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_slark_dark_pact_onset(self, target) end

---Checks whether the target falls inside Firesnap Cookie's landing area.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_snapfire_firesnap_cookie(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_snapfire_firesnap_cookie(self, target) end

---Adds Mortimer Kisses projectile impacts and lingering ground damage.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_snapfire_mortimer_kisses(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_snapfire_mortimer_kisses(self, target) end

---Estimates Spit Creep impact from its arc and previously observed damage.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_snapfire_spit_creep(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_snapfire_spit_creep(self, target) end

---Checks whether a moving target will reach Static Remnant before it expires.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_storm_static_remnant(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_storm_static_remnant(self, target) end

---Estimates Tinker turret deployment damage from target position and drop radius.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_tinker_deploy_turrets(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_tinker_deploy_turrets(self, target) end

---Checks March of the Machines paths against the target.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_tinker_march(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_tinker_march(self, target) end

---Includes airborne Tinker turret missiles and anticipated shots from turret animations.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_tinker_turret_missiles(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_tinker_turret_missiles(self, target) end

---Estimates impacts within a Visage familiar's Stone Form area.
---
---**In-game check:** right: the one hit in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_visage_stone_form(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_visage_stone_form(self, target) end

---Checks Aether Remnant facing and the target's predicted path through its watch area.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_void_spirit_aether_remnant(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_void_spirit_aether_remnant(self, target) end

---Uses the cast marker to predict Void Spirit's Dissimilate exit area.
---
---**In-game check:** right: the one hit in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:collect_void_spirit_dissimilate(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_void_spirit_dissimilate(self, target) end

---Estimates Splinter Blast shard hits from projectile movement toward the primary target.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:collect_winter_wyvern_splinter_blast(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.collect_winter_wyvern_splinter_blast(self, target) end

---Calculates committed attack damage using the saved target and bonuses including Jinada.
---
---**In-game check:** differs in some looks. Closest to 0 while your hero is not attacking (4,390 of 4,390 looks, none telling).
---
---nil in every look, also while the hero was attacking that very target. Use instead: `LIB_DAMAGE_PREDICTION:calculate_damage`, an estimate for one attack.
---
---**Correction:** The declared return is `number`. It gave nil every time.
---
---Example `LIB_DAMAGE_PREDICTION:committed_attack_damage(attacker, target, time_to_damage)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param time_to_damage number Estimated time until impact.
---@return number|nil
function LIB_DAMAGE_PREDICTION.committed_attack_damage(self, attacker, target, time_to_damage) end

---Matches a damage event to a pending ability projectile by source, target and timing.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability`, `source` and `target` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:confirm_ability_projectile_damage(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.confirm_ability_projectile_damage(self, e) end

---Marks a melee attack as landed on a matching damage event.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:confirm_melee_damage(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.confirm_melee_damage(self, e) end

---Matches damage to an attack projectile and closes its tracking record.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `e`.
---
---Example `LIB_DAMAGE_PREDICTION:confirm_projectile_damage(e)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param e any
function LIB_DAMAGE_PREDICTION.confirm_projectile_damage(self, e) end

---Flags attacks whose sources are predicted to die before impact.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:filter_dead_attacks(target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
function LIB_DAMAGE_PREDICTION.filter_dead_attacks(self, target) end

---Computes the turn angle from attacker facing to target position.
---
---**In-game check:** right with a limit. Same as `NPC.FindRotationAngle` (13,401 of 13,404 looks, 13,378 telling).
---
---In radians, as the documented call. Three times it gave not a number (NaN), each time for a Lifestealer who had nothing to turn. Each comparison with NaN is false, so check `x == x` first. It differed only in the fourth of the six matches of 23 December, and agreed in all 11,127 looks since, 11,104 of them telling.
---
---Example `LIB_DAMAGE_PREDICTION:find_rotation_angle(attacker_pos, attacker_forward, target_pos)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker_pos any
---@param attacker_forward any
---@param target_pos Vector
---@return number
function LIB_DAMAGE_PREDICTION.find_rotation_angle(self, attacker_pos, attacker_forward, target_pos) end

---Infers the likely attack target from facing and available range.
---
---**In-game check:** answers, gave `360`: 7,290, `1.247`: 44, `0.008`: 23, `0`: 22, others 8,757.
---
---Who a unit is about to attack, by the way it faces. The first result is the angle to that unit in degrees, the second the unit. 360 and no unit means that it found nobody.
---
---Example `LIB_DAMAGE_PREDICTION:find_target(ref, is_control_by_player, override_radius)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param ref any
---@param is_control_by_player boolean
---@param override_radius? number
---@return number
---@return userdata|nil
function LIB_DAMAGE_PREDICTION.find_target(self, ref, is_control_by_player, override_radius) end

---Combines attacker and target damage adjustments for the current attack phase.
---
---**In-game check:** answers, gave `9.375`.
---
---Example `LIB_DAMAGE_PREDICTION:get_bonus_damage(attacker, terpila, attacker_damage, time_to_damage, reflect_back_to_attacker, skip_cd_proc, ignore_autocast, policy, phase, intent, orb_ability, attack_snapshot)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@param attacker_damage number Damage attributed to the attacker.
---@param time_to_damage number Estimated time until impact.
---@param reflect_back_to_attacker? any
---@param skip_cd_proc? boolean
---@param ignore_autocast? boolean
---@param policy? any
---@param phase? any
---@param intent? any
---@param orb_ability? any
---@param attack_snapshot? any
---@return number
function LIB_DAMAGE_PREDICTION.get_bonus_damage(self, attacker, terpila, attacker_damage, time_to_damage, reflect_back_to_attacker, skip_cd_proc, ignore_autocast, policy, phase, intent, orb_ability, attack_snapshot) end

---Resolves projectile speed including modifiers such as Arctic Burn.
---
---**In-game check:** right with a limit. Same as `NPC.GetAttackProjectileSpeed` (26,075 of 26,159 looks, 16,237 of 16,321 telling).
---
---It knows what makes the attack of a unit fly faster, and the documented call leaves that out: 1,200 against 700 for a Winter Wyvern in her Arctic Burn, and 300 more for a hero with a Witch Blade or a Parasma, which is the `projectile_speed` of these items. Every look that differs up to 28 December is one of the two: in six logs the difference began when the hero got the item. For a unit without a projectile it gave nil in most looks and 0 in the others. It differed on four days up to 28 December, and agreed in all 272 looks of the demo game since, 181 of them telling.
---
---**Correction:** The declared return is `number`. It can be nil for a unit without a projectile.
---
---Example `LIB_DAMAGE_PREDICTION.get_proj_speed(ref)`.
---@param ref any
---@return number|nil
function LIB_DAMAGE_PREDICTION.get_proj_speed(ref) end

---Checks whether a committed attack or airborne projectile carries Impetus.
---
---**In-game check:** answers, gave `"absent"`: 25, `"known"`: 3.
---
---Heard three times in the round with Enchantress: `"absent"` and nil while no Impetus was on the way, and with one in the air `"known"`, the record of the attack and `"launched"`. The record says among other things `imp_pct`, `imp_cap`, `launch_time`, `impact` and `phase`.
---
---Example `LIB_DAMAGE_PREDICTION:imp_committed(attacker, target)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@return string
---@return table|nil
---@return string|nil
function LIB_DAMAGE_PREDICTION.imp_committed(self, attacker, target) end

---Schedules expected on-hit effects while avoiding duplicates and active modifiers.
---
---**In-game check:** right with a limit: 2 of 3 hits in the game came as its rows said.
---
---Example `LIB_DAMAGE_PREDICTION:inject_attack_dots(attacker, target, impact_time)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param impact_time number
function LIB_DAMAGE_PREDICTION.inject_attack_dots(self, attacker, target, impact_time) end

---Updates time and frame number, clears temporary data and revisits pending hits.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:main_on_update()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.main_on_update(self) end

---Applies damage type, armor, resistance and modifier effects expected at impact.
---
---**In-game check:** differs in some looks. Magical damage: the damage handed in x the target's documented multiplier (11,781 of 13,411 looks, 11,781 of 13,411 telling). Physical damage: the damage handed in x the target's documented multiplier (12,541 of 13,409 looks, 12,541 of 13,409 telling). Pure damage: the damage handed in, unchanged (12,109 of 13,409 looks, 12,109 of 13,409 telling).
---
---It knows more than the documented multiplier, and the game takes its side: of the 236 hits from 24 to 28 December for which the two said different things 208 did what this function says, and nine what the multiplier alone says. In it are your own spell amplification, what takes a part off on the target (Bristleback, Enrage, Dispersion, Flesh Heap, Shadow Walk, Howling Mass and more), shields and barriers, Infused Raindrops, Track, Soulbind and the stacks of Wild Axes. Not in it are your own Partisan's Brand and, on the target, a Prophet's Pendulum and an Aeon Disk. The nine hits were small ones on a target with Infused Raindrops: it takes 120 points off those too, although the drops only count from 75 points up. Physical damage is 0 on a unit that can not be attacked at that moment. Hand it the damage of your own hit and not 100: a block takes the same points off a small hit and a big one, and a barrier that takes 100 whole let 110 of a bigger hit through. More: docs/damage.md.
---
---Example `LIB_DAMAGE_PREDICTION.mitigate_damage(dtype, target, attacker, raw, time_to_damage, ignore_items_minus_armor)`.
---@param dtype any
---@param target userdata Target of the operation.
---@param attacker userdata Source of the attack.
---@param raw any
---@param time_to_damage number Estimated time until impact.
---@param ignore_items_minus_armor boolean
---@return number
function LIB_DAMAGE_PREDICTION.mitigate_damage(dtype, target, attacker, raw, time_to_damage, ignore_items_minus_armor) end

---Reads numeric values from data or AbilityValues and reports missing keys or parse errors.
---
---**In-game check:** answers, gave `100`.
---
---It read `AbilityValues` from `json_path`, and read `damage` from `json_path.AbilityValues`.
---
---Example `LIB_DAMAGE_PREDICTION:parse_number(json_path, js_string, mod_info, abil_name, check_only_on_exists, log_add_text)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param json_path any
---@param js_string any
---@param mod_info table
---@param abil_name string
---@param check_only_on_exists? any
---@param log_add_text? any
---@return any
function LIB_DAMAGE_PREDICTION.parse_number(self, json_path, js_string, mod_info, abil_name, check_only_on_exists, log_add_text) end

---Collects particle control points by name, index, time and distance up to a result limit.
---
---**In-game check:** answers, gave `7`.
---
---Example `LIB_DAMAGE_PREDICTION:particle_cp_collect(name_sub, cp, at, window, out, cap, px, py, max_dist)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param name_sub any
---@param cp integer
---@param at any
---@param window any
---@param out any
---@param cap number Limit used by the calculation.
---@param px any
---@param py any
---@param max_dist any
---@return number
function LIB_DAMAGE_PREDICTION.particle_cp_collect(self, name_sub, cp, at, window, out, cap, px, py, max_dist) end

---Looks for a matching particle control point near a position within a time window.
---
---**In-game check:** answers, gave `-2196.75`, `1158.438`, `128`, `63.6`.
---
---Example `LIB_DAMAGE_PREDICTION:particle_cp_near(name_sub, cp, at, window, px, py)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param name_sub any
---@param cp integer
---@param at any
---@param window any
---@param px any
---@param py any
---@return number|nil
---@return number|nil
---@return number|nil
---@return number|nil
function LIB_DAMAGE_PREDICTION.particle_cp_near(self, name_sub, cp, at, window, px, py) end

---Collects the damage sources enabled in opts, processes events and returns the target forecast.
---
---**In-game check:** right: health right in every look. The next attack on your own hero landed within 0.2 seconds of the named time in 15 of 17 looks (demo games).
---
---Good for "the next attack lands at time t". The list goes on with the two after it, and of those 19 of 34 came: it takes for granted that the attacker keeps hitting and that you stay in his reach. Your own shots at an enemy landed later than named in five of six looks, by 0.24 to 0.59 seconds. `time_to_damage` is a time on the clock of `GlobalVars.GetCurTime` and `delta` the seconds until then. Damage from procs is not in it. What it counts is up to `opts`. With `hp` and `max_hp` alone it has the attacks, and one leaves the list once its projectile is in the air. Set `ability_animations`, `ability_projectiles`, `aura_event_dots`, `modifiers`, `projectiles`, `reflect_damage` and `self_attack_cost` to `true` and it also has spells being cast, everything in the air, auras and effects that tick. Asked like that twice a second in 14 fights of 28 December, its last answer before a hit had held 524 of 691 hits: 413 of 445 from effects that tick, 35 of 41 attacks in full swing, 30 of 42 attacks in the air and 15 of 26 spells being cast. Asked four times a second in eight more fights, for the own hero, a friend and an enemy, it had held 1,127 of 1,507. What a barrier takes is off the damage already. One question took about 0.3 ms with 10 to 29 hits in the answer, and two in the same update with other options did not disturb each other. Without `hp` it raises an error as soon as one attack is found. `movement_max_units` wants a number and `player_ref` a unit: `true` in their place makes every forecast fail. It gives the same table again for the same unit, so read an answer before you ask for the next one.
---
---Example `local prediction = LIB_DAMAGE_PREDICTION:predict(target, { predict_count = 1 })`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param opts? DamageOptions Options for this calculation.
---@return DamageForecast prediction
function LIB_DAMAGE_PREDICTION.predict(self, target, opts) end

---Predicts attacks from movement, range and eligible targets, with a separate tower mode.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:predict_movement_attack(for_tower_helper, scan_heroes)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param for_tower_helper any
---@param scan_heroes any
function LIB_DAMAGE_PREDICTION.predict_movement_attack(self, for_tower_helper, scan_heroes) end

---Processes the forecast and checks whether attackers will die before their attacks land.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:process(target, player_ref, need_risk)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param player_ref userdata
---@param need_risk any
function LIB_DAMAGE_PREDICTION.process(self, target, player_ref, need_risk) end

---Sorts events by time, updates normal and risk-adjusted health estimates and records lethal timing.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:process_light(target, player_ref, need_risk)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param target userdata Target of the operation.
---@param player_ref userdata
---@param need_risk any
function LIB_DAMAGE_PREDICTION.process_light(self, target, player_ref, need_risk) end

---Applies victim reflection rules to one event and adds returned damage to the hero's forecast.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:reflect_emit(me, victim, entry)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param me any
---@param victim userdata
---@param entry table
function LIB_DAMAGE_PREDICTION.reflect_emit(self, me, victim, entry) end

---Resolves attack modifiers from phase, intent and state saved at windup or launch.
---
---**In-game check:** answers, gave `true`, `20`, `1750`.
---
---It read `charged_key` from `spec`.
---
---Example `LIB_DAMAGE_PREDICTION:resolve_orb_composition(spec, attacker, ability, phase, intent, orb_ability, attack_snapshot)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param spec any
---@param attacker userdata Source of the attack.
---@param ability userdata Ability handle.
---@param phase any
---@param intent any
---@param orb_ability any
---@param attack_snapshot any
---@return any
---@return any
---@return any
function LIB_DAMAGE_PREDICTION.resolve_orb_composition(self, spec, attacker, ability, phase, intent, orb_ability, attack_snapshot) end

---Estimates turn time before attacking with movement, facing and position corrections.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetTimeToFacePosition` (10,155 of 13,405 looks, 8,642 of 11,889 telling). The second result: `NPC.FindRotationAngle` in degrees, without its sign (11,645 of 11,649 looks, 11,622 of 11,623 telling).
---
---The first result is the time to turn, the second the angle to turn in degrees: 145.586 where `find_rotation_angle` gave 2.541 in radians. The angle is right, the time changed on the evening of 24 December. Up to then it was the documented time for an angle 0.2 radians smaller, so a hundredth of a second short. Since then it comes in whole ticks of 1/30 second. For Arc Warden it was 0 up to 11 degrees, 0.033 at 31 to 47, 0.067 at 67 to 106 and 0.100 at 144 to 175. 0.133 came too, and no angle was written down with it. Three times both were not a number (NaN), each time for a Lifestealer who had nothing to turn. Each comparison with NaN is false, so check `x == x` first. Use instead: `NPC.GetTimeToFacePosition`.
---
---Example `LIB_DAMAGE_PREDICTION:rotate_time_to_attack(attacker_ref, target_pos, is_moving, compensation_forward, compensation_pos)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker_ref userdata
---@param target_pos Vector
---@param is_moving boolean
---@param compensation_forward? any
---@param compensation_pos? any
---@return number
---@return number
function LIB_DAMAGE_PREDICTION.rotate_time_to_attack(self, attacker_ref, target_pos, is_moving, compensation_forward, compensation_pos) end

---Refines projectile launch offsets using idle position and animation.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:scan_idle_correction()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.scan_idle_correction(self) end

---Refreshes controlled unit data including range, damage and attack windup.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:scan_my_units()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.scan_my_units(self) end

---Refines projectile launch parameters from observed position, direction and attack animation.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION:scan_proj_correction()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
function LIB_DAMAGE_PREDICTION.scan_proj_correction(self) end

---Identifies active attackers and likely targets from animations and facing.
---
---**In-game check:** answers, gave a list of 10.
---
---**Correction:** No return is declared. It gives a list of units, with creeps, heroes and buildings of both sides.
---
---Example `LIB_DAMAGE_PREDICTION:scan_who_attacker_func()`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@return table
function LIB_DAMAGE_PREDICTION.scan_who_attacker_func(self) end

---Logs a diagnostic comparison of ordinary attacks and Lil' Shredder shots.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LIB_DAMAGE_PREDICTION.shredder_probe(attacker, reason, abil, hand, set_dmg, pct, raw, mit, plain)`.
---@param attacker userdata Source of the attack.
---@param reason any
---@param abil userdata
---@param hand any
---@param set_dmg any
---@param pct any
---@param raw any
---@param mit any
---@param plain any
function LIB_DAMAGE_PREDICTION.shredder_probe(attacker, reason, abil, hand, set_dmg, pct, raw, mit, plain) end

---Checks whether the named ability supports the selected calculation route.
---
---**In-game check:** answers, gave `false`.
---
---Asked without a `route` it said no for every spell and item in every match, so there is nothing to build on yet.
---
---Example `LIB_DAMAGE_PREDICTION:supports_exact_ability(ability_name, route)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param route any
---@return boolean
function LIB_DAMAGE_PREDICTION.supports_exact_ability(self, ability_name, route) end

---Checks support for an exact outgoing damage calculation at this stage.
---
---**In-game check:** answers, gave `false`.
---
---It said no for Queen of Pain, Sniper, Grimstroke, Legion Commander, Ancient Apparition and Arc Warden, the six heroes it was asked about.
---
---Example `LIB_DAMAGE_PREDICTION:supports_outgoing_exact(attacker, route)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param route any
---@return boolean
function LIB_DAMAGE_PREDICTION.supports_outgoing_exact(self, attacker, route) end

---Detects damage return effects and provides a function to estimate reflected damage.
---
---**In-game check:** differs in some looks. Closest to the unit has a Blade Mail or a Chipped Vest (39,594 of 40,030 looks, 3,063 telling).
---
---Whether the unit has something that gives damage back, not whether it is on. Seen were a Blade Mail (`modifier_item_blade_mail`), a Chipped Vest (`modifier_item_chipped_vest`), a neutral item, and Spectre's Dispersion (`modifier_spectre_dispersion`), which is every look that differs. They stand in the library's own list `LIB_DAMAGE_PREDICTION.reflect_handlers`, next to Centaur Warrunner's Return and one of the Tormentor, which did not come up. It differed on three days up to 28 December, and agreed in all 6,763 looks since, 343 of them telling. Use instead: the modifier `modifier_item_blade_mail_reflect`, when you want to know whether it is on.
---
---Example `LIB_DAMAGE_PREDICTION:target_have_bm(terpila)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param terpila userdata Unit receiving the attack. The original parameter name is preserved.
---@return boolean
---@return function|nil
function LIB_DAMAGE_PREDICTION.target_have_bm(self, terpila) end

---Estimates time to deal damage including movement, turning, attack readiness, windup and projectile flight.
---
---**In-game check:** answers, gave `0.599`.
---
---It read `ref`, `compensation_pos`, `attack_range`, `target`, `movespeed`, `attack_point`, `is_ranged` and `reload_time` from `attacker_info`.
---
---Example `LIB_DAMAGE_PREDICTION:time_to_deal_damage(attacker_info, target_ref, is_unit_who_lasthit)`.
---@param self LIB_DAMAGE_PREDICTION Receiver supplied automatically by the colon call syntax.
---@param attacker_info table
---@param target_ref userdata
---@param is_unit_who_lasthit? boolean
---@return number
function LIB_DAMAGE_PREDICTION.time_to_deal_damage(self, attacker_info, target_ref, is_unit_who_lasthit) end

---Looks up hero or unit data with inheritance and team-specific variants of Chen's zealot.
---
---**In-game check:** answers, gave a table, with this many entries: `50`: 4,476, `63`: 2,522, `71`: 1,263, `64`: 1,153, others 15,239.
---
---The library's own record of a hero, with the fields its attack forecast works with.
---
---Example `LIB_DAMAGE_PREDICTION.units_get_info(npc, npc_name)`.
---@param npc userdata Unit handle.
---@param npc_name string
---@return table
---@return any
function LIB_DAMAGE_PREDICTION.units_get_info(npc, npc_name) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.__on_threat_create(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.__on_threat_destroy(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.__on_threat_phase_change(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.__on_threat_update(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._ally_heal_probe(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._bonus_damage_source_facts(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._emit_heal(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._heal_cast_target(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._heal_mul(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._heal_probe(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._heal_probe_drops(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._heal_share(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._linear_entry_time(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._morphling_echo_scale(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._sample_wisp_formation(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._think_expired(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._think_grid(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._think_time(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_alt_flights(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_clock(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_clock_fit(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_clock_poll(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_clock_scan(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_eval_attach(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_find_switch(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_flight(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_fly(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_frame(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_hit_from(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_launch_point(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_anim(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_entity_destroy(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_hit(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_hurt(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_order(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_projectile(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_on_projectile_destroy(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_probe_my(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_probe_row(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_reset(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_sim_start(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_stamp_proj(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_stamp_swing(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_swing(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl0_walk(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_bind(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_bounds(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_classify(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_cleave_src(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_collect_cleave(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_crit(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_crit_billed(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_illusion_pct(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_index(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_owner(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_predict(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_probe_cleave(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_probe_row(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_scan_groups(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._tl1_shadow(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._track_chain_frost(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_bill(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_bind(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_cold_sample(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_cold_scan(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_cold_seed(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_drop_gen(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_emit(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_gen_new(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_project(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION._wisp_tick(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.attack_class(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.attack_class_mult(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.attack_hand(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.barrier_break_time(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_chaos_knight_armageddon(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_death_prophet_witchcraft(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_heal_casts(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_heal_modifiers(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_heal_projectiles(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_kunkka_ghostship(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_pangolier_swashbuckle(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_sandking_burrowstrike_spines(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_techies_sticky_bomb(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_undying_bite(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.collect_wisp_spirits(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.get_incoming_forecast(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.healed_hp(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.hp_loss(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.loss_spread(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.observe_wisp_explosion(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.observe_wisp_generation(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.observe_wisp_guardian_create(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.observe_wisp_guardian_destroy(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.spell_is_lethal(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.split_heals(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.stifling_dagger_damage(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.time_l0_request(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.time_my_hit_window(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.time_my_swing_target(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.time_order_ticks(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.time_order_vetoed(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.time_stop_deadline(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LIB_DAMAGE_PREDICTION.turn_ticks(...) end
