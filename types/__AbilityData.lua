---@meta

---Local ability wrapper created by LIB_HEROES_DATA.init_ability. Calling the instance returns ref.
---@class __AbilityData
---@field ref userdata|nil Ability reference returned when the wrapper is called.
---@overload fun(): userdata|nil
local __AbilityData = {}

---Returns the underlying ability reference when the object is called as a function.
---
---**In-game check:** right: gives the ability itself, 8 of 8 times.
---
---Example `abilityData()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return userdata|nil
function __AbilityData.__call(self) end

---Checks Ability.CanBeCasted. When ignoring hidden status, tests Ability.IsCastable against the owner’s
---mana.
---
---**In-game check:** right: `Ability.CanBeExecuted`, and `Ability.IsCastable` with `ignore_hidden_check`, for all eight.
---
---Example `abilityData:can_be_casted(ignore_hidden_check)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param ignore_hidden_check boolean
---@return boolean
function __AbilityData.can_be_casted(self, ignore_hidden_check) end

---Issues a no-target cast for this ability.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:cast_notarget()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
function __AbilityData.cast_notarget(self) end

---Casts this ability at a world position.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:cast_position(pos)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param pos Vector
function __AbilityData.cast_position(self, pos) end

---Selects an entity or tree cast order and submits it on behalf of the owner.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:cast_target(target)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param target any
function __AbilityData.cast_target(self, target) end

---Subtracts the remaining cast point from its full duration to measure elapsed preparation time.
---
---**In-game check:** answers: 0 for all eight, read while nothing was cast.
---
---Example `abilityData:cast_time_timer()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.cast_time_timer(self) end

---Casts a vector ability using a position, direction and order settings.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:cast_vector(position, direction, queue, show_effects)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param direction Vector
---@param queue boolean Append to the order queue.
---@param show_effects any Show visual feedback for the order.
function __AbilityData.cast_vector(self, position, direction, queue, show_effects) end

---Specifies a vector direction and then issues a cast order for the target type.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:cast_vector_target(target, direction, queue, show_effects)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param target any
---@param direction Vector
---@param queue boolean Append to the order queue.
---@param show_effects any Show visual feedback for the order.
function __AbilityData.cast_vector_target(self, target, direction, queue, show_effects) end

---Returns the number of available charges.
---
---**In-game check:** right: `Ability.GetCurrentCharges` for all eight.
---
---Example `abilityData:charges()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.charges(self) end

---Loads the owner’s data and estimates damage through Ability.GetTrueDamage, optionally including
---Phylactery.
---
---**In-game check:** answers.
---
---A damage for one target. For Lion's Impale it gives a number where the documented `Ability.GetDamage` says 0.
---
---Example `abilityData:damage_true(target, include_phylactery)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param target any
---@param include_phylactery boolean
---@return number
function __AbilityData.damage_true(self, target, include_phylactery) end

---Returns the activation delay.
---
---**In-game check:** answers: 0 for all eight spells of the hero.
---
---Example `abilityData:delay()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.delay(self) end

---Reads the behavior bitmask on first use and caches it in behavior_.
---
---**In-game check:** right: `Ability.GetBehavior` for all eight.
---
---Example `abilityData:get_behavior()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return integer
function __AbilityData.get_behavior(self) end

---Checks whether any supplied behavior flag is set.
---
---**In-game check:** agrees so far, not proven: yes for all eight when it was handed their own behavior. No other flag was asked.
---
---Example `abilityData:has_behavior(behavior)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param behavior any
---@return boolean
function __AbilityData.has_behavior(self, behavior) end

---Checks whether the ability is in its cast preparation phase.
---
---**In-game check:** agrees so far, not proven: `Ability.IsInAbilityPhase`, which said no for all eight.
---
---Example `abilityData:in_phase()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __AbilityData.in_phase(self) end

---Stores the supplied ability reference in ref.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:init(ref)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param ref any
function __AbilityData.init(self, ref) end

---Checks whether the supplied mana is sufficient for the cast check.
---
---**In-game check:** right: `Ability.IsCastable` with the mana handed in, for all eight.
---
---Example `abilityData:is_castable(mana)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param mana number
---@return boolean
function __AbilityData.is_castable(self, mana) end

---Checks whether the ability is hidden.
---
---**In-game check:** agrees so far, not proven: `Ability.IsHidden`, which said no for all eight.
---
---Example `abilityData:is_hidden()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return boolean
function __AbilityData.is_hidden(self) end

---Reads GetAltCastState for alternate modes or GetToggleState for toggles. Otherwise returns no value.
---
---**In-game check:** agrees so far, not proven: `Ability.GetToggleState` and `Ability.GetAltCastState`, which said no for all eight.
---
---It answered nil for seven of the eight, where the documented calls say no.
---
---**Correction:** The declared return is `boolean`. It also answers nil.
---
---Example `abilityData:is_toggled()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return boolean|nil
function __AbilityData.is_toggled(self) end

---Returns the internal name from the underlying ability reference.
---
---**In-game check:** right: `Ability.GetName` for all eight spells of the hero.
---
---Example `abilityData:name()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return string
function __AbilityData.name(self) end

---Builds and caches a timer key by appending _timer to the ability name.
---
---**In-game check:** answers.
---
---The key of the timer in the `variables` table of `LIB_HEROES_DATA.get()`, for example `lion_impale_timer`.
---
---Example `abilityData:name_timer()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return string
function __AbilityData.name_timer(self) end

---Returns the ability owner.
---
---**In-game check:** right: `Ability.GetOwner` for all eight.
---
---Example `abilityData:owner()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return userdata|nil
function __AbilityData.owner(self) end

---Returns the adjusted cast point from Ability.GetTrueCastPoint.
---
---**In-game check:** right: `Ability.GetCastPoint` for all eight.
---
---Example `abilityData:point()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.point(self) end

---Computes remaining cast preparation time. Before casting starts, optionally adds input delay and latency.
---
---**In-game check:** answers.
---
---At rest it gave the documented cast point and a bit more, the same for all eight spells: 0.1 seconds on 22 December and 0.133 on the 27th. So the input delay is in it.
---
---Example `abilityData:point_left(include_cast_delay)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param include_cast_delay number
---@return number
function __AbilityData.point_left(self, include_cast_delay) end

---Gets area radii through Ability.GetAOERadius.
---
---**In-game check:** differs. Closest to `Ability.GetLevelSpecialValueFor` with the key `radius`.
---
---Right for 7 of 8. For Lion's Impale it gives 140, which is the width of the spell. The spell has no value named radius. Use instead: `Ability.GetLevelSpecialValueFor` with the key you mean.
---
---Example `abilityData:radius()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.radius(self) end

---Returns the engine cast range.
---
---**In-game check:** right: `Ability.GetCastRange` for all eight.
---
---Example `abilityData:range()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.range(self) end

---Returns the cast range adjusted for ability-specific rules.
---
---**In-game check:** right: `Ability.GetCastRange` for all eight. The hero had no cast range bonus, so a bonus is not tested.
---
---Example `abilityData:range_true()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.range_true(self) end

---Returns the time in seconds since the previous use.
---
---**In-game check:** agrees so far, not proven: `Ability.SecondsSinceLastUse`, which said -1 for all eight: none had been used yet.
---
---Example `abilityData:seconds_since_last_use()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.seconds_since_last_use(self) end

---Reads a named numeric parameter for a given level, defaulting to the current level.
---
---**In-game check:** right: `Ability.GetLevelSpecialValueFor` for all 18 values it was asked for.
---
---Example `abilityData:special_value(string_name, lvl)`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@param string_name string
---@param lvl? any
---@return number
function __AbilityData.special_value(self, string_name, lvl) end

---Resolves effect or projectile speed through Ability.GetSpeed.
---
---**In-game check:** differs. Closest to `Ability.GetLevelSpecialValueFor` with the key `speed` or `projectile_speed`.
---
---Right for 6 of 8. It gives 0 for two of the seasonal spells, whose data say 1500 and 1200. Use instead: `Ability.GetLevelSpecialValueFor` with the key you mean.
---
---Example `abilityData:speed()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return number
function __AbilityData.speed(self) end

---Issues a separate order for alternate cast mode. Uses Ability.Toggle for ordinary toggles.
---
---**In-game check:** not found in the game: we had an object of its class, but the name acts, so we did not look for it.
---
---Example `abilityData:toggle()`.
---@param self __AbilityData Receiver supplied automatically by the colon call syntax.
---@return any
function __AbilityData.toggle(self) end
