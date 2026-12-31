---@meta

---Defines rules for individual abilities and items. Each entry supplies calculations for geometry, timing,
---damage and extra conditions.
---@class DANGEROUSES_LIB
---@field dodgeable DANGEROUSES_LIB.dodgeable
---@field radius DANGEROUSES_LIB.radius
---@field settings DANGEROUSES_LIB.settings
---@field table DANGEROUSES_LIB.table
---@field TYPES table Referenced by dodger.
---@field animations_duples table Referenced by dodger.
---@field by_blink_particle table Referenced by dodger.
---@field by_linear table Referenced by dodger.
---@field by_modifier table Referenced by dodger.
---@field by_particle table Referenced by dodger.
---@field by_projectile table Referenced by dodger.
---@field by_thinker table Referenced by dodger.
DANGEROUSES_LIB = {}

---Finds the trees within reach of a Bushwhack in flight.
---
---Example `DANGEROUSES_LIB.bushwhack_trees(row, flight)`.
---`row` is the entry from `DANGEROUSES_LIB.table`, `flight` the projectile.
---@param row table
---@param flight table
---@return userdata[]
function DANGEROUSES_LIB.bushwhack_trees(row, flight) end

---Appears to fill a given table with dangerous attacks on a unit and return their number.
---
---Example `DANGEROUSES_LIB:collect_attack_threats(unit, _, out)`.
---Returned 0 in every call.
---@param unit userdata
---@param _ any
---@param out table
---@return integer
---@return table
function DANGEROUSES_LIB.collect_attack_threats(unit, _, out) end

---Estimates Dawnbreaker's movement speed during Starbreaker.
---
---Example `DANGEROUSES_LIB.fire_wreath_speed(unit, _, duration)`.
---Returned 195.5, while the real speed was about 218.
---Use the special value `movement_speed` of `dawnbreaker_fire_wreath` instead.
---@param unit userdata
---@param _ any
---@param duration? number
---@return number
function DANGEROUSES_LIB.fire_wreath_speed(unit, _, duration) end

---Lists the spells neutral creeps are casting, with caster, radius and release time.
---
---Example `DANGEROUSES_LIB:neutral_threats(_)`.
---Verified in game.
---Reported them 0.3 to 0.4 seconds before the hit.
---Did not report the Slam of a Thunder Lizard.
---@param _ any
---@return table
function DANGEROUSES_LIB.neutral_threats(_) end

---Predicts movement using heading, speed, and latency. Uses the current position when stationary or turning.
---
---Example `DANGEROUSES_LIB.predict_dodge_pos(npc)`.
---@param npc userdata Unit handle.
---@return Vector
function DANGEROUSES_LIB.predict_dodge_pos(npc) end

---Appears to predict where a jumping unit lands.
---
---Example `DANGEROUSES_LIB.predict_vertical_hop(...)`.
---Only the name was recovered.
---Raised an error in every call.
---@param ... any
---@return any
function DANGEROUSES_LIB.predict_vertical_hop(...) end

---Observed in the game, not documented yet.
---
---Example `DANGEROUSES_LIB.probe_impact(row)`.
---Returned the hero for a hero record and nil for any other table.
---@param row table
---@return any
function DANGEROUSES_LIB.probe_impact(row) end
