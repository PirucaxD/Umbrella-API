---@meta

---Tracks Roshan’s state, movement, health and time of death.
---@class Roshan
Roshan = {}

---Refreshes the cached state of Roshan.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `Roshan:_update_cache()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
function Roshan._update_cache(self) end

---Records recent health changes for damage estimates.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `Roshan:_update_damage_log()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
function Roshan._update_damage_log(self) end

---Recomputes Roshan's predicted position.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `Roshan:_update_predicted_position()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
function Roshan._update_predicted_position(self) end

---Reads Roshan's facing angle.
---
---**In-game check:** answers, gave `44.406`.
---
---Example `Roshan:get_angle()`.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_angle(self) end

---Identifies the current map region or pit.
---
---**In-game check:** answers, gave `0`: 5,934, `1`: 2,207.
---
---0 and 1 in the games.
---
---Example `Roshan:get_current_location()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_current_location(self) end

---Reads the recorded time of death.
---
---**In-game check:** answers, gave `-1`: 7,391, `3105.400`: 75, `2805.900`: 69, `2314.533`: 65, others 541.
---
----1 while he lives, then the time of his death.
---
---Example `Roshan:get_die_time()`.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_die_time(self) end

---Returns Roshan's entity when available.
---
---**In-game check:** answers, gave `nil`: 5,130, an object: 3,011.
---
---Example `Roshan:get_entity()`.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return userdata|nil
function Roshan.get_entity(self) end

---Reads the last known health value.
---
---**In-game check:** differs in some looks. Closest to `Entity.GetRoshanHealth` (7,372 of 8,141 looks, 7,372 of 8,141 telling).
---
---0 while Roshan is dead: it differs in as many looks as `Roshan:is_alive` said no. `Entity.GetRoshanHealth` went on with 12 to 12,110 in such looks, so this one is the safer number. It differed on seven days up to 28 December, and agreed in all 135 looks of the demo game since.
---
---Example `Roshan:get_hp()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_hp(self) end

---Returns Roshan's tracked or predicted location.
---
---**In-game check:** answers, gave `vec(-3328,256,129)`.
---
---Example `Roshan:get_position()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return Vector
function Roshan.get_position(self) end

---Estimates incoming damage per second from the health log.
---
---**In-game check:** answers, gave `0`: 8,067, `525`: 2, `604`: 1, `532.500`: 1, others 64.
---
---Example `Roshan:get_roshan_dps()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_roshan_dps(self) end

---Reads the tracked state of Roshan.
---
---**In-game check:** answers, gave `0`: 7,731, `1`: 353, `2`: 56, `3`: 1.
---
---0 at rest. 1 came as often as `is_moving` said yes in every game, and 2 about as often as `is_under_attack` did. 3 came in a single look, in a demo game.
---
---Example `Roshan:get_state()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_state(self) end

---Estimates the time until the next relocation.
---
---**In-game check:** answers, gave `745.800`.
---
---Example `Roshan:get_time_till_next_move()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_time_till_next_move(self) end

---Reads Roshan's turn rate.
---
---**In-game check:** answers, gave `1`.
---
---Example `Roshan:get_turn_rate()`.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return number
function Roshan.get_turn_rate(self) end

---Initializes tracking and registers the event handlers.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `Roshan:init()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
function Roshan.init(self) end

---Checks whether Roshan is believed to be alive.
---
---**In-game check:** answers, gave `true`: 7,391, `false`: 750.
---
---Example `Roshan:is_alive()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return boolean
function Roshan.is_alive(self) end

---Checks whether Roshan is moving.
---
---**In-game check:** answers, gave `false`: 7,788, `true`: 353.
---
---Example `Roshan:is_moving()`.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return boolean
function Roshan.is_moving(self) end

---Detects recent damage to Roshan.
---
---**In-game check:** answers, gave `false`: 8,083, `true`: 58.
---
---Example `Roshan:is_under_attack()`.
---Parameter names are inferred from a matching debug record.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return boolean
function Roshan.is_under_attack(self) end

---Checks whether Roshan is visible to the team.
---
---**In-game check:** answers, gave `false`: 7,942, `true`: 199.
---
---Example `Roshan:is_visible()`.
---@param self Roshan Receiver supplied automatically by the colon call syntax.
---@return boolean
function Roshan.is_visible(self) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan.SpawnInfo(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan._advance_route(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan._register_entity(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan._start_route(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan._update_attack_log(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan.get_drop(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function Roshan.get_max_hp(...) end
