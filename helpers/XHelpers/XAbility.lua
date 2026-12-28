---@meta

---Extends ability queries with geometry, timing, special values and targeting rules.
---@class XHelpers.XAbility
---@field aoe_radiuses XHelpers.XAbility.aoe_radiuses
---@field aoe_target_types XHelpers.XAbility.aoe_target_types
---@field dispel_enemy_types XHelpers.XAbility.dispel_enemy_types
---@field fear_durations XHelpers.XAbility.fear_durations
---@field linear_projectile_lengths XHelpers.XAbility.linear_projectile_lengths
---@field linear_projectile_speeds XHelpers.XAbility.linear_projectile_speeds
---@field normalization XHelpers.XAbility.normalization
---@field on_attack_slow XHelpers.XAbility.on_attack_slow
---@field radiuses XHelpers.XAbility.radiuses
---@field root_durations XHelpers.XAbility.root_durations
---@field silence_durations XHelpers.XAbility.silence_durations
---@field start_widths XHelpers.XAbility.start_widths
---@field stun_durations XHelpers.XAbility.stun_durations
---@field taunt_durations XHelpers.XAbility.taunt_durations
---@field true_sight_radiuses XHelpers.XAbility.true_sight_radiuses
XHelpers.XAbility = {}

---Checks whether Invoker can prepare the hidden spell using Invoke.
---
---**In-game check:** answers, gave `false`: 31,410, `true`: 33.
---
---Example `XHelpers.XAbility:CanBeCrafted(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.CanBeCrafted(self, ability) end

---Checks whether a debuff-immune unit can be selected. PiercesBKB checks whether the effect applies.
---
---**In-game check:** answers, gave `true`: 31,381, `false`: 62.
---
---Example `XHelpers.XAbility:CanCastOnDebuffImmune(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.CanCastOnDebuffImmune(self, ability, ctx) end

---Chooses the cast mode from the target and ability behavior. Can first prepare a hidden Invoker spell.
---
---**In-game check:** right: the spell was cast after it.
---
---Example `XHelpers.XAbility:Cast(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param target? userdata|Vector Target of the operation.
---@param queue? boolean Append to the order queue.
---@param showeffects? boolean
---@param pushtocallback? boolean
---@param executefast? boolean
---@param forceminimap? boolean
---@param order_identifier? string
---@return any
function XHelpers.XAbility.Cast(self, ability, target, queue, showeffects, pushtocallback, executefast, forceminimap, order_identifier) end

---Prepares an Invoker spell with orbs and Invoke, then passes the result to the callback.
---
---**In-game check:** answers, gave a UUID as a text.
---
---Example `XHelpers.XAbility:Craft(ability, callback, context)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param callback function Callback function.
---@param context any
---@return any
function XHelpers.XAbility.Craft(self, ability, callback, context) end

---Checks whether status resistance is ignored when calculating disable duration.
---
---**In-game check:** answers, gave `false`: 30,867, `true`: 576.
---
---Example `XHelpers.XAbility:DisableIgnoresStatusResistance(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.DisableIgnoresStatusResistance(self, ability, ctx) end

---Passes the ability and owner indices to the Panorama HUD script when its panel is available.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XAbility:ExecuteAbility(ability, is_quickcast, caster)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param is_quickcast boolean
---@param caster userdata Unit that uses the ability.
function XHelpers.XAbility.ExecuteAbility(self, ability, is_quickcast, caster) end

---Resolves the area radius, falling back to the current level's aoe value.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `radius`, `true_sight_range`, `vision_range_tooltip` (2,605 of 2,663 looks, 2,605 of 2,663 telling).
---
---Right for most spells. For Ice Blast it gave not a number (NaN), for its release NaN or 300. Each comparison with NaN is false, so check `x == x` first. It said 0 for 284 spells and items that have a value with such a name. Use instead: `XHelpers.XAbility:GetRadius` first, then the key itself.
---
---Example `XHelpers.XAbility:GetAOERadius(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetAOERadius(self, ability, ctx) end

---Returns the bash duration, or zero when absent.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `bash_duration`, `duration`, `knockback_duration` (63 of 72 looks, 63 of 72 telling).
---
---For Spirit Breaker's Greater Bash it gives 0.5, which is how long the push takes (`knockback_duration`). The stun is longer, 0.9 to 1.5 seconds by level (`duration`): a Viper who was hit by one still had 1.1 to 1.37 seconds of it left. For Nether Strike, which sets off such a bash, it said 0.5 as well, and that is none of its own values. It said 0 for 2 spells and items that have a value with such a name. Use instead: for Greater Bash `Ability.GetLevelSpecialValueFor` with the key `duration`.
---
---Example `XHelpers.XAbility:GetBashDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetBashDuration(self, ability, ctx) end

---Calculates the time to restore one charge for the specified or current ability level.
---
---**In-game check:** right. Same as the special value `AbilityChargeRestoreTime` of the live spell (31,443 of 31,443 looks, 560 telling).
---
---Example `XHelpers.XAbility:GetChargeRestoreTime(ability, level)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param level? integer Level used for the lookup.
---@return number
function XHelpers.XAbility.GetChargeRestoreTime(self, ability, level) end

---Calculates the full cooldown for the owner and the specified or current level.
---
---**In-game check:** differs in some looks. Closest to the special value `AbilityCooldown` of the live spell (31,270 of 31,443 looks, 16,813 of 16,986 telling).
---
---The full cooldown with talents and items. It comes from the framework's copy of the game data, so it can be behind the game right after a patch: 9 against 30 for Bex's Engorge. It leaves out a cooldown that gets shorter with the hero's level: 24.5 against 12 for Monkey King's Mischief, and at level 30 it said 36 against 6 for Treant Protector's Nature's Guise, 200 against 50 for Marci's Special Delivery and 50.5 against 35.5 for Kunkka's Admiral's Rum. It also leaves out what a Scepter takes off: 50 against 20 for Lifestealer's Infest, 30 against 18 for Ursa's Enrage. It differed on six days up to 28 December, and agreed in all 362 looks of the demo game since, 215 of them telling.
---
---Example `XHelpers.XAbility:GetCooldownTime(ability, level)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param level? integer Level used for the lookup.
---@return number
function XHelpers.XAbility.GetCooldownTime(self, ability, level) end

---Returns the first positive disable duration, checking stun, bash and hex first.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `duration`, `stun_duration`, `silence_duration` (1,943 of 2,069 looks, 1,943 of 2,069 telling).
---
---The first hold it finds: stun, then bash, then hex and so on. As `GetStunDuration` it gives 0.1 s for Battery Assault, 0.033 s for Assassinate and 0.35 s for Zeus's Nimbus, which have no value to compare with. For Spirit Breaker's Greater Bash and Nether Strike it is the half second of the push and not the stun, see `GetBashDuration`.
---
---Example `XHelpers.XAbility:GetDisableDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetDisableDuration(self, ability, ctx) end

---Returns adjusted and base disable durations in that order. Accounts for impact conditions and status
---resistance.
---
---**In-game check:** differs in some looks. Closest to the base time times 1 minus the modifier property STATUS_RESISTANCE / 100 (1,365 of 1,407 looks, 1,365 of 1,407 telling).
---
---The first result is the time on that target, the second the base time. The first is the second times what `XNPC:GetDebuffDurationMultiplier` says, so the bonus of the caster counts too. The probe only held it against the resistance of the target, and that is where the looks of 26 December come from that differ, as far as they were written out: a Lion with the 20 percent of his To Hell and Back got 1.92 for an Impale of 1.6 seconds, 2.28 for one of 1.9 and 2.4 for a Hex of 2. Before that day the target had a resistance in 14 of the looks that could tell. In 13 of them the time was cut by it, in one it was the base time. Perhaps that spell can not be shortened, which is a guess. It differed on five days up to 28 December, and agreed in all 143 looks since.
---
---Example `XHelpers.XAbility:GetDisableDurationToTarget(ability, target, base_time, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param target any
---@param base_time? number
---@param ctx? table Context supplied by the caller.
---@return number
---@return number
function XHelpers.XAbility.GetDisableDurationToTarget(self, ability, target, base_time, ctx) end

---Resolves cast range including owner bonuses and ability-specific rules.
---
---**In-game check:** right. Same as `Ability.GetCastRange` (31,443 of 31,443 looks, 13,280 telling).
---
---The plain cast range. When the hero had a cast range bonus, the bonus was never in it.
---
---**Correction:** The text says that bonuses of the owner are included. The number was the plain `Ability.GetCastRange` also with a bonus on the hero.
---
---Example `XHelpers.XAbility:GetEffectiveCastRange(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetEffectiveCastRange(self, ability, ctx) end

---Returns the remaining cooldown. For hidden Invoker spells, takes the longer of the spell and Invoke
---cooldowns.
---
---**In-game check:** right with a limit. Same as `Ability.GetCooldown` (31,435 of 31,443 looks, 3,770 telling).
---
---The time left until you can cast the spell. For a spell of Invoker that is not invoked the cooldown of Invoke counts too: 6.3 for a Cold Snap and a Ghost Walk that were ready themselves. The looks that differ are of that kind, as far as they were written out. It differed only in the two matches of 26 December, and agreed in all 11,439 looks since, 1,348 of them telling.
---
---Example `XHelpers.XAbility:GetEffectiveCooldown(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return number
function XHelpers.XAbility.GetEffectiveCooldown(self, ability) end

---Returns the width at the end of the path, defaulting to the starting width.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `width`, `radius`, `arrow_width` (961 of 961 looks, 961 telling).
---
---Right when it answers. It said 0 for 16 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetEndWidth(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetEndWidth(self, ability, ctx) end

---Returns the type of dispel applied to enemies, if specified.
---
---**In-game check:** answers, gave `nil`: 31,318, `"basic"`: 125.
---
---`"basic"` or nil in the games.
---
---Example `XHelpers.XAbility:GetEnemyDispelType(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return string|nil
function XHelpers.XAbility.GetEnemyDispelType(self, ability, ctx) end

---Returns fear duration, or zero when absent.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `fear_duration_min`, `destination_status_duration`, `AbilityChannelTime` (136 of 136 looks, 136 telling).
---
---Right when it answers. It counts more than fear: the hold of Ringmaster's Wheel of Wonder (`wheel_stun`) and the pull of Void Spirit's Aether Remnant (`pull_duration`) have a number too. It said 0 for 2 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetFearDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetFearDuration(self, ability, ctx) end

---Returns hex duration, or zero when absent.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `duration`, `sheep_duration` (176 of 176 looks, 176 telling).
---
---Right for the Hex of Lion and of Shadow Shaman and for the Scythe of Vyse. It said 0 for 2 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetHexDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetHexDuration(self, ability, ctx) end

---Resolves immunity interactions, falling back to Ability.GetImmunityType.
---
---**In-game check:** right with a limit. Same as `Ability.GetImmunityType` (31,438 of 31,443 looks, 10,419 of 10,424 telling).
---
---A number of `Enum.ImmunityTypes`. It knows of talents, which the documented call does not: once Skywrath Mage had learned the one that lets his Arcane Bolt pierce debuff immunity, it said 3 where `Ability.GetImmunityType` stayed at 4. It differed only in two of the six matches of 23 December, and agreed in all 19,056 looks since, 6,275 of them telling.
---
---Example `XHelpers.XAbility:GetImmunityType(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return number
function XHelpers.XAbility.GetImmunityType(self, ability) end

---Returns the delay before the effect triggers, or zero if unspecified.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `delay`, `path_delay`, `windup_time` (188 of 221 looks, 188 of 221 telling).
---
---Right when it answers. The 26 looks that differ are all Ancient Apparition's Cold Feet, for which it says 4: the seconds until it freezes, a number that no value of the spell holds. It said 0 for 53 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetImpactDelay(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetImpactDelay(self, ability, ctx) end

---Returns linear projectile acceleration, defaulting to zero.
---
---**In-game check:** agrees so far, not proven. Same as a value of the spell itself.
---
---It said 0 for 14 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetLinearProjectileAcceleration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetLinearProjectileAcceleration(self, ability, ctx) end

---Returns the distance a linear projectile travels.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `AbilityCastRange`, `arrow_range`, `range` (557 of 994 looks, 557 of 994 telling).
---
---It counts what the projectile really flies: 925 for Lion's Impale, which is the cast range of 650 plus 275 from the spell's length buffer, and the cast range itself for Hookshot, for Jakiro's Ice Path (1,100), for Spectre's Spectral Dagger (1,800), for Ringmaster's Impalement Arts (2,400) and for Weaver's Swarm (3,000). So it equals no single value of the spell, which is why the table says that it differs. -1 for Ice Blast.
---
---Example `XHelpers.XAbility:GetLinearProjectileLength(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetLinearProjectileLength(self, ability, ctx) end

---Returns linear projectile speed, defaulting to zero.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `speed`, `projectile_speed`, `arrow_speed` (1,333 of 1,444 looks, 1,333 of 1,444 telling).
---
---Right for all spells but three, where its number is no value of the spell: 750 for the release of Ice Blast, 1200 for Wild Axes and 2500 for Concussive Grenade. It said 0 for 63 spells and items that have a value with such a name. Use instead: `Ability.GetLevelSpecialValueFor` with the key, when it says 0.
---
---Example `XHelpers.XAbility:GetLinearProjectileSpeed(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetLinearProjectileSpeed(self, ability, ctx) end

---Determines maximum cast range and adds the range bonus unless already included.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `max_distance` (11 of 11 looks, 11 telling).
---
---0 for every spell in the games but one: 2,000 for Primal Beast's Onslaught, which is how far he charges at most (`max_distance`). It is not the cast range. It said 0 for 4 spells and items that have a value with such a name. Use instead: `XHelpers.XAbility:GetEffectiveCastRange` or `Ability.GetCastRange`.
---
---**Correction:** The name and the text read as if it were the cast range. It was 0 for every live spell but one, and there it was the length of a charge.
---
---Example `XHelpers.XAbility:GetMaxCastRange(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetMaxCastRange(self, ability, ctx) end

---Returns the minimum cast distance, or zero without a restriction.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `min_range`, `min_blink_range` (79 of 79 looks, 79 telling).
---
---Right when it answers. It said 0 for 3 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetMinCastRange(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetMinCastRange(self, ability, ctx) end

---Returns the duration of item-use suppression (mute), defaulting to zero.
---
---**In-game check:** agrees so far, not proven. Same as a value of the spell itself.
---
---It said 0 for `item_nullifier`, which has such a value (`mute_duration`).
---
---Example `XHelpers.XAbility:GetMuteDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetMuteDuration(self, ability, ctx) end

---Finds potential targets using a normalized cast order's geometry and filters.
---
---**In-game check:** answers, gave a table with `cast_type`, `ctx`, `linear_projectiles`, `positions`, `target_flags`, `target_team`, `target_types`, `targets` and more.
---
---It read `ability`, `order` and `npc` from `order`, and read `position`, `radius`, `linear_projectile`, `linear_projectile_start_width`, `linear_projectile_end_width`, `linear_projectile_speed`, `linear_projectile_length`, `linear_projectile_destroys_on_hit`, `target_team`, `target_types`, `target_flags`, `target` and more from `ctx` and wrote `origin` into it.
---
---Example `XHelpers.XAbility:GetNormalizedOrderTargets(order, last_seen, filter, unique, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@param last_seen any
---@param filter any
---@param unique boolean
---@param ctx table Context supplied by the caller.
---@return table
function XHelpers.XAbility.GetNormalizedOrderTargets(self, order, last_seen, filter, unique, ctx) end

---Returns the absolute magnitude of the on-hit slow.
---
---**In-game check:** agrees so far, not proven. Same as a value of the spell itself, mostly `curse_slow`, `slow` (59 of 59 looks, 59 telling).
---
---Example `XHelpers.XAbility:GetOnAttackSlow(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetOnAttackSlow(self, ability, ctx) end

---Returns how long the on-hit slow lasts.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `duration`, `curse_duration`, `cold_duration` (151 of 151 looks, 151 telling).
---
---It has a number for few spells only. Each of them equals a value of the spell, and all but one a value whose name fits.
---
---Example `XHelpers.XAbility:GetOnAttackSlowDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetOnAttackSlowDuration(self, ability, ctx) end

---Estimates travel time to a point using cast range and the owner's hull size.
---
---**In-game check:** answers, gave `nil`: 29,999, `-0.004`: 101, `0.807`: 97, `-0.005`: 57, others 1,067.
---
---Example `XHelpers.XAbility:GetProjectileHitPositionTime(ability, position, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param position Vector Position in the coordinate space used by this method.
---@param ctx? table Context supplied by the caller.
---@return number|nil
function XHelpers.XAbility.GetProjectileHitPositionTime(self, ability, position, ctx) end

---Estimates travel time to a unit using distance, cast range and both units' hull sizes.
---
---**In-game check:** answers, gave `nil`: 29,071, `-0.044`: 151, `-0.009`: 107, `0.796`: 84, others 1,860.
---
---Example `XHelpers.XAbility:GetProjectileHitTargetTime(ability, target, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param target any
---@param ctx? table Context supplied by the caller.
---@return number|nil
function XHelpers.XAbility.GetProjectileHitTargetTime(self, ability, target, ctx) end

---Resolves the effect radius, falling back to the current level's radius value.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `radius`, `aura_radius`, `application_radius` (4,180 of 4,279 looks, 4,180 of 4,279 telling).
---
---Right when it answers. Two answers are the radius of another spell: 400 for `templar_assassin_trap`, from the trap that this spell sets off (`trap_radius` of `templar_assassin_psionic_trap`), and 600 for `life_stealer_consume`, from Infest. -1 came for Thundergod's Wrath and for Spectre's Haunt, which reach the whole map. 0 does not mean that a spell has no radius. It said 0 for 188 spells and items that have a value with such a name. Use instead: `Ability.GetLevelSpecialValueFor` with the key, when it says 0.
---
---Example `XHelpers.XAbility:GetRadius(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetRadius(self, ability, ctx) end

---Returns root duration, defaulting to zero.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `duration`, `ensnare_duration`, `minimum_purge_duration` (69 of 69 looks, 69 telling).
---
---Right when it answers. It said 0 for 4 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetRootDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetRootDuration(self, ability, ctx) end

---Returns silence duration, defaulting to zero.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `silence_duration`, `latch_duration`, `duration` (279 of 317 looks, 279 of 317 telling).
---
---Not a number (NaN) for `templar_assassin_trap` and `templar_assassin_trap_teleport`, as `RGetSilenceDuration` by name. Each comparison with it is false, so check `x == x` first. Right for the other spells when it answers. It said 0 for 3 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetSilenceDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetSilenceDuration(self, ability, ctx) end

---Returns the starting width of the effect, defaulting to zero.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `width`, `radius`, `arrow_width` (961 of 961 looks, 961 telling).
---
---Right when it answers. It said 0 for 16 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetStartWidth(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetStartWidth(self, ability, ctx) end

---Returns stun duration under the supplied conditions, or zero if absent.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `stun_duration`, `duration`, `AbilityChannelTime` (1,163 of 1,262 looks, 1,163 of 1,262 telling).
---
---Right when it answers, with three exceptions that are no fault: 0.1 s for Battery Assault, 0.033 s for Assassinate and 0.35 s for Zeus's Nimbus, whose data hold no such value to compare with. It said 0 for 22 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetStunDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetStunDuration(self, ability, ctx) end

---Returns the duration of the forced attack caused by taunt.
---
---**In-game check:** agrees so far, not proven. Same as a value of the spell itself, mostly `duration` (82 of 82 looks, 82 telling).
---
---Example `XHelpers.XAbility:GetTauntDuration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetTauntDuration(self, ability, ctx) end

---Estimates how long the owner needs to move into cast range using path and movement speed.
---
---**In-game check:** answers, gave `0`: 1,473, `0.100`: 446, `0.067`: 437, `0.133`: 278, others 1,322.
---
---Asked in demo games only, with the place of our own hero as the target, so most of these numbers are probably a turn and no walk. Since 24 December they come in whole ticks of 1/30 second, up to four of them, which they did not before. A few longer ones, such as 0.213, 0.525 and 0.907, do not, and we guess that those have a walk in them. When it finds no way it raises an error inside the library, `attempt to get length of a nil value (local 'shortest_path')`, 245 times in the last demo game of 28 December.
---
---Example `XHelpers.XAbility:GetTimeToMove(ability, position, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param position Vector Position in the coordinate space used by this method.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetTimeToMove(self, ability, position, ctx) end

---Returns tracking projectile acceleration, defaulting to zero.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `acceleration` (1 of 1 looks, 1 telling).
---
---The one number it gave is 15 for Gyrocopter's Homing Missile, the spell's own `acceleration`. It said 0 for 14 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetTrackingProjectileAcceleration(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetTrackingProjectileAcceleration(self, ability, ctx) end

---Returns tracking projectile speed, defaulting to zero.
---
---**In-game check:** differs in some looks. Closest to a value of the spell itself, mostly `projectile_speed`, `wraith_speed_base`, `speed` (920 of 976 looks, 920 of 976 telling).
---
---Right for the spells it knows, but it gives a number of its own for Death Seeker, Gungir and Rod of Atos. It said 0 for 68 spells and items that have a value with such a name.
---
---Example `XHelpers.XAbility:GetTrackingProjectileSpeed(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetTrackingProjectileSpeed(self, ability, ctx) end

---Determines the radius in which True Sight reveals invisible objects.
---
---**In-game check:** right with a limit. Same as a value of the spell itself, mostly `true_sight_range`, `radius`, `sight_radius_day` (373 of 373 looks, 373 telling).
---
---Right when it answers. It said 0 for `item_ward_dispenser`, which has such a value (`true_sight_range`).
---
---Example `XHelpers.XAbility:GetTrueSightRadius(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.GetTrueSightRadius(self, ability, ctx) end

---Returns the saved vector-targeting order, optionally requiring a matching ability.
---
---**In-game check:** answers, gave `nil`.
---
---Example `XHelpers.XAbility:GetVectorTargetOrder(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return any
function XHelpers.XAbility.GetVectorTargetOrder(self, ability) end

---Returns the saved vector-target position or Vector() when no matching order exists.
---
---**In-game check:** answers, gave `vec0`.
---
---Example `XHelpers.XAbility:GetVectorTargetPosition(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return any
function XHelpers.XAbility.GetVectorTargetPosition(self, ability) end

---Infers area target flags from ability properties and special rules.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetTargetFlags` (31,368 of 31,443 looks, 3,907 telling).
---
---Where the game says 0, it guesses. That is its job: 16 for Skywrath Mage's Concussive Shot, so debuff immune enemies too, 8192 for Thundergod's Wrath and for Spectre's Haunt, so no illusions, and 131072 for Roshan's Banner, so no creep that counts as a hero. Where the game says something it said the same every time.
---
---Example `XHelpers.XAbility:GuessAOETargetFlags(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return number
function XHelpers.XAbility.GuessAOETargetFlags(self, ability) end

---Infers affected teams from ability rules, target settings and immunity interactions.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetTargetTeam` (11,656 of 31,443 looks, 11,656 of 11,806 telling).
---
---Where the game says 0, it guesses. That is its job. Now and then the documented call did say something and it said something else. The one spell that was written out is Grimstroke's Ink Swell (`grimstroke_spirit_walk`), 2 against 1.
---
---Example `XHelpers.XAbility:GuessAOETargetTeam(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return number
function XHelpers.XAbility.GuessAOETargetTeam(self, ability) end

---Infers affected unit types, defaulting to heroes and basic units.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetTargetType` (11,857 of 31,443 looks, 11,857 of 11,912 telling).
---
---Where the game says 0, it guesses. That is its job. Where the game says something it says the same, but for 25 looks in the matches of Sniper and Grimstroke, for example 1 against 19 for Grimstroke's Ink Swell (`grimstroke_spirit_walk`).
---
---Example `XHelpers.XAbility:GuessAOETargetTypes(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return number
function XHelpers.XAbility.GuessAOETargetTypes(self, ability) end

---Checks IGNORE_SILENCE for spells or IGNORE_MUTED for items.
---
---**In-game check:** answers, gave `false`: 29,340, `true`: 2,103.
---
---Example `XHelpers.XAbility:IgnoresSilence(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.IgnoresSilence(self, ability) end

---Checks IGNORE_PSEUDO_QUEUE as a proxy for casting while stunned.
---
---**In-game check:** answers, gave `false`: 31,271, `true`: 172.
---
---Example `XHelpers.XAbility:IgnoresStun(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.IgnoresStun(self, ability) end

---Treats non-ultimate abilities as eligible for Chakra Magic cooldown reduction.
---
---**In-game check:** right. Same as a spell that is no ultimate (`Ability.IsUltimate`) (13,710 of 13,710 looks, 11,210 telling).
---
---Every spell but an ultimate is a yes.
---
---Example `XHelpers.XAbility:IsChakraMagicCooldownReducable(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.IsChakraMagicCooldownReducable(self, ability) end

---Checks whether double-tapping converts a target selection into a position cast.
---
---**In-game check:** answers, gave `false`: 31,442, `true`: 1.
---
---Example `XHelpers.XAbility:IsDoubleTapTargetToPosition(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.IsDoubleTapTargetToPosition(self, ability, ctx) end

---Checks whether Morphling can copy the ability, accounting for items, ultimates and special cases.
---
---**In-game check:** answers, gave `true`: 6, `false`: 2.
---
---Example `XHelpers.XAbility:IsMorphable(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.IsMorphable(self, ability, ctx) end

---Checks whether the ability permits a cooldown reset.
---
---**In-game check:** answers, gave `true`: 31,309, `false`: 134.
---
---Example `XHelpers.XAbility:IsRefreshable(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.IsRefreshable(self, ability, ctx) end

---Checks Rubick's spell-steal eligibility, excluding items, talents and innate abilities.
---
---**In-game check:** answers, gave `false`: 17,958, `true`: 13,485.
---
---Example `XHelpers.XAbility:IsStealable(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.IsStealable(self, ability, ctx) end

---Identifies talents by the ABILITY_TYPE_ATTRIBUTES ability type.
---
---**In-game check:** right. Same as `Ability.IsAttributes` (44,454 of 44,454 looks, 10,539 telling).
---
---`Ability.IsAttributes` is the documented twin.
---
---Example `XHelpers.XAbility:IsTalent(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.IsTalent(self, ability) end

---Checks whether a linear projectile disappears on impact.
---
---**In-game check:** answers, gave `false`: 31,158, `true`: 285.
---
---Example `XHelpers.XAbility:LinearProjectileDestroyesOnHit(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.LinearProjectileDestroyesOnHit(self, ability, ctx) end

---Normalizes cast targets and effect geometry using ability-specific callbacks when present.
---
---**In-game check:** answers, gave a table with `cast_type`, `ctx`, `linear_projectiles`, `positions`, `target`, `target_flags`, `target_team`, `target_types` for `lion_impale`.
---
---It read `ability`, `order`, `npc`, `position` and `target` from `order`, and read `position`, `radius`, `linear_projectile`, `linear_projectile_start_width`, `linear_projectile_end_width`, `linear_projectile_speed`, `linear_projectile_length`, `linear_projectile_destroys_on_hit`, `target_team`, `target_types`, `target_flags`, `target` and more from `ctx` and wrote `origin` into it.
---
---Example `XHelpers.XAbility:NormalizeCastOrder(order, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@param ctx table Context supplied by the caller.
---@return table
function XHelpers.XAbility.NormalizeCastOrder(self, order, ctx) end

---Checks whether the effect pierces Black King Bar for the selected team.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetImmunityType` says that it pierces for enemies (31,183 of 31,443 looks, 2,698 telling).
---
---Its misses are a yes for Hand of Midas, Orb of Frost, Orb of Corrosion, Abyssal Blade, Skywrath Mage's Concussive Shot, Lifestealer's Infest, Jakiro's Liquid Fire and Undying's Bite, as far as they were written out.
---
---Example `XHelpers.XAbility:PiercesBKB(ability, team_type)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param team_type? integer Team relation filter.
---@return boolean
function XHelpers.XAbility.PiercesBKB(self, ability, team_type) end

---Checks by name and level whether the ability can target a debuff-immune unit.
---
---**In-game check:** answers, for 851 spells and items: `true`: 850, `false`: 1.
---
---Example `XHelpers.XAbility:RCanCastOnDebuffImmune(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RCanCastOnDebuffImmune(self, ability_name, level, ctx) end

---Matches a TargetTeam mask to a team relation. CUSTOM always passes.
---
---**In-game check:** right: yes for the enemy mask and the enemy team, the friendly mask and the own team, the mask for both and the enemy team, and for the custom mask. No for the enemy mask and the own team.
---
---Example `XHelpers.XAbility:RCanTargetTeamType(target_team, team_type)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param target_team any
---@param team_type integer Team relation filter.
---@return boolean
function XHelpers.XAbility.RCanTargetTeamType(self, target_team, team_type) end

---Checks the ability and invisibility source names to determine whether casting breaks invisibility.
---
---**In-game check:** answers, gave `true`: 26,531, `false`: 112.
---
---It said yes for every spell and item but for some in the three matches with an Invoker, and there in two to five looks of a hundred. Which of his spells was not written down. We guess his orbs and Invoke, which he can cast without ending his Ghost Walk. It does not go by the flag of the game files: Armlet and Radiance have IGNORE_INVISIBLE there and got a yes.
---
---Example `XHelpers.XAbility:RCastBreaksInvisibility(ability_name, source, source_ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param source any
---@param source_ability_name string
---@return boolean
function XHelpers.XAbility.RCastBreaksInvisibility(self, ability_name, source, source_ability_name) end

---Checks by name and level whether the disable ignores status resistance.
---
---**In-game check:** answers, for 851 spells and items: `false`: 826, `true`: 25.
---
---Example `XHelpers.XAbility:RDisableIgnoresStatusResistance(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RDisableIgnoresStatusResistance(self, ability_name, level, ctx) end

---Builds a cast-mode mask from ability rules and AbilityBehavior flags.
---
---**In-game check:** answers, for 851 spells and items: `8`: 207, `2`: 182, `4`: 113, `48`: 67, others 282.
---
---A number built from flags.
---
---Example `XHelpers.XAbility:RGetAbilityCastType(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return number
function XHelpers.XAbility.RGetAbilityCastType(self, ability_name) end

---Looks up the area radius by name and level, falling back to aoe in ability data.
---
---**In-game check:** answers, for 851 spells and items: a number for 116, 0 for the others.
---
---Example `XHelpers.XAbility:RGetAOERadius(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetAOERadius(self, ability_name, level, ctx) end

---Returns the conditions needed to calculate the area radius.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 718, a table: 133.
---
---A list of talent or upgrade names, for example `special_bonus_scepter`.
---
---Example `XHelpers.XAbility:RGetAOERadiusRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetAOERadiusRequirements(self, ability_name) end

---Calculates bash duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 5, 0 for the others.
---
---Example `XHelpers.XAbility:RGetBashDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetBashDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting bash duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 845, a table: 6.
---
---Example `XHelpers.XAbility:RGetBashRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetBashRequirements(self, ability_name) end

---Reads charge restoration time from KeyValues with owner upgrades, facet and talents when available.
---
---**In-game check:** right. Same as the special value `AbilityChargeRestoreTime` of the live spell (31,443 of 31,443 looks, 560 telling).
---
---Example `XHelpers.XAbility:RGetChargeRestoreTime(ability_name, caster, level)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param caster userdata Unit that uses the ability.
---@param level integer Level used for the lookup.
---@return number
function XHelpers.XAbility.RGetChargeRestoreTime(self, ability_name, caster, level) end

---Reads the full cooldown from KeyValues for the level and available owner upgrades.
---
---**In-game check:** differs in some looks. Closest to the special value `AbilityCooldown` of the live spell (31,267 of 31,443 looks, 16,810 of 16,986 telling).
---
---As `GetCooldownTime`, asked by name. It differed on six days up to 28 December, and agreed in all 362 looks of the demo game since, 215 of them telling.
---
---Example `XHelpers.XAbility:RGetCooldownTime(ability_name, caster, level)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param caster userdata Unit that uses the ability.
---@param level integer Level used for the lookup.
---@return number
function XHelpers.XAbility.RGetCooldownTime(self, ability_name, caster, level) end

---Returns the first positive disable duration found for this ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 125, 0 for the others.
---
---Example `XHelpers.XAbility:RGetDisableDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetDisableDuration(self, ability_name, level, ctx) end

---Returns the first available set of requirements among supported disable types.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 706, a table: 145.
---
---Example `XHelpers.XAbility:RGetDisableRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetDisableRequirements(self, ability_name) end

---Looks up the final width by name and level, falling back to the starting width.
---
---**In-game check:** answers, for 851 spells and items: a number for 57, 0 for the others.
---
---Example `XHelpers.XAbility:RGetEndWidth(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetEndWidth(self, ability_name, level, ctx) end

---Looks up the enemy dispel type by name, level and conditions.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 843, `"basic"`: 8.
---
---Example `XHelpers.XAbility:RGetEnemyDispelType(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return string|nil
function XHelpers.XAbility.RGetEnemyDispelType(self, ability_name, level, ctx) end

---Calculates fear duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 8, 0 for the others.
---
---Not a number (NaN) for `ringmaster_tame_the_beasts`, in every log. Each comparison with it is false, so check `x == x` first.
---
---Example `XHelpers.XAbility:RGetFearDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetFearDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting fear duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 840, a table: 11.
---
---Example `XHelpers.XAbility:RGetFearRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetFearRequirements(self, ability_name) end

---Calculates hex duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 2, 0 for the others.
---
---Example `XHelpers.XAbility:RGetHexDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetHexDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting hex duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 848, a table: 3.
---
---Example `XHelpers.XAbility:RGetHexRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetHexRequirements(self, ability_name) end

---Looks up the immunity interaction type using the ability name and KeyValues.
---
---**In-game check:** right. Same as `Ability.GetImmunityType` (31,443 of 31,443 looks, 10,424 telling).
---
---A number of `Enum.ImmunityTypes`. By name it can not know what a hero has learned, see `GetImmunityType`.
---
---Example `XHelpers.XAbility:RGetImmunityType(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetImmunityType(self, ability_name, level, ctx) end

---Resolves the delay between cast and impact by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 23, 0 for the others.
---
---Example `XHelpers.XAbility:RGetImpactDelay(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetImpactDelay(self, ability_name, level, ctx) end

---Looks up linear projectile acceleration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: `0`.
---
---Example `XHelpers.XAbility:RGetLinearProjectileAcceleration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetLinearProjectileAcceleration(self, ability_name, level, ctx) end

---Resolves maximum linear projectile travel distance by name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 47, 0 for the others.
---
---Example `XHelpers.XAbility:RGetLinearProjectileLength(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetLinearProjectileLength(self, ability_name, level, ctx) end

---Looks up linear projectile speed by name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 83, 0 for the others.
---
---Example `XHelpers.XAbility:RGetLinearProjectileSpeed(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetLinearProjectileSpeed(self, ability_name, level, ctx) end

---Calculates maximum cast range from name, level and range bonus.
---
---**In-game check:** answers, for 851 spells and items: a number for 2, 0 for the others.
---
---0 for 849 of 851 spells and items asked by name. It is not the cast range. Use instead: `Ability.GetCastRange` for a live spell.
---
---Example `XHelpers.XAbility:RGetMaxCastRange(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetMaxCastRange(self, ability_name, level, ctx) end

---Looks up minimum cast distance by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 6, 0 for the others.
---
---Example `XHelpers.XAbility:RGetMinCastRange(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetMinCastRange(self, ability_name, level, ctx) end

---Calculates mute duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 1, 0 for the others.
---
---Example `XHelpers.XAbility:RGetMuteDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetMuteDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting mute duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 849, a table: 2.
---
---Example `XHelpers.XAbility:RGetMuteRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetMuteRequirements(self, ability_name) end

---Returns the absolute magnitude of the on-hit slow by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 2, 0 for the others.
---
---Example `XHelpers.XAbility:RGetOnAttackSlow(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetOnAttackSlow(self, ability_name, level, ctx) end

---Calculates on-hit slow duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 2, 0 for the others.
---
---Example `XHelpers.XAbility:RGetOnAttackSlowDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetOnAttackSlowDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting on-hit slow duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 849, a table: 2.
---
---Example `XHelpers.XAbility:RGetOnAttackSlowDurationsRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetOnAttackSlowDurationsRequirements(self, ability_name) end

---Returns the conditions affecting on-hit slow magnitude.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 849, a table: 2.
---
---Example `XHelpers.XAbility:RGetOnAttackSlowRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetOnAttackSlowRequirements(self, ability_name) end

---Looks up the radius by name and level, falling back to radius in ability data.
---
---**In-game check:** answers, for 851 spells and items: a number for 241, 0 for the others.
---
---Example `XHelpers.XAbility:RGetRadius(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetRadius(self, ability_name, level, ctx) end

---Looks up the requirements for a named ability special value.
---
---**In-game check:** answers, gave `{ "special_bonus_scepter" }`.
---
---Example `XHelpers.XAbility:RGetRequirementsForSpecial(table_name, ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param table_name string
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetRequirementsForSpecial(self, table_name, ability_name) end

---Calculates root duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 12, 0 for the others.
---
---Example `XHelpers.XAbility:RGetRootDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetRootDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting root duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 836, a table: 15.
---
---Example `XHelpers.XAbility:RGetRootRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetRootRequirements(self, ability_name) end

---Calculates silence duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 18, 0 for the others.
---
---Not a number (NaN) for `templar_assassin_trap` and `templar_assassin_trap_teleport`, in every log. Each comparison with it is false, so check `x == x` first.
---
---Example `XHelpers.XAbility:RGetSilenceDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetSilenceDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting silence duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 830, a table: 21.
---
---Example `XHelpers.XAbility:RGetSilenceRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetSilenceRequirements(self, ability_name) end

---Looks up the modifier that links accumulated stacks to the ability cooldown.
---
---**In-game check:** answers, for 851 spells and items: `nil`.
---
---Example `XHelpers.XAbility:RGetStackCooldownModifier(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return any
function XHelpers.XAbility.RGetStackCooldownModifier(self, ability_name) end

---Determines starting width by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 57, 0 for the others.
---
---Example `XHelpers.XAbility:RGetStartWidth(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetStartWidth(self, ability_name, level, ctx) end

---Calculates stun duration by name, level and additional conditions.
---
---**In-game check:** answers, for 851 spells and items: a number for 82, 0 for the others.
---
---Not a number (NaN) for `morphling_adaptive_strike_agi`, in every log. Each comparison with it is false, so check `x == x` first. For Night Stalker's Void it was 0.1 before the horn of three matches and 0 in a demo game: `RGetStunRequirements` names the night for it.
---
---Example `XHelpers.XAbility:RGetStunDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetStunDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting stun duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 765, a table: 86.
---
---Example `XHelpers.XAbility:RGetStunRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetStunRequirements(self, ability_name) end

---Calculates taunt duration by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 4, 0 for the others.
---
---Example `XHelpers.XAbility:RGetTauntDuration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetTauntDuration(self, ability_name, level, ctx) end

---Returns the conditions affecting taunt duration.
---
---**In-game check:** answers, for 851 spells and items: `nil`: 846, a table: 5.
---
---Example `XHelpers.XAbility:RGetTauntRequirements(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|nil
function XHelpers.XAbility.RGetTauntRequirements(self, ability_name) end

---Looks up tracking projectile acceleration by name and level.
---
---**In-game check:** answers, for 851 spells and items: `0`: 850, `15`: 1.
---
---Example `XHelpers.XAbility:RGetTrackingProjectileAcceleration(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetTrackingProjectileAcceleration(self, ability_name, level, ctx) end

---Looks up tracking projectile speed by name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 58, 0 for the others.
---
---Example `XHelpers.XAbility:RGetTrackingProjectileSpeed(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetTrackingProjectileSpeed(self, ability_name, level, ctx) end

---Determines True Sight radius by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: a number for 2, 0 for the others.
---
---Example `XHelpers.XAbility:RGetTrueSightRadius(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RGetTrueSightRadius(self, ability_name, level, ctx) end

---Infers area target flags from the named ability's data.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetTargetFlags` (26,568 of 26,643 looks, 3,312 telling).
---
---As `GuessAOETargetFlags`, asked by name. Where the game says 0, it guesses. That is its job.
---
---Example `XHelpers.XAbility:RGuessAOETargetFlags(ability_name, kv)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param kv? any
---@return number
function XHelpers.XAbility.RGuessAOETargetFlags(self, ability_name, kv) end

---Infers affected teams from the named ability's data.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetTargetTeam` (9,742 of 26,643 looks, 9,742 of 9,880 telling).
---
---As `GuessAOETargetTeam`, asked by name. Where the game says 0, it guesses. That is its job.
---
---Example `XHelpers.XAbility:RGuessAOETargetTeam(ability_name, kv)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param kv? any
---@return number
function XHelpers.XAbility.RGuessAOETargetTeam(self, ability_name, kv) end

---Infers the unit type mask for the named ability's area of effect.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetTargetType` (9,951 of 26,643 looks, 9,951 of 10,006 telling).
---
---As `GuessAOETargetTypes`, asked by name. Where the game says 0, it guesses. That is its job.
---
---Example `XHelpers.XAbility:RGuessAOETargetTypes(ability_name, kv)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param kv? any
---@return number
function XHelpers.XAbility.RGuessAOETargetTypes(self, ability_name, kv) end

---Checks the named ability's behavior flags for exceptions to silence or mute.
---
---**In-game check:** answers, for 851 spells and items: `false`: 838, `true`: 13.
---
---Example `XHelpers.XAbility:RIgnoresSilence(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XAbility.RIgnoresSilence(self, ability_name) end

---Checks the named ability for the IGNORE_PSEUDO_QUEUE behavior flag.
---
---**In-game check:** answers, for 851 spells and items: `false`: 841, `true`: 10.
---
---Example `XHelpers.XAbility:RIgnoresStun(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XAbility.RIgnoresStun(self, ability_name) end

---Checks by name and level whether a unit-targeted spell has an area effect.
---
---**In-game check:** answers, for 851 spells and items: `false`: 827, `true`: 24.
---
---Example `XHelpers.XAbility:RIsAOEUnitTarget(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RIsAOEUnitTarget(self, ability_name, level, ctx) end

---Checks the aoe_target_triggers_aoe rule for secondary units affected by a targeted spell.
---
---**In-game check:** answers, for 851 spells and items: `false`: 847, `true`: 4.
---
---Example `XHelpers.XAbility:RIsAOEUnitTargetTriggersUnits(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RIsAOEUnitTargetTriggersUnits(self, ability_name, level, ctx) end

---Excludes named ultimates from Chakra Magic cooldown reduction.
---
---**In-game check:** right. Same as a spell that is no ultimate (`Ability.IsUltimate`) (13,710 of 13,710 looks, 11,210 telling).
---
---As `IsChakraMagicCooldownReducable`, asked by name.
---
---Example `XHelpers.XAbility:RIsChakraMagicCooldownReducable(name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return boolean
function XHelpers.XAbility.RIsChakraMagicCooldownReducable(self, name) end

---Checks by name and level whether double-tapping converts a target into a position.
---
---**In-game check:** answers, for 851 spells and items: `false`: 850, `true`: 1.
---
---Example `XHelpers.XAbility:RIsDoubleTapTargetToPosition(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RIsDoubleTapTargetToPosition(self, ability_name, level, ctx) end

---Checks the ability's KeyValues entry for innate status.
---
---**In-game check:** right. Same as `Ability.IsInnate` (16,320 of 16,320 looks, 1,098 telling).
---
---Example `XHelpers.XAbility:RIsInnate(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XAbility.RIsInnate(self, ability_name) end

---Checks Morphling copy eligibility by ability name and level.
---
---**In-game check:** answers, gave `true`: 6, `false`: 2.
---
---Example `XHelpers.XAbility:RIsMorphable(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RIsMorphable(self, ability_name, level, ctx) end

---Checks cooldown reset eligibility by ability name and level.
---
---**In-game check:** answers, for 851 spells and items: `true`: 847, `false`: 4.
---
---Example `XHelpers.XAbility:RIsRefreshable(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RIsRefreshable(self, ability_name, level, ctx) end

---Checks Rubick's spell-steal eligibility using the ability name and properties.
---
---**In-game check:** answers, for 851 spells and items: `true`: 675, `false`: 176.
---
---Example `XHelpers.XAbility:RIsStealable(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RIsStealable(self, ability_name, level, ctx) end

---Recognizes talent names by the special_bonus_ prefix.
---
---**In-game check:** answers, for 851 spells and items: `false`.
---
---Example `XHelpers.XAbility:RIsTalent(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XAbility.RIsTalent(self, ability_name) end

---Checks whether KeyValues classifies the ability as an ultimate.
---
---**In-game check:** right. Same as `Ability.IsUltimate` (16,320 of 16,320 looks, 2,959 telling).
---
---Example `XHelpers.XAbility:RIsUltimate(name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return boolean
function XHelpers.XAbility.RIsUltimate(self, name) end

---Checks by name and level whether the linear projectile disappears on impact.
---
---**In-game check:** answers, for 851 spells and items: `false`: 843, `true`: 8.
---
---Example `XHelpers.XAbility:RLinearProjectileDestroyesOnHit(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RLinearProjectileDestroyesOnHit(self, ability_name, level, ctx) end

---Maps variants to a common ability or item name, such as item_tango_single to item_tango.
---
---**In-game check:** right with a limit. Same as the name handed in (31,349 of 31,443 looks, 31,349 of 31,443 telling).
---
---It turns special versions into the plain item, for example `item_great_famango` into `item_famango`, `item_tango_single` into `item_tango` and `item_dagon_2` into `item_dagon`. The spell of Lone Druid's bear, `lone_druid_savage_roar_bear`, becomes `lone_druid_savage_roar`. It differed on seven days up to 28 December, and agreed in all 362 looks of the demo game since.
---
---Example `XHelpers.XAbility:RNormalizeName(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return string
function XHelpers.XAbility.RNormalizeName(self, ability_name) end

---Resolves a named special value by level with owner upgrades, facet and talents when available.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetLevelSpecialValueFor` (51,218 of 52,737 looks, 51,142 of 52,661 telling). Without the caster: `Ability.GetLevelSpecialValueFor` (50,687 of 52,737 looks, 50,611 of 52,661 telling).
---
---The value at a level by name. Hand the caster in, and the talents he has learned are in it. Not in it are what the spell gains with the hero's level (it gave the base value in more than nine of ten looks at such a value, and the misses that were looked at are a spell that was not learned yet), the bigger value of an item that was made from a Dormant Curio (7 for the 9.1 of a Partisan's Brand), a flat area bonus of the hero (in 14 reads of the first probe exactly the +60 of such a bonus was missing) and values that the game works out live, such as the strength of Axe's One Man Army or the damage of Techies' Mutually Assured Destruction, for which it says 0.
---
---Example `XHelpers.XAbility:RParseSpecials(ability_name, special_name, caster, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param special_name string
---@param caster userdata Unit that uses the ability.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.RParseSpecials(self, ability_name, special_name, caster, level, ctx) end

---Checks whether the named ability can affect units protected by Black King Bar.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetImmunityType` says that it pierces for enemies (26,425 of 26,643 looks, 2,157 telling).
---
---As `PiercesBKB`, asked by name. Its misses are a yes too, for example for Lifestealer's Infest, Jakiro's Liquid Fire and Abyssal Blade.
---
---Example `XHelpers.XAbility:RPiercesBKB(ability_name, immunity_type, flags, team_type)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param immunity_type? any
---@param flags? integer
---@param team_type? integer Team relation filter.
---@return boolean
function XHelpers.XAbility.RPiercesBKB(self, ability_name, immunity_type, flags, team_type) end

---Checks whether spell block triggers on projectile impact, including exceptions by name.
---
---**In-game check:** answers, for 851 spells and items: `false`: 800, `true`: 51.
---
---Since 24 December it answers in another way for 4 of the 427 spells and items the probe asked for: now a yes for Gleipnir (`item_gungir`), and now a no for `fel_beast_haunt`, Snapfire's cookie (`snapfire_firesnap_cookie`) and Treant Protector's Leech Seed (`treant_leech_seed`). Which answer is right was not tested.
---
---Example `XHelpers.XAbility:RSpellBlockTriggerRequiresImpact(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XAbility.RSpellBlockTriggerRequiresImpact(self, ability_name) end

---Checks whether spell reflection triggers on projectile impact, including exceptions by name.
---
---**In-game check:** answers, for 851 spells and items: `false`: 801, `true`: 50.
---
---Since 24 December it answers in another way for 5 of the 427 spells and items the probe asked for: now a yes for Gleipnir (`item_gungir`) and `necrolyte_death_seeker`, and now a no for `fel_beast_haunt`, Snapfire's cookie (`snapfire_firesnap_cookie`) and Treant Protector's Leech Seed (`treant_leech_seed`). Which answer is right was not tested.
---
---Example `XHelpers.XAbility:RSpellReflectTriggerRequiresImpact(ability_name)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XAbility.RSpellReflectTriggerRequiresImpact(self, ability_name) end

---Checks whether the named ability triggers Planar Pocket redirection.
---
---**In-game check:** answers, gave `false`: 22,403, `true`: 4,240.
---
---A yes for a few spells more than `RTriggersSpellReflect`. The two were not compared spell by spell.
---
---Example `XHelpers.XAbility:RTriggersPlanarPocket(ability_name, kv)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param kv? any
---@return boolean
function XHelpers.XAbility.RTriggersPlanarPocket(self, ability_name, kv) end

---Checks whether the named ability triggers spell block.
---
---**In-game check:** answers, for 851 spells and items: `false`: 688, `true`: 163.
---
---Since 24 December it answers in another way for 5 of the 427 spells and items the probe asked for: now a yes for Gleipnir (`item_gungir`), and now a no for `brewmaster_fire_pull`, `fel_beast_haunt`, `item_essence_distiller` and Grimstroke's Ink Swell (`grimstroke_spirit_walk`). Which answer is right was not tested.
---
---Example `XHelpers.XAbility:RTriggersSpellBlock(ability_name, kv)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param kv? any
---@return boolean
function XHelpers.XAbility.RTriggersSpellBlock(self, ability_name, kv) end

---Checks whether the named ability triggers spell reflection.
---
---**In-game check:** answers, gave `false`: 23,663, `true`: 2,980.
---
---Asked by name for every spell and item of the matches. It was not held against a real Lotus Orb.
---
---Example `XHelpers.XAbility:RTriggersSpellReflect(ability_name, kv)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param kv? any
---@return boolean
function XHelpers.XAbility.RTriggersSpellReflect(self, ability_name, kv) end

---Checks by name and level whether True Sight reveals wards.
---
---**In-game check:** answers, for 851 spells and items: `false`: 848, `true`: 3.
---
---Example `XHelpers.XAbility:RTrueSightAffectsWards(ability_name, level, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.RTrueSightAffectsWards(self, ability_name, level, ctx) end

---Converts TargetTeam to TeamType, mapping CUSTOM and NONE to both teams.
---
---**In-game check:** answers: 1 (`TEAM_FRIEND`) for the friendly team and 0 (`TEAM_ENEMY`) for the enemy team. For both teams it gives 0 too, not 2 (`TEAM_BOTH`).
---
---Example `XHelpers.XAbility.TargetTeamToTeamType(target_team)`.
---@param target_team any
---@return number
function XHelpers.XAbility.TargetTeamToTeamType(target_team) end

---Converts target types and additional flags into a UnitTypeFlags mask for unit filtering.
---
---**In-game check:** right: `TYPE_HERO` (1) for `DOTA_UNIT_TARGET_HERO`.
---
---For `DOTA_UNIT_TARGET_BASIC` it gives 384, which is `TYPE_CREEP` and `TYPE_COURIER` together.
---
---Example `XHelpers.XAbility.TargetTypeFlagsToUnitTypeFlags(target_type, target_flags)`.
---@param target_type any
---@param target_flags any
---@return number
function XHelpers.XAbility.TargetTypeFlagsToUnitTypeFlags(target_type, target_flags) end

---Checks whether this cast triggers Planar Pocket, accounting for exceptions and current area radius.
---
---**In-game check:** answers, gave `false`: 26,528, `true`: 4,915.
---
---Example `XHelpers.XAbility:TriggersPlanarPocket(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.TriggersPlanarPocket(self, ability) end

---Checks whether the ability's current properties trigger spell block.
---
---**In-game check:** answers, gave `false`: 27,705, `true`: 3,738.
---
---Example `XHelpers.XAbility:TriggersSpellBlock(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.TriggersSpellBlock(self, ability) end

---Checks whether the ability's current properties trigger spell reflection.
---
---**In-game check:** answers, gave `false`: 27,836, `true`: 3,607.
---
---Example `XHelpers.XAbility:TriggersSpellReflect(ability)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@return boolean
function XHelpers.XAbility.TriggersSpellReflect(self, ability) end

---Checks whether this ability's True Sight effect reveals wards.
---
---**In-game check:** answers, gave `false`: 31,134, `true`: 309.
---
---Example `XHelpers.XAbility:TrueSightAffectsWards(ability, ctx)`.
---@param self XHelpers.XAbility Receiver supplied automatically by the colon call syntax.
---@param ability userdata Ability handle.
---@param ctx? table Context supplied by the caller.
---@return boolean
function XHelpers.XAbility.TrueSightAffectsWards(self, ability, ctx) end

---Ability-specific adjustments for aoe radiuses.
---@class XHelpers.XAbility.aoe_radiuses
---@field ancient_apparition_ice_blast XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast
---@field ancient_apparition_ice_blast_release XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast_release
---@field item_ward_dispenser XHelpers.XAbility.aoe_radiuses.item_ward_dispenser
---@field medusa_gorgon_grasp XHelpers.XAbility.aoe_radiuses.medusa_gorgon_grasp
---@field muerta_the_calling XHelpers.XAbility.aoe_radiuses.muerta_the_calling
XHelpers.XAbility.aoe_radiuses = {}

---Ability-specific adjustments for aoe target types.
---@class XHelpers.XAbility.aoe_target_types
---@field batrider_sticky_napalm XHelpers.XAbility.aoe_target_types.batrider_sticky_napalm
XHelpers.XAbility.aoe_target_types = {}

---Ability-specific adjustments for dispel enemy types.
---@class XHelpers.XAbility.dispel_enemy_types
---@field sven_storm_bolt XHelpers.XAbility.dispel_enemy_types.sven_storm_bolt
XHelpers.XAbility.dispel_enemy_types = {}

---Ability-specific adjustments for fear durations.
---@class XHelpers.XAbility.fear_durations
---@field nevermore_requiem XHelpers.XAbility.fear_durations.nevermore_requiem
---@field ringmaster_tame_the_beasts XHelpers.XAbility.fear_durations.ringmaster_tame_the_beasts
XHelpers.XAbility.fear_durations = {}

---Ability-specific adjustments for linear projectile lengths.
---@class XHelpers.XAbility.linear_projectile_lengths
---@field drow_ranger_multishot XHelpers.XAbility.linear_projectile_lengths.drow_ranger_multishot
---@field earth_spirit_boulder_smash XHelpers.XAbility.linear_projectile_lengths.earth_spirit_boulder_smash
---@field lion_impale XHelpers.XAbility.linear_projectile_lengths.lion_impale
---@field muerta_dead_shot XHelpers.XAbility.linear_projectile_lengths.muerta_dead_shot
XHelpers.XAbility.linear_projectile_lengths = {}

---Ability-specific adjustments for linear projectile speeds.
---@class XHelpers.XAbility.linear_projectile_speeds
---@field ancient_apparition_ice_blast_release XHelpers.XAbility.linear_projectile_speeds.ancient_apparition_ice_blast_release
---@field beastmaster_wild_axes XHelpers.XAbility.linear_projectile_speeds.beastmaster_wild_axes
---@field ember_spirit_activate_fire_remnant XHelpers.XAbility.linear_projectile_speeds.ember_spirit_activate_fire_remnant
---@field ember_spirit_fire_remnant XHelpers.XAbility.linear_projectile_speeds.ember_spirit_fire_remnant
XHelpers.XAbility.linear_projectile_speeds = {}

---Ability-specific adjustments for normalization.
---@class XHelpers.XAbility.normalization
---@field dark_willow_bramble_maze XHelpers.XAbility.normalization.dark_willow_bramble_maze
---@field elder_titan_echo_stomp XHelpers.XAbility.normalization.elder_titan_echo_stomp
---@field elder_titan_echo_stomp_spirit XHelpers.XAbility.normalization.elder_titan_echo_stomp_spirit
---@field ember_spirit_searing_chains XHelpers.XAbility.normalization.ember_spirit_searing_chains
---@field grimstroke_return XHelpers.XAbility.normalization.grimstroke_return
---@field gyrocopter_call_down XHelpers.XAbility.normalization.gyrocopter_call_down
---@field lion_impale XHelpers.XAbility.normalization.lion_impale
---@field lone_druid_savage_roar XHelpers.XAbility.normalization.lone_druid_savage_roar
---@field lone_druid_savage_roar_bear XHelpers.XAbility.normalization.lone_druid_savage_roar_bear
---@field lycan_howl XHelpers.XAbility.normalization.lycan_howl
---@field magnataur_horn_toss XHelpers.XAbility.normalization.magnataur_horn_toss
---@field marci_companion_run XHelpers.XAbility.normalization.marci_companion_run
---@field medusa_gorgon_grasp XHelpers.XAbility.normalization.medusa_gorgon_grasp
---@field mirana_arrow XHelpers.XAbility.normalization.mirana_arrow
---@field muerta_the_calling XHelpers.XAbility.normalization.muerta_the_calling
---@field nevermore_shadowraze1 XHelpers.XAbility.normalization.nevermore_shadowraze1
---@field nevermore_shadowraze2 XHelpers.XAbility.normalization.nevermore_shadowraze2
---@field nevermore_shadowraze3 XHelpers.XAbility.normalization.nevermore_shadowraze3
---@field ogre_bruiser_ogre_smash XHelpers.XAbility.normalization.ogre_bruiser_ogre_smash
---@field pangolier_shield_crash XHelpers.XAbility.normalization.pangolier_shield_crash
---@field primal_beast_rock_throw XHelpers.XAbility.normalization.primal_beast_rock_throw
---@field rattletrap_power_cogs XHelpers.XAbility.normalization.rattletrap_power_cogs
---@field rattletrap_rocket_flare XHelpers.XAbility.normalization.rattletrap_rocket_flare
---@field skywrath_mage_concussive_shot XHelpers.XAbility.normalization.skywrath_mage_concussive_shot
---@field templar_assassin_trap XHelpers.XAbility.normalization.templar_assassin_trap
---@field treant_overgrowth XHelpers.XAbility.normalization.treant_overgrowth
---@field ursa_earthshock XHelpers.XAbility.normalization.ursa_earthshock
---@field zuus_lightning_bolt XHelpers.XAbility.normalization.zuus_lightning_bolt
XHelpers.XAbility.normalization = {}

---Ability-specific adjustments for on attack slow.
---@class XHelpers.XAbility.on_attack_slow
---@field item_orb_of_corrosion XHelpers.XAbility.on_attack_slow.item_orb_of_corrosion
---@field item_orb_of_frost XHelpers.XAbility.on_attack_slow.item_orb_of_frost
---@field item_skadi XHelpers.XAbility.on_attack_slow.item_skadi
XHelpers.XAbility.on_attack_slow = {}

---Ability-specific adjustments for radiuses.
---@class XHelpers.XAbility.radiuses
---@field lycan_howl XHelpers.XAbility.radiuses.lycan_howl
---@field nevermore_requiem XHelpers.XAbility.radiuses.nevermore_requiem
---@field skywrath_mage_concussive_shot XHelpers.XAbility.radiuses.skywrath_mage_concussive_shot
XHelpers.XAbility.radiuses = {}

---Ability-specific adjustments for root durations.
---@class XHelpers.XAbility.root_durations
---@field enchantress_little_friends XHelpers.XAbility.root_durations.enchantress_little_friends
---@field oracle_fortunes_end XHelpers.XAbility.root_durations.oracle_fortunes_end
XHelpers.XAbility.root_durations = {}

---Ability-specific adjustments for silence durations.
---@class XHelpers.XAbility.silence_durations
---@field night_stalker_crippling_fear XHelpers.XAbility.silence_durations.night_stalker_crippling_fear
---@field templar_assassin_self_trap XHelpers.XAbility.silence_durations.templar_assassin_self_trap
---@field templar_assassin_trap XHelpers.XAbility.silence_durations.templar_assassin_trap
---@field templar_assassin_trap_teleport XHelpers.XAbility.silence_durations.templar_assassin_trap_teleport
XHelpers.XAbility.silence_durations = {}

---Ability-specific adjustments for start widths.
---@class XHelpers.XAbility.start_widths
---@field brewmaster_cinder_brew XHelpers.XAbility.start_widths.brewmaster_cinder_brew
---@field earthshaker_slugger XHelpers.XAbility.start_widths.earthshaker_slugger
XHelpers.XAbility.start_widths = {}

---Ability-specific adjustments for stun durations.
---@class XHelpers.XAbility.stun_durations
---@field alchemist_unstable_concoction_throw XHelpers.XAbility.stun_durations.alchemist_unstable_concoction_throw
---@field brewmaster_storm_cyclone XHelpers.XAbility.stun_durations.brewmaster_storm_cyclone
---@field centaur_khan_war_stomp XHelpers.XAbility.stun_durations.centaur_khan_war_stomp
---@field mirana_arrow XHelpers.XAbility.stun_durations.mirana_arrow
---@field morphling_adaptive_strike_agi XHelpers.XAbility.stun_durations.morphling_adaptive_strike_agi
---@field tusk_snowball XHelpers.XAbility.stun_durations.tusk_snowball
---@field winter_wyvern_winters_curse XHelpers.XAbility.stun_durations.winter_wyvern_winters_curse
XHelpers.XAbility.stun_durations = {}

---Ability-specific adjustments for taunt durations.
---@class XHelpers.XAbility.taunt_durations
---@field enchantress_little_friends XHelpers.XAbility.taunt_durations.enchantress_little_friends
---@field winter_wyvern_winters_curse XHelpers.XAbility.taunt_durations.winter_wyvern_winters_curse
XHelpers.XAbility.taunt_durations = {}

---Ability-specific adjustments for true sight radiuses.
---@class XHelpers.XAbility.true_sight_radiuses
---@field slardar_slithereen_crush XHelpers.XAbility.true_sight_radiuses.slardar_slithereen_crush
XHelpers.XAbility.true_sight_radiuses = {}

---Ability-specific adjustments for ancient apparition ice blast.
---@class XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast
XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast = {}

---Grows the Ice Blast radius with flight time up to its configured maximum.
---
---**In-game check:** right: `value` + `radius_grow` x distance / `speed`, at most `radius_max`, by the values in the game (`110` for 100).
---
---The library's own calls got NaN from it for a spell that was not learned yet. It read `has_scepter`, `has_shard`, `talents` and `distance` from `ctx`.
---
---Example `XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for ancient apparition ice blast release.
---@class XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast_release
XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast_release = {}

---Calculates the release radius from Ice Blast travel distance and speed, capped at the maximum.
---
---**In-game check:** right: `value` + `radius_grow` x distance / `speed`, at most `radius_max`, by the values in the game (`110` for 100).
---
---The library's own calls got NaN from it for a spell that was not learned yet. It read `has_scepter`, `has_shard`, `talents` and `distance` from `ctx`.
---
---Example `XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast_release.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.aoe_radiuses.ancient_apparition_ice_blast_release.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for item ward dispenser.
---@class XHelpers.XAbility.aoe_radiuses.item_ward_dispenser
XHelpers.XAbility.aoe_radiuses.item_ward_dispenser = {}

---Selects Sentry or Observer Ward radius from ward_type or the item's toggle state.
---
---**In-game check:** right: the reach of a Sentry Ward or of an Observer Ward; `value` by the name alone, by the values in the game (`1050` for 100).
---
---It read `ward_type` from `ctx`.
---
---Example `XHelpers.XAbility.aoe_radiuses.item_ward_dispenser.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.aoe_radiuses.item_ward_dispenser.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for medusa gorgon grasp.
---@class XHelpers.XAbility.aoe_radiuses.medusa_gorgon_grasp
XHelpers.XAbility.aoe_radiuses.medusa_gorgon_grasp = {}

---Adds radius_grow for every Gorgon's Grasp volley after the first.
---
---**In-game check:** right: `value` + `radius_grow` x later volleys, by the values in the game (`150` for 100).
---
---It read `count` from `ctx`.
---
---Example `XHelpers.XAbility.aoe_radiuses.medusa_gorgon_grasp.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.aoe_radiuses.medusa_gorgon_grasp.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for muerta the calling.
---@class XHelpers.XAbility.aoe_radiuses.muerta_the_calling
XHelpers.XAbility.aoe_radiuses.muerta_the_calling = {}

---Extends The Calling's base radius by twice the revenant hit radius.
---
---**In-game check:** right: `value` + 2 x `hit_radius`, by the values in the game (`340` for 100).
---
---It read `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.aoe_radiuses.muerta_the_calling.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.aoe_radiuses.muerta_the_calling.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for batrider sticky napalm.
---@class XHelpers.XAbility.aoe_target_types.batrider_sticky_napalm
XHelpers.XAbility.aoe_target_types.batrider_sticky_napalm = {}

---Enables the special Sticky Napalm targeting rule only for positive values.
---
---**In-game check:** answers, gave `true`.
---
---Example `XHelpers.XAbility.aoe_target_types.batrider_sticky_napalm.require_special_value(value)`.
---@param value any
---@return boolean
function XHelpers.XAbility.aoe_target_types.batrider_sticky_napalm.require_special_value(value) end

---Ability-specific adjustments for sven storm bolt.
---@class XHelpers.XAbility.dispel_enemy_types.sven_storm_bolt
XHelpers.XAbility.dispel_enemy_types.sven_storm_bolt = {}

---Clears Storm Hammer's enemy dispel type when the ability is available and alternate cast is off.
---
---**In-game check:** right: `value` by its name alone, nothing for the real spell with its plain cast (`100` for 100).
---
---Example `XHelpers.XAbility.dispel_enemy_types.sven_storm_bolt.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number|nil
function XHelpers.XAbility.dispel_enemy_types.sven_storm_bolt.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for nevermore requiem.
---@class XHelpers.XAbility.fear_durations.nevermore_requiem
XHelpers.XAbility.fear_durations.nevermore_requiem = {}

---Multiplies Requiem fear duration by the hit or soul count, capped at the maximum.
---
---**In-game check:** differs: `0` every time, whatever we handed in. It cuts the time off at a maximum, and the game's files have no such value any more.
---
---It read `count` from `ctx`. Use instead: the spell's own `requiem_fear_duration`.
---
---Example `XHelpers.XAbility.fear_durations.nevermore_requiem.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.fear_durations.nevermore_requiem.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for ringmaster tame the beasts.
---@class XHelpers.XAbility.fear_durations.ringmaster_tame_the_beasts
XHelpers.XAbility.fear_durations.ringmaster_tame_the_beasts = {}

---Interpolates Tame the Beasts fear duration from the channel completion fraction.
---
---**In-game check:** right with a limit: from `value` to `fear_duration_max`, by the share of the channel that `time` in `ctx` makes (`50.6` for 100 halfway through). Asked by the name alone it gave NaN, also to the library.
---
---It read `time` from `ctx`.
---
---Example `XHelpers.XAbility.fear_durations.ringmaster_tame_the_beasts.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.fear_durations.ringmaster_tame_the_beasts.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for drow ranger multishot.
---@class XHelpers.XAbility.linear_projectile_lengths.drow_ranger_multishot
XHelpers.XAbility.linear_projectile_lengths.drow_ranger_multishot = {}

---Scales Multishot range by Drow Ranger's attack range, using the base range without an owner.
---
---**In-game check:** right: `value` x attack range (`50000` for 100).
---
---It read `attack_range` from `ctx`.
---
---Example `XHelpers.XAbility.linear_projectile_lengths.drow_ranger_multishot.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_lengths.drow_ranger_multishot.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for earth spirit boulder smash.
---@class XHelpers.XAbility.linear_projectile_lengths.earth_spirit_boulder_smash
XHelpers.XAbility.linear_projectile_lengths.earth_spirit_boulder_smash = {}

---Uses rock_distance for Boulder Smash when rock is set.
---
---**In-game check:** right: `rock_distance` for a stone, else `value`, by the values in the game (`2000` for 100).
---
---It read `rock` from `ctx`.
---
---Example `XHelpers.XAbility.linear_projectile_lengths.earth_spirit_boulder_smash.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_lengths.earth_spirit_boulder_smash.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for lion impale.
---@class XHelpers.XAbility.linear_projectile_lengths.lion_impale
XHelpers.XAbility.linear_projectile_lengths.lion_impale = {}

---Adds length_buffer to Earth Spike's base travel distance.
---
---**In-game check:** right: `value` + `length_buffer`, by the values in the game (`375` for 100).
---
---Example `XHelpers.XAbility.linear_projectile_lengths.lion_impale.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_lengths.lion_impale.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for muerta dead shot.
---@class XHelpers.XAbility.linear_projectile_lengths.muerta_dead_shot
XHelpers.XAbility.linear_projectile_lengths.muerta_dead_shot = {}

---Multiplies Dead Shot's base range by ricochet_distance_multiplier.
---
---**In-game check:** right: `value`, or x `ricochet_distance_multiplier`, by the values in the game (`150` for 100).
---
---Example `XHelpers.XAbility.linear_projectile_lengths.muerta_dead_shot.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_lengths.muerta_dead_shot.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for ancient apparition ice blast release.
---@class XHelpers.XAbility.linear_projectile_speeds.ancient_apparition_ice_blast_release
XHelpers.XAbility.linear_projectile_speeds.ancient_apparition_ice_blast_release = {}

---Uses the greater of base speed and Ice Blast release distance divided by 1.7.
---
---**In-game check:** right: the greater of `value` and distance / 1.7 (`176.471` for 100).
---
---It read `distance` from `ctx`.
---
---Example `XHelpers.XAbility.linear_projectile_speeds.ancient_apparition_ice_blast_release.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_speeds.ancient_apparition_ice_blast_release.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for beastmaster wild axes.
---@class XHelpers.XAbility.linear_projectile_speeds.beastmaster_wild_axes
XHelpers.XAbility.linear_projectile_speeds.beastmaster_wild_axes = {}

---Uses the greater of base speed and the numeric travel distance for Wild Axes.
---
---**In-game check:** right: the greater of `value` and the distance (`300` for 100).
---
---It read `distance` from `ctx`.
---
---Example `XHelpers.XAbility.linear_projectile_speeds.beastmaster_wild_axes.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_speeds.beastmaster_wild_axes.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for ember spirit activate fire remnant.
---@class XHelpers.XAbility.linear_projectile_speeds.ember_spirit_activate_fire_remnant
XHelpers.XAbility.linear_projectile_speeds.ember_spirit_activate_fire_remnant = {}

---Caps travel speed to Fire Remnant at the distance divided by 0.4.
---
---**In-game check:** right: `value`, at most distance / 0.4 (`100` for 100).
---
---It read `distance` from `ctx`.
---
---Example `XHelpers.XAbility.linear_projectile_speeds.ember_spirit_activate_fire_remnant.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_speeds.ember_spirit_activate_fire_remnant.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for ember spirit fire remnant.
---@class XHelpers.XAbility.linear_projectile_speeds.ember_spirit_fire_remnant
XHelpers.XAbility.linear_projectile_speeds.ember_spirit_fire_remnant = {}

---Scales Fire Remnant speed by owner movement speed and applicable Scepter bonuses.
---
---**In-game check:** agrees so far, not proven: it said `30000` for 100, which fits the rule: `value` x movement speed, as a percentage or as it is.
---
---It read `speed`, `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.linear_projectile_speeds.ember_spirit_fire_remnant.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.linear_projectile_speeds.ember_spirit_fire_remnant.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for dark willow bramble maze.
---@class XHelpers.XAbility.normalization.dark_willow_bramble_maze
XHelpers.XAbility.normalization.dark_willow_bramble_maze = {}

---Builds individual Bramble Maze capture areas from placement range, trap count and latch range.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `ability` from `order`, and read `position` and `positions` from `data`.
---
---Example `XHelpers.XAbility.normalization.dark_willow_bramble_maze.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.dark_willow_bramble_maze.callback(order, info, data, ctx) end

---Ability-specific adjustments for elder titan echo stomp.
---@class XHelpers.XAbility.normalization.elder_titan_echo_stomp
XHelpers.XAbility.normalization.elder_titan_echo_stomp = {}

---Adds Echo Stomp areas around the caster's living Ancestral Spirits.
---
---**In-game check:** answers, gave nothing.
---
---It read `positions`, `position` and `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.elder_titan_echo_stomp.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
---@return any
function XHelpers.XAbility.normalization.elder_titan_echo_stomp.callback(order, info, data, ctx) end

---Ability-specific adjustments for elder titan echo stomp spirit.
---@class XHelpers.XAbility.normalization.elder_titan_echo_stomp_spirit
XHelpers.XAbility.normalization.elder_titan_echo_stomp_spirit = {}

---Adds the assigned hero and owned spirits to a spirit-cast Echo Stomp's effect areas.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `caster_player` from `info`.
---
---Example `XHelpers.XAbility.normalization.elder_titan_echo_stomp_spirit.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.elder_titan_echo_stomp_spirit.callback(order, info, data, ctx) end

---Ability-specific adjustments for ember spirit searing chains.
---@class XHelpers.XAbility.normalization.ember_spirit_searing_chains
XHelpers.XAbility.normalization.ember_spirit_searing_chains = {}

---Includes Fire Remnant positions in Searing Chains areas when remnant_chains applies.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`.
---
---Example `XHelpers.XAbility.normalization.ember_spirit_searing_chains.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.ember_spirit_searing_chains.callback(order, info, data, ctx) end

---Ability-specific adjustments for grimstroke return.
---@class XHelpers.XAbility.normalization.grimstroke_return
XHelpers.XAbility.normalization.grimstroke_return = {}

---Locates units carrying this Grimstroke's Ink Swell and uses their positions for the return effect.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XAbility.normalization.grimstroke_return.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.grimstroke_return.callback(order, info, data, ctx) end

---Ability-specific adjustments for gyrocopter call down.
---@class XHelpers.XAbility.normalization.gyrocopter_call_down
XHelpers.XAbility.normalization.gyrocopter_call_down = {}

---Spaces Call Down strike centers along the targeting vector using strike_separation.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `ability` from `order`, and read `position`, `positions` and `radius` from `data`, and read `vector_cast_position` from `ctx`.
---
---Example `XHelpers.XAbility.normalization.gyrocopter_call_down.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.gyrocopter_call_down.callback(order, info, data, ctx) end

---Ability-specific adjustments for lion impale.
---@class XHelpers.XAbility.normalization.lion_impale
XHelpers.XAbility.normalization.lion_impale = {}

---Builds Earth Spike projectile directions and widths, accounting for the cone_shaped variant.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `linear_projectile` from `data`.
---
---Example `XHelpers.XAbility.normalization.lion_impale.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.lion_impale.callback(order, info, data, ctx) end

---Ability-specific adjustments for lone druid savage roar.
---@class XHelpers.XAbility.normalization.lone_druid_savage_roar
XHelpers.XAbility.normalization.lone_druid_savage_roar = {}

---Adds the Spirit Bear's Savage Roar area when it can cast its version of the ability.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `positions`, `position` and `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.lone_druid_savage_roar.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.lone_druid_savage_roar.callback(order, info, data, ctx) end

---Ability-specific adjustments for lone druid savage roar bear.
---@class XHelpers.XAbility.normalization.lone_druid_savage_roar_bear
XHelpers.XAbility.normalization.lone_druid_savage_roar_bear = {}

---Adds Lone Druid's Savage Roar area according to the owner's state and Shard upgrade.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `positions`, `position` and `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.lone_druid_savage_roar_bear.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.lone_druid_savage_roar_bear.callback(order, info, data, ctx) end

---Ability-specific adjustments for lycan howl.
---@class XHelpers.XAbility.normalization.lycan_howl
XHelpers.XAbility.normalization.lycan_howl = {}

---Adds Howl areas around living wolves owned by the casting Lycan.
---
---**In-game check:** answers, gave nothing.
---
---It read `positions`, `position` and `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.lycan_howl.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
---@return any
function XHelpers.XAbility.normalization.lycan_howl.callback(order, info, data, ctx) end

---Ability-specific adjustments for magnataur horn toss.
---@class XHelpers.XAbility.normalization.magnataur_horn_toss
XHelpers.XAbility.normalization.magnataur_horn_toss = {}

---Offsets Horn Toss forward from Magnus by pull_offset.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `origin` and `direction` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.magnataur_horn_toss.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.magnataur_horn_toss.callback(order, info, data, ctx) end

---Ability-specific adjustments for marci companion run.
---@class XHelpers.XAbility.normalization.marci_companion_run
XHelpers.XAbility.normalization.marci_companion_run = {}

---Clamps Rebound's landing point along the targeting vector to the jump distance limits.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `position` from `data` and wrote `target_team` and `position` into it, and read `vector_cast_position` from `ctx`.
---
---Example `XHelpers.XAbility.normalization.marci_companion_run.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.marci_companion_run.callback(order, info, data, ctx) end

---Ability-specific adjustments for medusa gorgon grasp.
---@class XHelpers.XAbility.normalization.medusa_gorgon_grasp
XHelpers.XAbility.normalization.medusa_gorgon_grasp = {}

---Builds Gorgon's Grasp volley positions and radii using the spread and radius increments.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `ability` from `order`, and read `origin` from `info`, and read `position` and `positions` from `data`.
---
---Example `XHelpers.XAbility.normalization.medusa_gorgon_grasp.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.medusa_gorgon_grasp.callback(order, info, data, ctx) end

---Ability-specific adjustments for mirana arrow.
---@class XHelpers.XAbility.normalization.mirana_arrow
XHelpers.XAbility.normalization.mirana_arrow = {}

---Builds Sacred Arrow paths using the extra arrow count and angular separation.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`.
---
---Example `XHelpers.XAbility.normalization.mirana_arrow.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.mirana_arrow.callback(order, info, data, ctx) end

---Ability-specific adjustments for muerta the calling.
---@class XHelpers.XAbility.normalization.muerta_the_calling
XHelpers.XAbility.normalization.muerta_the_calling = {}

---Distributes revenant hit areas around The Calling's central dead zone.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `ability` from `order`, and read `position` and `positions` from `data`.
---
---Example `XHelpers.XAbility.normalization.muerta_the_calling.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.muerta_the_calling.callback(order, info, data, ctx) end

---Ability-specific adjustments for nevermore shadowraze1.
---@class XHelpers.XAbility.normalization.nevermore_shadowraze1
XHelpers.XAbility.normalization.nevermore_shadowraze1 = {}

---Projects the short Shadowraze center forward from Shadow Fiend by its configured range.
---
---**In-game check:** answers, gave nothing.
---
---It read `ability` from `order`, and read `origin` and `direction` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.nevermore_shadowraze1.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
---@return any
function XHelpers.XAbility.normalization.nevermore_shadowraze1.callback(order, info, data, ctx) end

---Ability-specific adjustments for nevermore shadowraze2.
---@class XHelpers.XAbility.normalization.nevermore_shadowraze2
XHelpers.XAbility.normalization.nevermore_shadowraze2 = {}

---Projects the medium Shadowraze center forward from Shadow Fiend by its configured range.
---
---**In-game check:** answers, gave nothing.
---
---It read `ability` from `order`, and read `origin` and `direction` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.nevermore_shadowraze2.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
---@return any
function XHelpers.XAbility.normalization.nevermore_shadowraze2.callback(order, info, data, ctx) end

---Ability-specific adjustments for nevermore shadowraze3.
---@class XHelpers.XAbility.normalization.nevermore_shadowraze3
XHelpers.XAbility.normalization.nevermore_shadowraze3 = {}

---Projects the long Shadowraze center forward from Shadow Fiend by its configured range.
---
---**In-game check:** answers, gave nothing.
---
---It read `ability` from `order`, and read `origin` and `direction` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.nevermore_shadowraze3.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
---@return any
function XHelpers.XAbility.normalization.nevermore_shadowraze3.callback(order, info, data, ctx) end

---Ability-specific adjustments for ogre bruiser ogre smash.
---@class XHelpers.XAbility.normalization.ogre_bruiser_ogre_smash
XHelpers.XAbility.normalization.ogre_bruiser_ogre_smash = {}

---Moves Ogre Smash's center one radius toward the selected point from the caster.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `origin` from `info`, and read `position` and `radius` from `data` and wrote `position` into it.
---
---Example `XHelpers.XAbility.normalization.ogre_bruiser_ogre_smash.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.ogre_bruiser_ogre_smash.callback(order, info, data, ctx) end

---Ability-specific adjustments for pangolier shield crash.
---@class XHelpers.XAbility.normalization.pangolier_shield_crash
XHelpers.XAbility.normalization.pangolier_shield_crash = {}

---Adjusts Shield Crash areas for roots, jump distance and a possible second jump.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `caster`, `direction` and `origin` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.pangolier_shield_crash.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.pangolier_shield_crash.callback(order, info, data, ctx) end

---Ability-specific adjustments for primal beast rock throw.
---@class XHelpers.XAbility.normalization.primal_beast_rock_throw
XHelpers.XAbility.normalization.primal_beast_rock_throw = {}

---Adds fragment impact positions and radii to Rock Throw's main area.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---It read `ability` from `order`, and read `origin` from `info`, and read `position`, `positions` and `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.primal_beast_rock_throw.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.primal_beast_rock_throw.callback(order, info, data, ctx) end

---Ability-specific adjustments for rattletrap power cogs.
---@class XHelpers.XAbility.normalization.rattletrap_power_cogs
XHelpers.XAbility.normalization.rattletrap_power_cogs = {}

---Restricts Power Cogs to targets with mana when cogs_pullin is positive.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`.
---
---Example `XHelpers.XAbility.normalization.rattletrap_power_cogs.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.rattletrap_power_cogs.callback(order, info, data, ctx) end

---Ability-specific adjustments for rattletrap rocket flare.
---@class XHelpers.XAbility.normalization.rattletrap_rocket_flare
XHelpers.XAbility.normalization.rattletrap_rocket_flare = {}

---Adds extra Rocket Flare impact areas while Overclocking is active.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `caster` from `info`.
---
---Example `XHelpers.XAbility.normalization.rattletrap_rocket_flare.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.rattletrap_rocket_flare.callback(order, info, data, ctx) end

---Ability-specific adjustments for skywrath mage concussive shot.
---@class XHelpers.XAbility.normalization.skywrath_mage_concussive_shot
XHelpers.XAbility.normalization.skywrath_mage_concussive_shot = {}

---Resolves Concussive Shot's target, considering other units when no hero is in range.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `target_team` from `data`.
---
---Example `XHelpers.XAbility.normalization.skywrath_mage_concussive_shot.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.skywrath_mage_concussive_shot.callback(order, info, data, ctx) end

---Ability-specific adjustments for templar assassin trap.
---@class XHelpers.XAbility.normalization.templar_assassin_trap
XHelpers.XAbility.normalization.templar_assassin_trap = {}

---Finds the nearest owned Psionic Trap relative to the caster or cursor according to alternate cast state.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `origin` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.templar_assassin_trap.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.templar_assassin_trap.callback(order, info, data, ctx) end

---Ability-specific adjustments for treant overgrowth.
---@class XHelpers.XAbility.normalization.treant_overgrowth
XHelpers.XAbility.normalization.treant_overgrowth = {}

---Adds Overgrowth areas around living Eyes in the Forest owned by Treant Protector.
---
---**In-game check:** answers, gave nothing.
---
---It read `positions`, `position` and `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.treant_overgrowth.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
---@return any
function XHelpers.XAbility.normalization.treant_overgrowth.callback(order, info, data, ctx) end

---Ability-specific adjustments for ursa earthshock.
---@class XHelpers.XAbility.normalization.ursa_earthshock
XHelpers.XAbility.normalization.ursa_earthshock = {}

---Offsets Earthshock forward by the hop distance unless Ursa is rooted.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `caster`, `origin` and `direction` from `info`, and wrote `position` into `data`.
---
---Example `XHelpers.XAbility.normalization.ursa_earthshock.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.ursa_earthshock.callback(order, info, data, ctx) end

---Ability-specific adjustments for zuus lightning bolt.
---@class XHelpers.XAbility.normalization.zuus_lightning_bolt
XHelpers.XAbility.normalization.zuus_lightning_bolt = {}

---Searches spread_aoe around the cast point for a target when Lightning Bolt's radius is zero.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `ability` from `order`, and read `radius` from `data`.
---
---Example `XHelpers.XAbility.normalization.zuus_lightning_bolt.callback(order, info, data, ctx)`.
---@param order UnitOrderData Order being processed.
---@param info table
---@param data table Input data for this handler.
---@param ctx table Context supplied by the caller.
function XHelpers.XAbility.normalization.zuus_lightning_bolt.callback(order, info, data, ctx) end

---Ability-specific adjustments for item orb of corrosion.
---@class XHelpers.XAbility.on_attack_slow.item_orb_of_corrosion
XHelpers.XAbility.on_attack_slow.item_orb_of_corrosion = {}

---Selects Orb of Corrosion's melee-target slow using supplied flags or target properties.
---
---**In-game check:** right: `slow_melee` for a melee target, else `slow_ranged`, by the values in the game (`-8` for 100).
---
---It read `target_melee`, `target_ranged`, `target`, `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.on_attack_slow.item_orb_of_corrosion.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number|nil
function XHelpers.XAbility.on_attack_slow.item_orb_of_corrosion.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for item orb of frost.
---@class XHelpers.XAbility.on_attack_slow.item_orb_of_frost
XHelpers.XAbility.on_attack_slow.item_orb_of_frost = {}

---Applies Orb of Frost's melee slow based on explicit flags or the target's attack type.
---
---**In-game check:** right: `slow_melee` for a melee target, else `slow_ranged`, by the values in the game (`-6` for 100).
---
---It read `target_melee`, `target_ranged`, `target`, `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.on_attack_slow.item_orb_of_frost.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number|nil
function XHelpers.XAbility.on_attack_slow.item_orb_of_frost.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for item skadi.
---@class XHelpers.XAbility.on_attack_slow.item_skadi
XHelpers.XAbility.on_attack_slow.item_skadi = {}

---Selects Eye of Skadi slow magnitude according to the target's attack type.
---
---**In-game check:** right: `cold_slow_melee` for a melee target, else `cold_slow_ranged`, by the values in the game (`-20` for 100).
---
---It read `target_melee`, `target_ranged`, `target`, `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.on_attack_slow.item_skadi.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number|nil
function XHelpers.XAbility.on_attack_slow.item_skadi.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for lycan howl.
---@class XHelpers.XAbility.radiuses.lycan_howl
XHelpers.XAbility.radiuses.lycan_howl = {}

---Returns zero for Howl at night and the base radius by day, prioritizing explicit time flags.
---
---**In-game check:** right: 0 at night, `value` by day (`200` for 200).
---
---It read `night` and `day` from `ctx`.
---
---Example `XHelpers.XAbility.radiuses.lycan_howl.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.radiuses.lycan_howl.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for nevermore requiem.
---@class XHelpers.XAbility.radiuses.nevermore_requiem
XHelpers.XAbility.radiuses.nevermore_requiem = {}

---Extends Requiem's radius by the final width of a soul line.
---
---**In-game check:** right: `value` + `requiem_line_width_end`, by the values in the game (`400` for 100).
---
---It read `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.radiuses.nevermore_requiem.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.radiuses.nevermore_requiem.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for skywrath mage concussive shot.
---@class XHelpers.XAbility.radiuses.skywrath_mage_concussive_shot
XHelpers.XAbility.radiuses.skywrath_mage_concussive_shot = {}

---Returns zero radius for Concussive Shot with special_bonus_unique_skywrath_4.
---
---**In-game check:** right: `value`, or 0 with the talent (`100` for 100).
---
---It read `talents` from `ctx`.
---
---Example `XHelpers.XAbility.radiuses.skywrath_mage_concussive_shot.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.radiuses.skywrath_mage_concussive_shot.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for enchantress little friends.
---@class XHelpers.XAbility.root_durations.enchantress_little_friends
XHelpers.XAbility.root_durations.enchantress_little_friends = {}

---Adds Little Friends root time per creep, capped at max_root.
---
---**In-game check:** right: `value` + `root_per_target` x creeps, at most `max_root`, by the values in the game (`5` for 100).
---
---It read `creep_count` from `ctx`.
---
---Example `XHelpers.XAbility.root_durations.enchantress_little_friends.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.root_durations.enchantress_little_friends.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for oracle fortunes end.
---@class XHelpers.XAbility.root_durations.oracle_fortunes_end
XHelpers.XAbility.root_durations.oracle_fortunes_end = {}

---Interpolates Fortune's End root duration from channel progress.
---
---**In-game check:** right: `value` to `maximum_purge_duration` with the share of the channel, by the values in the game (`80.55` for 100).
---
---It read `has_scepter`, `has_shard`, `talents` and `time` from `ctx`.
---
---Example `XHelpers.XAbility.root_durations.oracle_fortunes_end.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.root_durations.oracle_fortunes_end.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for night stalker crippling fear.
---@class XHelpers.XAbility.silence_durations.night_stalker_crippling_fear
XHelpers.XAbility.silence_durations.night_stalker_crippling_fear = {}

---Selects the nighttime silence duration for Crippling Fear when applicable.
---
---**In-game check:** right: `duration_night` at night, else `value`, by the values in the game (`6` for 100).
---
---It read `night` and `day` from `ctx`.
---
---Example `XHelpers.XAbility.silence_durations.night_stalker_crippling_fear.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.silence_durations.night_stalker_crippling_fear.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for templar assassin self trap.
---@class XHelpers.XAbility.silence_durations.templar_assassin_self_trap
XHelpers.XAbility.silence_durations.templar_assassin_self_trap = {}

---Scales self-detonated Psionic Trap silence with charge time up to full charge.
---
---**In-game check:** answers, gave not a number (NaN).
---
---Every call gave NaN, by the name and with the spell in hand. Test an answer for that before you use it. It read `time` from `ctx`.
---
---Example `XHelpers.XAbility.silence_durations.templar_assassin_self_trap.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.silence_durations.templar_assassin_self_trap.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for templar assassin trap.
---@class XHelpers.XAbility.silence_durations.templar_assassin_trap
XHelpers.XAbility.silence_durations.templar_assassin_trap = {}

---Calculates remotely triggered Psionic Trap silence from the accumulated charge.
---
---**In-game check:** answers, gave not a number (NaN).
---
---Every call gave NaN, by the name and with the spell in hand. Test an answer for that before you use it. It read `time` from `ctx`.
---
---Example `XHelpers.XAbility.silence_durations.templar_assassin_trap.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.silence_durations.templar_assassin_trap.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for templar assassin trap teleport.
---@class XHelpers.XAbility.silence_durations.templar_assassin_trap_teleport
XHelpers.XAbility.silence_durations.templar_assassin_trap_teleport = {}

---Calculates Psionic Trap silence on teleport from the trap's charge level.
---
---**In-game check:** answers, gave not a number (NaN).
---
---Every call gave NaN, by the name and with the spell in hand. Test an answer for that before you use it. It read `time` from `ctx`.
---
---Example `XHelpers.XAbility.silence_durations.templar_assassin_trap_teleport.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.silence_durations.templar_assassin_trap_teleport.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for brewmaster cinder brew.
---@class XHelpers.XAbility.start_widths.brewmaster_cinder_brew
XHelpers.XAbility.start_widths.brewmaster_cinder_brew = {}

---Uses barrel_width for Cinder Brew's barrel variant.
---
---**In-game check:** right: `barrel_width` for the barrel, else `value`, by the values in the game (`75` for 100).
---
---It read `barrel`, `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.start_widths.brewmaster_cinder_brew.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.start_widths.brewmaster_cinder_brew.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for earthshaker slugger.
---@class XHelpers.XAbility.start_widths.earthshaker_slugger
XHelpers.XAbility.start_widths.earthshaker_slugger = {}

---Uses projectile_body_width_creep when Slugger launches a creep.
---
---**In-game check:** right: `projectile_body_width_creep` for a creep, else `value`, by the values in the game (`175` for 100).
---
---It read `creep`, `has_scepter`, `has_shard` and `talents` from `ctx`.
---
---Example `XHelpers.XAbility.start_widths.earthshaker_slugger.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.start_widths.earthshaker_slugger.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for alchemist unstable concoction throw.
---@class XHelpers.XAbility.stun_durations.alchemist_unstable_concoction_throw
XHelpers.XAbility.stun_durations.alchemist_unstable_concoction_throw = {}

---Scales Unstable Concoction stun by brewing time, capped at brew_time.
---
---**In-game check:** right: `value` to `max_stun` with the share of `brew_time`, by the values in the game (`90.325` for 100).
---
---It read `time` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.alchemist_unstable_concoction_throw.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.alchemist_unstable_concoction_throw.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for brewmaster storm cyclone.
---@class XHelpers.XAbility.stun_durations.brewmaster_storm_cyclone
XHelpers.XAbility.stun_durations.brewmaster_storm_cyclone = {}

---Applies a separate Cyclone duration rule for creeps. The recovered branches read different keys with and
---without an ability object.
---
---**In-game check:** right: `duration_unit` for a creep, else `value`.
---
---It read `creep` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.brewmaster_storm_cyclone.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.brewmaster_storm_cyclone.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for centaur khan war stomp.
---@class XHelpers.XAbility.stun_durations.centaur_khan_war_stomp
XHelpers.XAbility.stun_durations.centaur_khan_war_stomp = {}

---Uses non_hero_stun_duration for War Stomp against creeps.
---
---**In-game check:** right: `non_hero_stun_duration` for a creep, else `value`, by the values in the game (`3` for 100).
---
---It read `creep` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.centaur_khan_war_stomp.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.centaur_khan_war_stomp.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for mirana arrow.
---@class XHelpers.XAbility.stun_durations.mirana_arrow
XHelpers.XAbility.stun_durations.mirana_arrow = {}

---Scales Sacred Arrow stun with distance traveled up to arrow_max_stun.
---
---**In-game check:** right: `value` to `arrow_max_stun` with the distance, up to `arrow_max_stunrange`, by the values in the game (`81` for 100).
---
---It read `distance` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.mirana_arrow.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.mirana_arrow.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for morphling adaptive strike agi.
---@class XHelpers.XAbility.stun_durations.morphling_adaptive_strike_agi
XHelpers.XAbility.stun_durations.morphling_adaptive_strike_agi = {}

---Interpolates Adaptive Strike stun from the owner's strength-to-agility ratio.
---
---**In-game check:** right with a limit: `stun_max` with half more strength than agility, `value` with half of it, by the values in the game (`2.6` for 100). Asked by the name alone, without `strength` and `agility` in `ctx`, it gave NaN.
---
---It read `strength` and `agility` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.morphling_adaptive_strike_agi.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.morphling_adaptive_strike_agi.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for tusk snowball.
---@class XHelpers.XAbility.stun_durations.tusk_snowball
XHelpers.XAbility.stun_durations.tusk_snowball = {}

---Adds stun_duration_bonus per supplied count to Snowball's base stun.
---
---**In-game check:** right: `value` + `stun_duration_bonus` x units inside, by the values in the game (`100.4` for 100).
---
---It read `count` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.tusk_snowball.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.tusk_snowball.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for winter wyvern winters curse.
---@class XHelpers.XAbility.stun_durations.winter_wyvern_winters_curse
XHelpers.XAbility.stun_durations.winter_wyvern_winters_curse = {}

---Adds hero and creep bonuses to Winter's Curse stun, capped at max_duration.
---
---**In-game check:** right: `value` + `bonus_duration_per_hero` x heroes + `bonus_duration_per_creep` x creeps, at most `max_duration`, by the values in the game (`6` for 100).
---
---It read `creep_count` and `hero_count` from `ctx`.
---
---Example `XHelpers.XAbility.stun_durations.winter_wyvern_winters_curse.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.stun_durations.winter_wyvern_winters_curse.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for enchantress little friends.
---@class XHelpers.XAbility.taunt_durations.enchantress_little_friends
XHelpers.XAbility.taunt_durations.enchantress_little_friends = {}

---Calculates Little Friends taunt using creep count, root_per_target and max_root.
---
---**In-game check:** right: `value` + `root_per_target` x creeps, at most `max_root`, by the values in the game (`5` for 100).
---
---It read `creep_count` from `ctx`.
---
---Example `XHelpers.XAbility.taunt_durations.enchantress_little_friends.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.taunt_durations.enchantress_little_friends.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for winter wyvern winters curse.
---@class XHelpers.XAbility.taunt_durations.winter_wyvern_winters_curse
XHelpers.XAbility.taunt_durations.winter_wyvern_winters_curse = {}

---Calculates Winter's Curse taunt from hero and creep counts, capped at max_duration.
---
---**In-game check:** right: `value` + `bonus_duration_per_hero` x heroes + `bonus_duration_per_creep` x creeps, at most `max_duration`, by the values in the game (`6` for 100).
---
---It read `creep_count` and `hero_count` from `ctx`.
---
---Example `XHelpers.XAbility.taunt_durations.winter_wyvern_winters_curse.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.taunt_durations.winter_wyvern_winters_curse.override_value(value, ability, ability_name, level, ctx) end

---Ability-specific adjustments for slardar slithereen crush.
---@class XHelpers.XAbility.true_sight_radiuses.slardar_slithereen_crush
XHelpers.XAbility.true_sight_radiuses.slardar_slithereen_crush = {}

---When Slithereen Crush is available, checks that the owner learned Corrosive Haze before returning the
---detection radius.
---
---**In-game check:** right: `value` with Corrosive Haze learned, else 0 (`100` for 100).
---
---Example `XHelpers.XAbility.true_sight_radiuses.slardar_slithereen_crush.override_value(value, ability, ability_name, level, ctx)`.
---@param value any
---@param ability userdata Ability handle.
---@param ability_name string Internal ability name.
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.XAbility.true_sight_radiuses.slardar_slithereen_crush.override_value(value, ability, ability_name, level, ctx) end
