---@meta

---Damage prediction rules for aura_event_dots.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots
---@field beastmaster_drums_of_slom LIB_DAMAGE_PREDICTION.aura_event_dots.beastmaster_drums_of_slom
---@field crystal_maiden_freezing_field LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field
---@field dark_willow_bedlam LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam
---@field grimstroke_spirit_walk LIB_DAMAGE_PREDICTION.aura_event_dots.grimstroke_spirit_walk
---@field gyrocopter_homing_rocket_barrage LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage
---@field gyrocopter_rocket_barrage LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_rocket_barrage
---@field juggernaut_omni_slash LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash
---@field leshrac_diabolic_edict LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict
---@field luna_eclipse LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse
---@field luna_lunar_orbit LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit
---@field marci_unleash LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash
---@field pangolier_gyroshell LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell
---@field primal_beast_trample LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample
---@field rattletrap_battery_assault LIB_DAMAGE_PREDICTION.aura_event_dots.rattletrap_battery_assault
---@field razor_eye_of_the_storm LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm
---@field riki_tricks_of_the_trade LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade
---@field sandking_epicenter LIB_DAMAGE_PREDICTION.aura_event_dots.sandking_epicenter
---@field slark_dark_pact LIB_DAMAGE_PREDICTION.aura_event_dots.slark_dark_pact
---@field wisp_spirits LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits
---@field zuus_cloud LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud
LIB_DAMAGE_PREDICTION.aura_event_dots = {}

---Damage prediction rules for beastmaster_drums_of_slom.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.beastmaster_drums_of_slom
LIB_DAMAGE_PREDICTION.aura_event_dots.beastmaster_drums_of_slom = {}

---Interpolates Drums of Slom hit intervals from stacks and cadence limits.
---
---**In-game check:** not found in the game: the table it should be in is not there.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.beastmaster_drums_of_slom.interval_fn(caster)`.
---@param caster userdata Unit that uses the ability.
---@return any
function LIB_DAMAGE_PREDICTION.aura_event_dots.beastmaster_drums_of_slom.interval_fn(caster) end

---Damage prediction rules for crystal_maiden_freezing_field.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field
LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field = {}

---Determines Freezing Field explosion cadence including Shard and Scepter upgrades.
---
---**In-game check:** right: `AbilityDuration` / `num_explosions`, by the values in the game (`0.083`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.interval_kv(ability) end

---Resolves Freezing Field lifetime from channel time and AbilityDuration.
---
---**In-game check:** right: `AbilityDuration`, by the values in the game (`10`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.lifetime_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number|nil
function LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.lifetime_kv(ability, mod) end

---Combines maximum explosion distance and blast radius for Freezing Field coverage.
---
---**In-game check:** right: `explosion_max_dist` + `explosion_radius`, by the values in the game (`1105`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.radius_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.radius_kv(ability) end

---Returns raw damage per Freezing Field explosion.
---
---**In-game check:** right: `damage`, by the values in the game (`250`); all 6 hits in the game did the damage it said.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.raw_damage_fn(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.crystal_maiden_freezing_field.raw_damage_fn(ability) end

---Damage prediction rules for dark_willow_bedlam.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam
LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam = {}

---Estimates Bedlam coverage from roaming and attack radii when the host is unknown.
---
---**In-game check:** right: `roaming_radius` + `attack_radius`, by the values in the game (`500`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.host_fallback_radius_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.host_fallback_radius_kv(ability) end

---Limits Bedlam host displacement to roaming_radius.
---
---**In-game check:** differs: `800`, where `roaming_radius` is 200.
---
---**Correction:** The text says that `roaming_radius` is the limit. The game's files have 200 there, and it gave 800.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.host_move_cap(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.host_move_cap(ability) end

---Derives Bedlam movement speed from travel or orbital motion.
---
---**In-game check:** right: `travel_speed` or the speed of the circle, by the values in the game (`837.758`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.host_move_speed(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.host_move_speed(ability, mod) end

---Reads Bedlam attack cadence from attack_interval.
---
---**In-game check:** right: `attack_interval`, by the values in the game (`0.25`).
---
---This is the time between two shots, not between two hits on one unit. The wisp goes around her once in 1.5 seconds, and a Lion next to her was hit twice in each round, 0.17 seconds apart.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.interval_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.interval_kv(ability, mod) end

---Reads Bedlam's attack radius from attack_radius.
---
---**In-game check:** right: `attack_radius`, by the values in the game (`300`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.radius_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.radius_kv(ability, mod) end

---Returns raw Bedlam hit damage from attack_damage.
---
---**In-game check:** right: `attack_damage`, by the values in the game (`150`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.raw_damage_fn(ability, attacker, target, host, mod)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.dark_willow_bedlam.raw_damage_fn(ability, attacker, target, host, mod) end

---Damage prediction rules for grimstroke_spirit_walk.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.grimstroke_spirit_walk
LIB_DAMAGE_PREDICTION.aura_event_dots.grimstroke_spirit_walk = {}

---Reads Ink Swell pulse damage from damage_per_tick.
---
---**In-game check:** right with a limit: `damage_per_tick`, before resistances (`15`). With the Shard a tick does 40 percent more, and that is not in it: a Lion who takes 58 percent of magic damage took 13 a tick, where 15 would have left 9.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.grimstroke_spirit_walk.raw_damage_fn(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.grimstroke_spirit_walk.raw_damage_fn(ability) end

---Damage prediction rules for gyrocopter_homing_rocket_barrage.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage
LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage = {}

---Uses Homing Missile speed for its Rocket Barrage host.
---
---**In-game check:** right: `speed` of Homing Missile, by the values in the game (`500` for `gyrocopter_homing_missile`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.host_move_speed(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.host_move_speed(ability) end

---Reads the rocket interval from Rocket Barrage.
---
---**In-game check:** right: `rocket_interval` of Rocket Barrage, by the values in the game (`0.1` for `gyrocopter_homing_missile`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.interval_kv(ability) end

---Resolves Rocket Barrage radius around Homing Missile using Shard settings.
---
---**In-game check:** right: `shard_radius` of Homing Missile, or `radius` of Rocket Barrage, by the values in the game (`700` for `gyrocopter_homing_missile`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.radius_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.radius_kv(ability, mod) end

---Estimates a target's share of Homing Missile barrage damage among nearby units.
---
---**In-game check:** right: `rocket_damage` / units near, by the values in the game (`8.667` for `gyrocopter_homing_missile`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.raw_damage_fn(ability, attacker, target, host, mod)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_homing_rocket_barrage.raw_damage_fn(ability, attacker, target, host, mod) end

---Damage prediction rules for gyrocopter_rocket_barrage.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_rocket_barrage
LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_rocket_barrage = {}

---Estimates a target's share of Rocket Barrage damage under random targeting.
---
---**In-game check:** right: `rocket_damage` / units near, by the values in the game (`8.667`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_rocket_barrage.raw_damage_fn(ability, attacker, target, host)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.gyrocopter_rocket_barrage.raw_damage_fn(ability, attacker, target, host) end

---Damage prediction rules for juggernaut_omni_slash.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash
LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash = {}

---Derives Omnislash strike intervals from the attack rate multiplier.
---
---**In-game check:** agrees so far, not proven: it said `0.411`, which fits the rule: seconds per attack / `attack_rate_multiplier`.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash.interval_kv(ability) end

---Reads Omnislash target search radius from omni_slash_radius.
---
---**In-game check:** right: `omni_slash_radius`, by the values in the game (`425`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash.radius_kv(ability)`.
---@param ability userdata Ability handle.
---@return any
function LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash.radius_kv(ability) end

---Calculates raw Omnislash hit damage including the ability bonus.
---
---**In-game check:** right: attack + `bonus_damage`, which the game itself adds while the effect is on, by the values in the game (`106.32`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash.raw_damage_fn(ability, attacker, target, host)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.juggernaut_omni_slash.raw_damage_fn(ability, attacker, target, host) end

---Damage prediction rules for leshrac_diabolic_edict.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict
LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict = {}

---Derives Diabolic Edict cadence from explosion count, duration and talent.
---
---**In-game check:** right: `AbilityDuration` / `num_explosions`, by the values in the game (`0.2`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict.interval_kv(ability) end

---Reads raw damage per Diabolic Edict explosion.
---
---**In-game check:** right: `damage`, by the values in the game (`30`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict.raw_damage_fn(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.leshrac_diabolic_edict.raw_damage_fn(ability) end

---Damage prediction rules for luna_eclipse.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse
LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse = {}

---Selects the standard or Scepter Eclipse beam interval.
---
---**In-game check:** right: `beam_interval`, by the values in the game (`0.3`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse.interval_kv(ability) end

---Reads Eclipse beam damage from Luna's Lucent Beam.
---
---**In-game check:** right: `beam_damage` of Lucent Beam, by the values in the game (`300`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse.raw_damage_fn(ability, attacker)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.luna_eclipse.raw_damage_fn(ability, attacker) end

---Damage prediction rules for luna_lunar_orbit.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit
LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit = {}

---Calculates Lunar Orbit collision intervals from glaive count and rotation speed.
---
---**In-game check:** answers, gave `0.352`, which is `rotating_glaives_movement_radius` / `rotating_glaives_speed` / `rotating_glaives` (225 / 160 / 4).
---
---With a speed of 160 degrees a second four glaives come by every 0.56 seconds, and this is less. Nobody was hit by a Lunar Orbit while we looked, so it is open which of the two the game does.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.interval_kv(ability) end

---Determines the inner Lunar Orbit boundary from movement and collision radii.
---
---**In-game check:** right: movement radius - hit radius, by the values in the game (`25`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.min_radius_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.min_radius_kv(ability) end

---Determines the outer Lunar Orbit boundary from movement and collision radii.
---
---**In-game check:** right: movement radius + hit radius, by the values in the game (`425`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.radius_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.radius_kv(ability) end

---Reads rotating glaive collision damage for Lunar Orbit.
---
---**In-game check:** right: attack x `rotating_glaives_collision_damage` %, by the values in the game (`86.4`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.raw_damage_fn(ability, attacker)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.luna_lunar_orbit.raw_damage_fn(ability, attacker) end

---Damage prediction rules for marci_unleash.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash
LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash = {}

---Limits the age of an Unleash attack timestamp using max_time_window_per_hit.
---
---**In-game check:** right: `max_time_window_per_hit`, by the values in the game (`1`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash.anchor_max_age(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash.anchor_max_age(ability, mod) end

---Estimates Unleash cadence from flurry attack speed and strike count.
---
---**In-game check:** answers, gave `0.136`, asked with `modifier_marci_special_delivery_aura` in place of its own effect.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash.interval_kv(ability, mod, host)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@param host any
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash.interval_kv(ability, mod, host) end

---Reads raw pulse damage for Unleash.
---
---**In-game check:** right: `pulse_damage`, by the values in the game (`150`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash.raw_damage_fn(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.marci_unleash.raw_damage_fn(ability) end

---Damage prediction rules for pangolier_gyroshell.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell
LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell = {}

---Reads Pangolier's Rolling Thunder movement speed from forward_move_speed.
---
---**In-game check:** right: `forward_move_speed`, by the values in the game (`550`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell.host_move_speed(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell.host_move_speed(ability) end

---Reads the delay between repeated Rolling Thunder hits.
---
---**In-game check:** answers, gave `1.8`, asked with `modifier_pangolier_fortune_favors_the_bold` in place of its own effect.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell.interval_kv(nil, mod)`.
---@param _ any Unused argument retained for positional compatibility.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell.interval_kv(_, mod) end

---Computes raw Rolling Thunder damage from base damage and a percentage adjustment.
---
---**In-game check:** right: `AbilityDamage` with `damage_pct`, by the values in the game (`442.4`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell.raw_damage_fn(ability, attacker)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.pangolier_gyroshell.raw_damage_fn(ability, attacker) end

---Damage prediction rules for primal_beast_trample.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample
LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample = {}

---Derives Trample hit cadence from step distance.
---
---**In-game check:** right: `step_distance` / move speed, by the values in the game (`0.459`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample.interval_kv(ability) end

---Combines Trample's base damage with a fraction of Primal Beast's attack.
---
---**In-game check:** right: `base_damage` + attack x `attack_damage` %, by the values in the game (`130`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample.raw_damage_fn(ability, attacker)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.primal_beast_trample.raw_damage_fn(ability, attacker) end

---Damage prediction rules for rattletrap_battery_assault.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.rattletrap_battery_assault
LIB_DAMAGE_PREDICTION.aura_event_dots.rattletrap_battery_assault = {}

---Accounts for Overclocking and random Battery Assault target selection.
---
---**In-game check:** right: `damage` / units near, by the values in the game (`20`); all 12 hits in the game did the damage it said.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.rattletrap_battery_assault.raw_damage_fn(ability, attacker, target, host)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.rattletrap_battery_assault.raw_damage_fn(ability, attacker, target, host) end

---Damage prediction rules for razor_eye_of_the_storm.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm
LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm = {}

---Reads Eye of the Storm strike cadence from strike_interval.
---
---**In-game check:** right: `strike_interval`, by the values in the game (`0.5`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return any
function LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm.interval_kv(ability) end

---Returns raw damage per Eye of the Storm strike.
---
---**In-game check:** right: `damage`, by the values in the game (`90`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm.raw_damage_fn(ability, attacker, target, host)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.razor_eye_of_the_storm.raw_damage_fn(ability, attacker, target, host) end

---Damage prediction rules for riki_tricks_of_the_trade.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade
LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade = {}

---Calculates Tricks of the Trade cadence from duration and attack count including Scepter bonuses.
---
---**In-game check:** right: `AbilityChannelTime` / `attack_count`, or / (`attack_count` - 1) with the first attack at once, with the Scepter's bonus, by the values in the game (`0.6`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade.interval_kv(ability) end

---Builds Tricks of the Trade damage components including a share of base attack damage.
---
---**In-game check:** answers, gave `{ 100, 174.23 }`, asked with `modifier_invisible` in place of its own effect.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade.raw_damage_multi(ability, attacker)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@return table
function LIB_DAMAGE_PREDICTION.aura_event_dots.riki_tricks_of_the_trade.raw_damage_multi(ability, attacker) end

---Damage prediction rules for sandking_epicenter.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.sandking_epicenter
LIB_DAMAGE_PREDICTION.aura_event_dots.sandking_epicenter = {}

---Calculates Epicenter cadence from duration and pulse count.
---
---**In-game check:** right: `AbilityDuration` / `epicenter_pulses`, by the values in the game (`0.3`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.sandking_epicenter.interval_kv(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.sandking_epicenter.interval_kv(ability) end

---Damage prediction rules for slark_dark_pact.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.slark_dark_pact
LIB_DAMAGE_PREDICTION.aura_event_dots.slark_dark_pact = {}

---Divides total Dark Pact damage by pulse count.
---
---**In-game check:** right: `total_damage` / `total_pulses`, by the values in the game (`30`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.slark_dark_pact.raw_damage_fn(ability)`.
---@param ability userdata Ability handle.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.slark_dark_pact.raw_damage_fn(ability) end

---Damage prediction rules for wisp_spirits.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits
LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits = {}

---Derives Spirits contact intervals from orbit time and spirit count.
---
---**In-game check:** not found in the game: the table it should be in is not there.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.interval_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.interval_kv(ability, mod) end

---Reads Io spirit lifetime from spirit_duration.
---
---**In-game check:** not found in the game: the table it should be in is not there.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.lifetime_kv(ability, mod, host)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@param host any
---@return any
function LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.lifetime_kv(ability, mod, host) end

---Reads Spirits collision radius against heroes.
---
---**In-game check:** not found in the game: the table it should be in is not there.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.radius_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.radius_kv(ability, mod) end

---Reads raw spirit collision damage against heroes.
---
---**In-game check:** not found in the game: the table it should be in is not there.
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.raw_damage_fn(ability, attacker, target, host, mod)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.wisp_spirits.raw_damage_fn(ability, attacker, target, host, mod) end

---Damage prediction rules for zuus_cloud.
---@class LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud
LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud = {}

---Reads Nimbus bolt cadence from cloud_bolt_interval.
---
---**In-game check:** right: `cloud_bolt_interval`, by the values in the game (`2.5`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud.interval_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud.interval_kv(ability, mod) end

---Reads Nimbus area radius from cloud_radius.
---
---**In-game check:** right: `cloud_radius`, by the values in the game (`450`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud.radius_kv(ability, mod)`.
---@param ability userdata Ability handle.
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud.radius_kv(ability, mod) end

---Looks up Nimbus strike damage from Zeus's Lightning Bolt.
---
---**In-game check:** right: `damage` of Lightning Bolt, by the values in the game (`380`).
---
---Example `LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud.raw_damage_fn(ability, attacker, target, host, mod)`.
---@param ability userdata Ability handle.
---@param attacker userdata Source of the attack.
---@param target userdata Target of the operation.
---@param host any
---@param mod userdata Active modifier.
---@return number
function LIB_DAMAGE_PREDICTION.aura_event_dots.zuus_cloud.raw_damage_fn(ability, attacker, target, host, mod) end
