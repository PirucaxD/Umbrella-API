---@meta

---Adds unit state checks and property queries.
---@class XHelpers.XNPC
XHelpers.XNPC = {}

---Reads default autoattack behavior by the unit's internal name.
---
---**In-game check:** answers, gave `true`.
---
---Example `XHelpers.XNPC:AutoAttacksByDefault(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.AutoAttacksByDefault(self, npc) end

---Builds routes to a point or its surrounding range, excluding specified units from the obstacle map.
---
---**In-game check:** right: a path that ends at the goal.
---
---Example `XHelpers.XNPC:BuildPathsToPosition(npc, position, distance, delta, excluded_npcs)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param position Vector Position in the coordinate space used by this method.
---@param distance number
---@param delta any
---@param excluded_npcs? any
---@return table
---@return table
function XHelpers.XNPC.BuildPathsToPosition(self, npc, position, distance, delta, excluded_npcs) end

---Checks health and mana recovery, including Io's tethered partner when applicable. Returns availability and
---blocking flags for each resource.
---
---**In-game check:** right with a limit. Same as `Entity.GetHealth` is below `Entity.GetMaxHealth`, and healing is not disabled (48,186 of 48,230 looks, 30,041 telling). The second result: the modifier property DISABLE_HEALING is above 0 (48,230 of 48,230 looks, 251 telling). The third result: `NPC.GetMana` is below `NPC.GetMaxMana` (48,216 of 48,230 looks, 34,346 telling).
---
---It gives four values. The first is a yes when health is below its maximum and healing is not disabled, the second when healing is disabled, the third when mana is below its maximum. The fourth never was a yes. By its place it says that mana can not come back, which is a guess. All looks that differ are at an Io: by the definitions the partner on his Tether counts too, unless `ignore_tether` is `true`. It differed only in two of the six matches of 23 December, and agreed in all 120,219 looks since, 53,152 of them telling.
---
---**Correction:** One return is declared. It gives four.
---
---Example `XHelpers.XNPC:CanHeal(npc, mode, ignore_tether)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param mode? any
---@param ignore_tether? boolean
---@return boolean
---@return boolean
---@return boolean
---@return boolean
function XHelpers.XNPC.CanHeal(self, npc, mode, ignore_tether) end

---Checks flight or a state allowing movement through trees.
---
---**In-game check:** right. Same as a flying state or ALLOW_PATHING_THROUGH_TREES (98,913 of 98,913 looks, 3,112 telling).
---
---Example `XHelpers.XNPC:CanPathThroughTrees(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.CanPathThroughTrees(self, npc) end

---Estimates upcoming buff removal from active modifiers and incoming projectiles.
---
---**In-game check:** answers, gave `false`: 55,923, `true`: 35.
---
---A yes is rare: two in the first match of 24 December, 25 in the matches of the 27th and eight in a demo game of the 28th. For which units was not written down.
---
---Example `XHelpers.XNPC:DispelsBuffs(npc, strong, duration, after)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param strong any
---@param duration number Effect duration.
---@param after? any
---@return boolean
function XHelpers.XNPC.DispelsBuffs(self, npc, strong, duration, after) end

---Estimates upcoming debuff removal using dispel sources and timing, including Dark Pact.
---
---**In-game check:** answers, gave `false`: 66,883, `true`: 94.
---
---Example `XHelpers.XNPC:DispelsDebuffs(npc, strong, duration, after)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param strong any
---@param duration number Effect duration.
---@param after? any
---@return boolean
function XHelpers.XNPC.DispelsDebuffs(self, npc, strong, duration, after) end

---Returns abilities found by name and a separate set of unresolved names.
---
---**In-game check:** our calls raised an error.
---
---It fails inside the library in every call, with one name, with two and with a list of names ("attempt to get length of a number value (local 'ability_names_co..."). The same call works on your own hero through `XHero`. Use instead: `XHelpers.XHero:GetLocalHeroAbilitiesByName` for your own hero, `NPC.GetAbility` for others.
---
---Example `XHelpers.XNPC:GetAbilitiesByName(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param ... any
---@return table
---@return any
function XHelpers.XNPC.GetAbilitiesByName(self, npc, ...) end

---Reads automatic target acquisition range from m_iAcquisitionRange, defaulting to zero.
---
---**In-game check:** answers, gave `600`: 43,926, `800`: 39,580, `500`: 8,140, `300`: 1,916, others 2,590.
---
---800 for Lion, and between 250 and 950 for the units of the matches. Nothing documented to hold it against.
---
---Example `XHelpers.XNPC:GetAttackAcquisitionRange(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetAttackAcquisitionRange(self, npc) end

---Looks up attack backswing duration by internal unit name.
---
---**In-game check:** differs in some looks. Closest to how long the attack animation goes on after the launch.
---
---A look into a list by unit name, and 0.3 for everybody without an entry. Lion got 0.3, and his attack animation really went on for 0.48 seconds.
---
---Example `XHelpers.XNPC:GetAttackBackswingTime(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetAttackBackswingTime(self, npc) end

---Reads the current attack type from m_iAttackCapabilities.
---
---**In-game check:** right with a limit. Same as 2 for a ranged unit and 1 for a melee one (`NPC.IsRanged`) (96,238 of 96,245 looks, 96,238 of 96,245 telling).
---
---It said 0 seven times: three times for a unit without a name, probably the stash for neutral items, twice for a neutral creep (`neutral_polar_furbolg_champion`, `neutral_black_dragon`), and once each for a siege creep and a ranged lane creep. It differed on five days up to 28 December, and agreed in all 728 looks of the demo game since.
---
---Example `XHelpers.XNPC:GetAttackCapability(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetAttackCapability(self, npc) end

---Estimates the autoattack target from location, team, acquisition range and hull size.
---
---**In-game check:** answers, gave an object: 15,345, `nil`: 10,821.
---
---The unit that this one would attack by itself, or nil. It works with the unit alone. With the unit and `false` it raised an error inside the library. `LIB_DAMAGE_PREDICTION:find_target` answers a similar question by the way the unit faces.
---
---**Correction:** Called as declared, with a unit and `false`, it raises an error inside the library.
---
---Example `XHelpers.XNPC:GetAutoAttackTarget(npc, ignore_neutrals_override)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param ignore_neutrals_override? boolean
---@return userdata|nil
function XHelpers.XNPC.GetAutoAttackTarget(self, npc, ignore_neutrals_override) end

---Returns the channeled ability or, if absent, the channeled item.
---
---**In-game check:** differs in some looks. Closest to the ability in its channel, or else the item (63,069 of 63,070 looks, 1,383 telling).
---
---`NPC.GetChannellingAbility` does not see a teleport, this one does. Once it still gave an item in the moment of arrival: a Techies on 28 December, whose last scroll was used up. It differed once, in one of the two matches of 28 December, and agreed in all 625 looks of the demo game since, 24 of them telling.
---
---Example `XHelpers.XNPC:GetChannellingAbilityOrItem(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return userdata|nil
function XHelpers.XNPC.GetChannellingAbilityOrItem(self, npc) end

---Finds the item currently being channeled.
---
---**In-game check:** differs in some looks. Closest to the item of the unit that is in its channel (62,958 of 62,959 looks, 518 telling).
---
---It gives the Town Portal Scroll of a hero who teleports, which `NPC.GetChannellingAbility` does not. On 27 December it still gave the scroll of an Axe who arrived in that very moment and had no scroll left. It differed once, in the third of the five matches of 27 December, and agreed in all 14,821 looks since, 99 of them telling.
---
---Example `XHelpers.XNPC:GetChannellingItem(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return userdata|nil
function XHelpers.XNPC.GetChannellingItem(self, npc) end

---Selects daytime or nighttime vision according to the current time of day.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetDayTimeVisionRange` by day and `NPC.GetNightTimeVisionRange` by night (94,678 of 96,261 looks, 94,673 of 96,256 telling).
---
---The day or the night value, by the time of day. Where it fits neither it differs as `GetDayTimeVisionRange` does. It differed on seven days up to 28 December, and agreed in all 728 looks of the demo game since.
---
---Example `XHelpers.XNPC:GetCurrentVisionRange(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetCurrentVisionRange(self, npc) end

---Returns fixed daytime vision from a modifier or the standard NPC value.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetDayTimeVisionRange` (96,504 of 98,897 looks, 96,195 of 98,588 telling).
---
---By its description a vision that a modifier fixes comes first. That fits the misses: 800 against 1800 in the matches in which Arc Warden, Chaos Knight, Sniper, Juggernaut, Techies, Ringmaster and Abaddon had copies of themselves on the map, for a copy of Invoker and for a Rubick on 26 December, and 1 or 500 against 1800 for Monkey King with his soldiers. So it seems to know how far a copy sees. The modifier was not written down, so this is a guess. It differed on seven days up to 28 December, and agreed in all 744 looks of the demo game since, 740 of them telling.
---
---Example `XHelpers.XNPC:GetDayTimeVisionRange(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetDayTimeVisionRange(self, npc) end

---Negates STATUS_RESISTANCE_CASTER to obtain outgoing debuff duration amplification as a percentage.
---
---**In-game check:** right. Same as minus the modifier property STATUS_RESISTANCE_CASTER (55,956 of 55,956 looks, 1,337 telling).
---
---What the unit adds to the time of the debuffs it puts on others, in percent: 15 with the enchantment Timeless, 20 for Lion with his To Hell and Back, 0.3 for each stack of Rubick's Curiosity. 0 for nearly everybody. On 26 December it had something to say for the first time.
---
---Example `XHelpers.XNPC:GetDebuffDurationAmplification(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetDebuffDurationAmplification(self, npc) end

---Combines target resistance and caster amplification into a multiplier for base debuff duration.
---
---**In-game check:** answers, gave `1`: 56,535, `1.150`: 570, `1.200`: 196, `0.840`: 186, others 395.
---
---Multiply the base time of a debuff with it. It is (1 + the bonus of the caster) x (1 - the status resistance of the target), so `GetDebuffDurationAmplification` and `GetStatusResistance` in one number: 1 for nearly everybody, 0.84 for a target with the 16 percent of a Sange and Yasha, 0.25 for one with 75 percent, 1.15 for our own hero with the enchantment Timeless, 0.287 for these two together, and 1.2 for Lion in the demo games, which fits his To Hell and Back. A real stun went by it: Primal Roar lists 4 seconds, and with Timeless 4.47 of the 4.6 were left 0.17 seconds after the hit. It leaves out what lowers the resistance, such as an enemy's Ceremonial Robe, see `GetStatusResistance`. The probe only asked it with our own hero as the caster.
---
---Example `XHelpers.XNPC:GetDebuffDurationMultiplier(npc, target, after, exclude_dispellable)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param target any
---@param after? any
---@param exclude_dispellable? boolean
---@return number
function XHelpers.XNPC.GetDebuffDurationMultiplier(self, npc, target, after, exclude_dispellable) end

---Estimates when debuff immunity will be available from current states, abilities and items.
---
---**In-game check:** differs from the documented value in some looks, by a rule we know. Same as the cooldown left of Black King Bar, and 0 while the unit is debuff immune (3,623 of 3,623 looks, 1,136 telling).
---
---So 0 right after Black King Bar was used does not mean that it is ready. -1 for a unit without one. Use instead: `Ability.GetCooldown` on the item.
---
---Example `XHelpers.XNPC:GetDebuffImmunityCooldown(npc, only_passive)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param only_passive any
---@return number
function XHelpers.XNPC.GetDebuffImmunityCooldown(self, npc, only_passive) end

---Returns the longest remaining flight state duration, clamped to zero.
---
---**In-game check:** right. Same as the time left of the state FLYING (66,973 of 66,973 looks, 167 telling).
---
---Example `XHelpers.XNPC:GetFlyDuration(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetFlyDuration(self, npc) end

---Determines the screen offset for a unit's health bar.
---
---**In-game check:** answers, gave `vec(-54,-37,0),vec(107,8,0)`: 1, `vec(-50,-31,0),vec(99,8,0)`: 1.
---
---Example `XHelpers.XNPC:GetHealthbarPositionCorrection(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return any
---@return any
function XHelpers.XNPC.GetHealthbarPositionCorrection(self, npc) end

---Returns adjusted health bar screen data, increasing the vertical offset by five when barriers are present.
---
---**In-game check:** answers, gave `vec(-54,-37,0),vec(107,8,0)`: 1, `vec(-50,-31,0),vec(99,8,0)`: 1.
---
---Example `XHelpers.XNPC:GetHealthbarScreenData(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return Vec2
---@return any
function XHelpers.XNPC.GetHealthbarScreenData(self, npc) end

---Determines the health bar's screen dimensions for the unit type.
---
---**In-game check:** answers, gave `vec(107,8,0)`: 1, `vec(99,8,0)`: 1.
---
---Example `XHelpers.XNPC:GetHealthbarSize(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return any
function XHelpers.XNPC.GetHealthbarSize(self, npc) end

---Maps HullSize categories to numeric collision sizes.
---
---**In-game check:** answers: 0, 1, 4, 3, 4, 5, 6, 7 and 18 for the hull sizes 0 to 8.
---
---Example `XHelpers.XNPC.GetHullCollisionSize(hull_size)`.
---@param hull_size any
---@return number
function XHelpers.XNPC.GetHullCollisionSize(hull_size) end

---Returns remaining invisibility time or zero when absent.
---
---**In-game check:** right. Same as the time left of the state INVISIBLE (66,972 of 66,972 looks, 2,369 telling).
---
---Example `XHelpers.XNPC:GetInvisibilityDuration(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetInvisibilityDuration(self, npc) end

---Lists learned talents by internal name or, optionally, by index.
---
---**In-game check:** right with a limit. Same as as many entries as the hero has talents with a level above 0 (5,589 of 5,595 looks, 2,789 of 2,795 telling).
---
---Only the number of the entries was held against the documented API. It gave none for Lone Druid's bear, who had one. It differed only in two of the five games of 24 December, and agreed in all 2,902 looks since, 1,460 of them telling.
---
---Example `XHelpers.XNPC:GetLearnedTalents(npc, return_numbers)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param return_numbers? any
---@return table
function XHelpers.XNPC.GetLearnedTalents(self, npc, return_numbers) end

---Returns remaining lifetime from a lifetime modifier. Returns nothing when absent.
---
---**In-game check:** answers, gave `nil`: 8,958, `11.667`: 2, `18.567`: 2, `36.967`: 1, others 253.
---
---The time left of a summon, for example 36.967. nil for a unit that does not run out.
---
---**Correction:** The declared return is `number`. It is nil for a unit without a limited life.
---
---Example `XHelpers.XNPC:GetLifeTime(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number|nil
function XHelpers.XNPC.GetLifeTime(self, npc) end

---Finds the first active modifier in the list of lifetime-limiting effects.
---
---**In-game check:** answers, gave `nil`: 8,958, an object: 331.
---
---Example `XHelpers.XNPC:GetLifeTimeModifier(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return userdata|nil
function XHelpers.XNPC.GetLifeTimeModifier(self, npc) end

---Reads the current movement type from m_iMoveCapabilities.
---
---**In-game check:** answers, gave `1`.
---
---Example `XHelpers.XNPC:GetMovementCapability(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetMovementCapability(self, npc) end

---Returns fixed nighttime vision from a modifier or the standard NPC value.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetNightTimeVisionRange` (96,473 of 98,894 looks, 96,164 of 98,585 telling).
---
---As `GetDayTimeVisionRange`: the misses are the same looks, for example 1 against 800 for Monkey King and for a Hoodwink, who has a decoy, and 400 against 800 for copies of heroes. A Void Spirit got 1,020 against 800 in a few looks. It differed on seven days up to 28 December, and agreed in all 744 looks of the demo game since, 740 of them telling.
---
---Example `XHelpers.XNPC:GetNightTimeVisionRange(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetNightTimeVisionRange(self, npc) end

---Finds the Nothl Projection using the supplied hero's model.
---
---**In-game check:** answers, gave `nil`.
---
---**Correction:** The declared return is `userdata`. It is nil when there is no projection.
---
---Example `XHelpers.XNPC:GetNothlProjection(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return userdata|nil
function XHelpers.XNPC.GetNothlProjection(self, npc) end

---Uses the last available position for a hidden hero, falling back to Entity.GetOrigin.
---
---**In-game check:** differs in some looks. Closest to `Entity.GetAbsOrigin` (97,185 of 98,847 looks, 97,185 of 98,847 telling).
---
---Its misses are those of `XHelpers.XHero:GetDormantPosition`: for a hero in the fog it gives the place where the framework last had him. It differed on seven days up to 28 December, and agreed in all 743 looks of the demo game since.
---
---Example `XHelpers.XNPC:GetOrigin(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return Vector
function XHelpers.XNPC.GetOrigin(self, npc) end

---Finds the other unit in an active Grimstroke Soulbind using the chain modifier.
---
---**In-game check:** answers, gave `nil`: 66,843, an object: 114.
---
---The other unit in Grimstroke's Soulbind, in all three matches with him. nil for everybody else. With his talent for it the two take 25 percent more spell damage, and `GTD.get_true_damage` counts that.
---
---**Correction:** The declared return is `integer|nil`. It gives the unit itself.
---
---Example `XHelpers.XNPC:GetSoulbindPartner(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return userdata|nil
function XHelpers.XNPC.GetSoulbindPartner(self, npc) end

---Estimates spell block availability from protective abilities and items.
---
---**In-game check:** right. Same as the cooldown left of Linken's Sphere (415 of 415 looks, 53 telling).
---
---It tells when a broken Linken's Sphere is back. -1 for a unit without one.
---
---Example `XHelpers.XNPC:GetSpellBlockCooldown(npc, only_passive)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param only_passive any
---@return number
function XHelpers.XNPC.GetSpellBlockCooldown(self, npc, only_passive) end

---Counts sources of spell block from active modifiers and items.
---
---**In-game check:** answers, gave `0`: 66,655, `1`: 368.
---
---Example `XHelpers.XNPC:GetSpellBlockCount(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetSpellBlockCount(self, npc) end

---Estimates remaining spell block duration. Returns −1 without protection.
---
---**In-game check:** answers, gave `-1`: 66,954, `0.600`: 2, `13.833`: 1, `13.633`: 1, others 8.
---
----1 for "nothing on".
---
---Example `XHelpers.XNPC:GetSpellBlockDuration(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetSpellBlockDuration(self, npc) end

---Estimates spell reflection availability from defensive abilities and items.
---
---**In-game check:** differs in some looks. Closest to the cooldown left of the unit's Counterspell or Lotus Orb (367 of 387 looks, 48 of 68 telling).
---
----1 for a unit without one. 0 does not mean that it is ready: it also said 0 while a Lotus Orb or Anti-Mage's Counterspell was up, once with 11.7 seconds left on the orb. Every miss that was written out was that. Otherwise it was the cooldown left of the spell or the item, also for Spirit Breaker's Planar Pocket. Use instead: `Ability.GetCooldown` on the spell or item.
---
---Example `XHelpers.XNPC:GetSpellReflectCooldown(npc, only_passive)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param only_passive any
---@return number
function XHelpers.XNPC.GetSpellReflectCooldown(self, npc, only_passive) end

---Determines remaining reflection time from active modifiers such as Counterspell and Lotus Orb.
---
---**In-game check:** right with a limit. Same as the longest time left of Lotus Orb and Counterspell, -1 for none (62,950 of 62,951 looks, 62,950 of 62,951 telling).
---
----1 for "nothing on". It gave the time left of each Lotus Orb that was up, and of Anti-Mage's Counterspell. Once it said -0.033 for one that had just run out, so ask for more than 0. It differed once, in the first of the five games of 24 December, and agreed in all 37,631 looks since.
---
---Example `XHelpers.XNPC:GetSpellReflectDuration(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number
function XHelpers.XNPC.GetSpellReflectDuration(self, npc) end

---Calculates status resistance as a percentage, accounting for stacking rules, delay and dispel type.
---
---**In-game check:** differs in some looks. Closest to both kinds of status resistance in percent, without a part that takes some away (67,074 of 67,085 looks, 571 of 1,191 telling).
---
---In percent: 16 with a Sange and Yasha, 11 or 13 with the enchantment Titanic, 20 for a Night Stalker, 50 and 75 for Ursa in his Enrage, 75 under an Aeon Disk. It cuts off what is behind the point: 16 for a Tiny with 16.58. What lowers the resistance is not in it. Under the aura of an enemy's Ceremonial Robe (`modifier_ceremonial_robe_aura`) it said 0 where the documented property says -10, in all 268 looks of 26 and all 31 of 28 December, and on 23 December it said 75 for a Ringmaster under his Aeon Disk, where the game said 65. Once it said 0 for an Ursa in the last moment of his Enrage, when the game still said 50. It differed on six days up to 28 December, and agreed in all 625 looks of the demo game since, 3 of them telling. Use instead: `NPC.GetModifierProperty` with MODIFIER_PROPERTY_STATUS_RESISTANCE and with MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING, added up, when somebody carries a Ceremonial Robe.
---
---Example `XHelpers.XNPC:GetStatusResistance(npc, after, exclude_dispellable)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param after? any
---@param exclude_dispellable? boolean
---@return number
function XHelpers.XNPC.GetStatusResistance(self, npc, after, exclude_dispellable) end

---Estimates turn time for an angle using the unit's current turn rate and action mode.
---
---**In-game check:** differs in some looks. Closest to 0.03 x angle (in radians) / turn rate (26,921 of 67,082 looks, 26,921 of 67,082 telling).
---
---The angle is in degrees. Up to 23 December it was 0.03 x angle / turn rate, with the angle in radians, in all 26,921 looks. Since 24 December it is another rule: 0.2 seconds for 90 degrees with every hero, at turn rates of 0.6, 0.7, 0.8 and 0.9, where the old one gives 0.079, 0.067, 0.059 and 0.052. So the turn rate does not count any more. For other angles see `RGetTurnTime`. Use instead: `NPC.GetTimeToFacePosition`, for a unit with its place: `Entity.GetAbsOrigin(unit)`.
---
---Example `XHelpers.XNPC:GetTurnTime(npc, angle, check_type)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param angle number
---@param check_type? any
---@return number
function XHelpers.XNPC.GetTurnTime(self, npc, angle, check_type) end

---Maps a UF_RESULT rejection code to a localized targeting error.
---
---**In-game check:** answers: `Ability_Can't_Target_Allies` for 1, `Ability_Can't_Target_Enemies` for 2, and an empty text for 0.
---
---The name of the text that the game shows. Hand it what `UnitFilter` gives.
---
---Example `XHelpers.XNPC.GetUFResultErrorMessage(uf_result)`.
---@param uf_result any
---@return string
function XHelpers.XNPC.GetUFResultErrorMessage(uf_result) end

---Classifies the entity using UnitTypeFlags for heroes, creeps, buildings and other types.
---
---**In-game check:** differs in some looks. Closest to `NPC.GetUnitType` (77,300 of 98,887 looks, 77,142 of 98,729 telling).
---
---It gives one flag: 1024 for a lane creep, where `NPC.GetUnitType` gives the whole mask, 1152. Do not compare the two.
---
---Example `XHelpers.XNPC:GetUnitType(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return number|nil
function XHelpers.XNPC.GetUnitType(self, npc) end

---Checks both ordinary flight and flight used only for pathfinding.
---
---**In-game check:** right. Same as the state FLYING or FLYING_FOR_PATHING_PURPOSES_ONLY (98,915 of 98,915 looks, 2,425 telling).
---
---Example `XHelpers.XNPC:HasFlying(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.HasFlying(self, npc) end

---Checks whether the named talent exists and has a positive level.
---
---**In-game check:** right with a limit. Same as the talent has a level above 0 (13,010 of 13,011 looks, 4,194 telling).
---
---The one that differs was a yes for Faceless Void's `special_bonus_attributes` at level 0. By its name that is the entry for the attribute points and no talent of his tree. It differed once, in the first of the three demo games of 27 December, and agreed in all 5,310 looks since, 1,497 of them telling.
---
---Example `XHelpers.XNPC:HasTalent(npc, ability_name)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param ability_name string Internal ability name.
---@return boolean
function XHelpers.XNPC.HasTalent(self, npc, ability_name) end

---Returns units in one cone, filtered by team, type and visibility.
---
---**In-game check:** differs in some looks. The hero it ends at: the hero the cone ends at is in the list (4,348 of 4,375 looks, 4,348 of 4,375 telling). The other heroes: in the list when it stands well inside the cone, and not when it stands well outside (5,943 of 5,959 looks, 373 telling).
---
---A cone from your hero to a target. The target was missing in 20 looks of the matches of 23 December. 18 of those were at an illusion, so it leaves some illusions out. In 9 looks it held a hero who stood outside of the cone by our own count. Neither happened on 24 December. On 26 and 27 December the target was missing three times more, a Zeus, an Arc Warden and an Undying who were no illusions. A hero from outside was in the list twice in those two days. It differed on four days up to 28 December, and agreed in all 85 looks of the demo game since, 82 of them telling.
---
---Example `XHelpers.XNPC:InCone(start_pos, end_pos, start_radius, end_radius, team_num, team_type, last_seen, unit_type_flags, filter)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param start_pos Vector
---@param end_pos Vector
---@param start_radius number
---@param end_radius number
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param unit_type_flags integer
---@param filter? any
---@return table
function XHelpers.XNPC.InCone(self, start_pos, end_pos, start_radius, end_radius, team_num, team_type, last_seen, unit_type_flags, filter) end

---Collects units per cone, accounting for varying width, unit types and additional filters.
---
---**In-game check:** right: the enemy hero in front of us was in the list.
---
---Example `XHelpers.XNPC:InCones(cones, team_num, team_type, last_seen, unit_type_flags, filter, unique)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param cones any
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param unit_type_flags integer
---@param filter? any
---@param unique? boolean
---@return table
function XHelpers.XNPC.InCones(self, cones, team_num, team_type, last_seen, unit_type_flags, filter, unique) end

---Calls InRadiuses to collect units in one circular area.
---
---**In-game check:** differs in some looks. Heroes only: those alive in the circle, in the fog or not, without illusions (1,661 of 3,103 looks, 114 of 1,373 telling). All kinds of units: those in sight with their hull in the circle, illusions included (1,680 of 3,103 looks, 893 of 2,251 telling).
---
---A list of units, counted from 1. Do not count what it gives: an enemy hero in sight stands in it twice, so it gave 2 for 1, 4 for 2, 6 for 3 and 8 for 4. With an enemy hero in sight in the circle the count was wrong every time. Creeps stand in it once, and so do heroes in the fog, by the place where the library had them last, and now and then a dead one. Asked for heroes only it can still hold units that are none: in two matches of 24 December about every fourth list that was written out had some, up to eight. Go through the list, skip a unit you have had already, and ask each one whether it is a hero, alive and in sight. For heroes that explains nearly every miss: since 24 December the probe writes down what is in the lists. Asked for all kinds of units it can also lack one that we counted. Use instead: `my_hero:enemy_heroes_in_radius(radius, true, true)` for heroes.
---
---**Correction:** The declared return is `number`. It gives a list.
---
---Example `XHelpers.XNPC:InRadius(position, radius, team_num, team_type, last_seen, unit_type_flags, filter)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param unit_type_flags integer
---@param filter any
---@return table
function XHelpers.XNPC.InRadius(self, position, radius, team_num, team_type, last_seen, unit_type_flags, filter) end

---Collects units for each circle using hull size, visibility, team and type filters.
---
---**In-game check:** differs in some looks. The first circle: those alive in the circle, in the fog or not, without illusions (1,414 of 2,822 looks, 114 of 1,371 telling). The second circle: those alive in the circle, in the fog or not, illusions included (1,372 of 2,822 looks, 33 of 1,402 telling).
---
---As `InRadius`, for several circles in one call: one list for each circle, again with the heroes in sight twice. Use instead: `my_hero:enemy_heroes_in_radius(radius, true, true)` for heroes.
---
---Example `XHelpers.XNPC:InRadiuses(positions, radiuses, team_num, team_type, last_seen, unit_type_flags, filter, unique)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param positions any
---@param radiuses any
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param unit_type_flags integer
---@param filter? any
---@param unique? boolean
---@return table
function XHelpers.XNPC.InRadiuses(self, positions, radiuses, team_num, team_type, last_seen, unit_type_flags, filter, unique) end

---Collects units inside a rotated square using team, type and additional filters.
---
---**In-game check:** differs in some looks. Closest to those in sight within 300 on both axes (2,645 of 3,103 looks, 275 of 452 telling).
---
---As `XHelpers.XHero:InSquare`: what its size and its angle mean is not settled.
---
---Example `XHelpers.XNPC:InSquare(position, radius, angle, team_num, team_type, last_seen, unit_type_flags, filter)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param angle number
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param unit_type_flags integer
---@param filter? any
---@return table
function XHelpers.XNPC.InSquare(self, position, radius, angle, team_num, team_type, last_seen, unit_type_flags, filter) end

---Checks specifically for Anti-Mage's Counterspell modifier.
---
---**In-game check:** right. Same as `modifier_antimage_counterspell` is on the unit (67,089 of 67,089 looks, 5 telling).
---
---It says yes under Anti-Mage's Counterspell. It said no for a hero whose Linken's Sphere was ready, in every look at one.
---
---Example `XHelpers.XNPC:IsAbsorbsSpells(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsAbsorbsSpells(self, npc) end

---Recognizes Elder Titan's Ancestral Spirit by class.
---
---**In-game check:** answers, gave `false`: 9,286, `true`: 3.
---
---It said yes for Elder Titan's spirit and no for every other unit in our games.
---
---Example `XHelpers.XNPC:IsAncestralSpirit(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsAncestralSpirit(self, npc) end

---Checks the ATTACK_IMMUNE state.
---
---**In-game check:** right. Same as the state ATTACK_IMMUNE (98,933 of 98,933 looks, 3,506 telling).
---
---Example `XHelpers.XNPC:IsAttackImmune(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsAttackImmune(self, npc) end

---Checks autoattack eligibility, excluding invulnerable, attack-immune and pending-spawn units.
---
---**In-game check:** answers, gave `true`.
---
---Example `XHelpers.XNPC:IsAutoAttackable(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsAutoAttackable(self, npc) end

---Checks whether a unit is channeling an ability or item.
---
---**In-game check:** differs in some looks. Closest to channelling an ability or an item (63,073 of 63,074 looks, 1,268 telling).
---
---`NPC.IsChannellingAbility` does not see a teleport, this one does. Once, on 28 December, it still said yes for a hero who arrived in that very moment, when nothing was in its channel any more. It differed once, in one of the two matches of 28 December, and agreed in all 626 looks of the demo game since, 23 of them telling.
---
---Example `XHelpers.XNPC:IsChannellingAbilityOrItem(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsChannellingAbilityOrItem(self, npc) end

---Checks whether a unit is channeling an item.
---
---**In-game check:** differs in some looks. Closest to one of the unit's items is in its channel (62,961 of 62,962 looks, 519 telling).
---
---A teleport is an item in channel. On 27 December it still said yes for an Axe who arrived in that very moment and had no scroll left. It differed once, in the third of the five matches of 27 December, and agreed in all 14,822 looks since, 99 of them telling.
---
---Example `XHelpers.XNPC:IsChannellingItem(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsChannellingItem(self, npc) end

---Recognizes Vengeful Spirit's illusion by its Command Aura modifier.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsCommandAuraIllusion(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsCommandAuraIllusion(self, npc) end

---Recognizes Crystal Maiden's statue by the Crystal Clone modifier.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XNPC:IsCrystalClone(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsCrystalClone(self, npc) end

---Checks the DEBUFF_IMMUNE state.
---
---**In-game check:** right. Same as the state DEBUFF_IMMUNE (98,923 of 98,923 looks, 965 telling).
---
---Example `XHelpers.XNPC:IsDebuffImmune(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsDebuffImmune(self, npc) end

---Checks for stun, hex, nightmare, taunt or fear.
---
---**In-game check:** right. Same as stunned, hexed, nightmared, taunted or feared (98,902 of 98,902 looks, 7,335 telling).
---
---A root, a silence or a disarm is not in it. A nightmare should be, by the description. The only one in our games came together with a stun, so that is open.
---
---Example `XHelpers.XNPC:IsDisabled(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsDisabled(self, npc) end

---Checks whether disarm prevents attacks.
---
---**In-game check:** right. Same as the state DISARMED (98,959 of 98,959 looks, 6,562 telling).
---
---Example `XHelpers.XNPC:IsDisarmed(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsDisarmed(self, npc) end

---Recognizes dominated units by modifier_dominated.
---
---**In-game check:** right. Same as `modifier_dominated` is on the unit (98,902 of 98,902 looks, 22 telling).
---
---Example `XHelpers.XNPC:IsDominated(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsDominated(self, npc) end

---Checks the internal modifier list for dominated hero-like creeps.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsDominatedCreepHero(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsDominatedCreepHero(self, npc) end

---Recognizes Visage familiars by class.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsFamiliar(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsFamiliar(self, npc) end

---Checks whether fear is active.
---
---**In-game check:** right. Same as the state FEARED (98,951 of 98,951 looks, 469 telling).
---
---Example `XHelpers.XNPC:IsFeared(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsFeared(self, npc) end

---Identifies a team's Ancient by the C_DOTA_BaseNPC_Fort class.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XNPC:IsFort(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsFort(self, npc) end

---Checks for a modifier property that disables healing.
---
---**In-game check:** right. Same as the modifier property DISABLE_HEALING is above 0 (66,965 of 66,965 looks, 376 telling).
---
---Example `XHelpers.XNPC:IsHealingDisabled(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsHealingDisabled(self, npc) end

---Checks the HEXED state.
---
---**In-game check:** right. Same as the state HEXED (98,966 of 98,966 looks, 880 telling).
---
---Example `XHelpers.XNPC:IsHexed(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsHexed(self, npc) end

---Recognizes an empty animation name or one containing idle.
---
---**In-game check:** differs in some looks. Closest to neither running nor attacking (88,983 of 96,224 looks, 31,018 of 36,729 telling).
---
---It goes by the name of the animation, so a unit that neither runs nor attacks can still get a no. Use instead: `NPC.IsRunning` and `NPC.IsAttacking`.
---
---Example `XHelpers.XNPC:IsIdle(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsIdle(self, npc) end

---Checks for Lifestealer's Infest effect on the host unit.
---
---**In-game check:** answers, gave `false`: 66,916, `true`: 46.
---
---It said yes in 23 looks, all in one of the matches with a Lifestealer. They were not held against anything.
---
---Example `XHelpers.XNPC:IsInfested(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsInfested(self, npc) end

---Checks for at least one eligible unit in a circle.
---
---**In-game check:** differs in some looks. Closest to those in sight with their hull in the circle, illusions included (3,030 of 3,103 looks, 2,241 of 2,249 telling).
---
---Better than counting the list of `InRadius`. It still said yes with nobody there by any count of ours, in fewer than one look in a hundred. It never said no while an enemy unit in sight stood there. It differed on five days up to 28 December, and agreed in all 37 looks of the demo game since, 30 of them telling.
---
---Example `XHelpers.XNPC:IsInRadius(position, radius, team_num, team_type, last_seen, filter)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen? any
---@param filter? any
---@return boolean
function XHelpers.XNPC.IsInRadius(self, position, radius, team_num, team_type, last_seen, filter) end

---Reports whether each circular area contains an eligible unit.
---
---**In-game check:** differs in some looks. The first circle: those alive in the circle, in the fog or not, illusions included (2,632 of 2,822 looks, 1,343 of 1,394 telling). The second circle: those alive in the circle, in the fog or not, illusions included (2,729 of 2,822 looks, 1,393 of 1,403 telling).
---
---A yes when somebody stands in one of the circles. Better than counting the lists of `InRadiuses`, but it also said yes with nobody there, in about one look in twenty. It never said no while an enemy hero in sight stood there. It differed on five days up to 28 December, and agreed in all 60 looks of the demo game since.
---
---Example `XHelpers.XNPC:IsInRadiuses(positions, radiuses, team_num, team_type, last_seen, unit_type_flags, filter)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param positions any
---@param radiuses any
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param unit_type_flags integer
---@param filter? any
---@return boolean
function XHelpers.XNPC.IsInRadiuses(self, positions, radiuses, team_num, team_type, last_seen, unit_type_flags, filter) end

---Checks the unit's invisibility state.
---
---**In-game check:** right. Same as the state INVISIBLE (98,942 of 98,942 looks, 2,954 telling).
---
---Example `XHelpers.XNPC:IsInvisible(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsInvisible(self, npc) end

---Recognizes Lycan wolves by the npc_dota_lycan_wolf prefix.
---
---**In-game check:** answers, gave `false`: 9,287, `true`: 2.
---
---Yes in two looks, both at a wolf of Lycan (`npc_dota_lycan_wolf4`).
---
---Example `XHelpers.XNPC:IsLycanWolf(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsLycanWolf(self, npc) end

---Checks for mana gain prevention from Anti-Mage's Empowered Mana Break debuff.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsManaGainDisabled(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsManaGainDisabled(self, npc) end

---Identifies a Monkey King soldier by its army modifier.
---
---**In-game check:** answers, gave `false`: 9,265, `true`: 24.
---
---Example `XHelpers.XNPC:IsMonkeyClone(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsMonkeyClone(self, npc) end

---Recognizes Morphling Replicate illusions through LIB_HEROES_DATA or the active modifier.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsMorphlingReplicateIllusion(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsMorphlingReplicateIllusion(self, npc) end

---Checks the MUTED state that prevents item use.
---
---**In-game check:** right. Same as the state MUTED (98,958 of 98,958 looks, 2,417 telling).
---
---Example `XHelpers.XNPC:IsMuted(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsMuted(self, npc) end

---Checks the NIGHTMARED state.
---
---**In-game check:** right. Same as the state NIGHTMARED (98,937 of 98,937 looks, 3 telling).
---
---Example `XHelpers.XNPC:IsNightmared(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsNightmared(self, npc) end

---Identifies Dazzle's projection by the Nothl Projection modifier.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsNothlProjection(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsNothlProjection(self, npc) end

---Recognizes an outpost by the C_DOTA_BaseNPC_Watch_Tower class.
---
---**In-game check:** answers, gave `false`: 9,243, `true`: 46.
---
---Example `XHelpers.XNPC:IsOutpost(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsOutpost(self, npc) end

---Recognizes Templar Assassin's Psionic Trap by class.
---
---**In-game check:** answers, gave `false`: 9,285, `true`: 4.
---
---It said yes for Templar Assassin's trap and no for every other unit in our games.
---
---Example `XHelpers.XNPC:IsPsionicTrap(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsPsionicTrap(self, npc) end

---Checks Mirror Shield protection and other spell reflection modifiers.
---
---**In-game check:** differs in some looks. Closest to an active Lotus Orb, and Counterspell too (67,082 of 67,087 looks, 15 telling).
---
---It says yes for a Lotus Orb and for Anti-Mage's Counterspell. By its description a Mirror Shield counts too, and none came up. All looks that differ are a Counterspell, which the modifier of the orb can not know, so the reading is too narrow and not the answer. The documented `NPC.IsMirrorProtected` is about Mirror Shield alone and said no for both. It differed only in the first of the five games of 24 December, and agreed in all 37,707 looks since, 14 of them telling.
---
---Example `XHelpers.XNPC:IsReflectsSpells(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsReflectsSpells(self, npc) end

---Checks the ROOTED movement restriction.
---
---**In-game check:** right. Same as the state ROOTED (98,965 of 98,965 looks, 3,302 telling).
---
---The state ROOTED alone. `helpers.is_rooted` also says yes for frozen and tethered units.
---
---Example `XHelpers.XNPC:IsRooted(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsRooted(self, npc) end

---Recognizes a team scan by modifier_radar_thinker.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.XNPC:IsScan(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsScan(self, npc) end

---Checks the MAGIC_IMMUNE state.
---
---**In-game check:** right. Same as the state MAGIC_IMMUNE (98,931 of 98,931 looks, 1,038 telling).
---
---Example `XHelpers.XNPC:IsSpellImmune(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsSpellImmune(self, npc) end

---Recognizes Lone Druid's bear by the C_DOTA_Unit_SpiritBear class.
---
---**In-game check:** answers, gave `false`: 9,271, `true`: 18.
---
---It said yes for Lone Druid's bear and no for every other unit in our games.
---
---Example `XHelpers.XNPC:IsSpiritBear(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsSpiritBear(self, npc) end

---Classifies summons while accounting for illusions, neutral units, domination and special cases.
---
---**In-game check:** answers, gave `false`: 8,754, `true`: 535.
---
---It said yes for copies of heroes, which are illusions, the Tempest Double and Monkey King's soldiers, and for Warlock's golem. For the other real summons of our games it said no: Forged Spirits, Wraith King's skeletons, the wards of Shadow Shaman and Venomancer, Beastmaster's boar and hawk. `GetLifeTime` gives a number for those.
---
---Example `XHelpers.XNPC:IsSummoned(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsSummoned(self, npc) end

---Checks the TAUNTED state.
---
---**In-game check:** right. Same as the state TAUNTED (98,949 of 98,949 looks, 693 telling).
---
---Example `XHelpers.XNPC:IsTaunted(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsTaunted(self, npc) end

---Identifies an effect carrier named npc_dota_thinker.
---
---**In-game check:** answers, gave `false`: 9,240, `true`: 49.
---
---Example `XHelpers.XNPC:IsThinker(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsThinker(self, npc) end

---Excludes illusions and special copies such as Tempest Double from real heroes.
---
---**In-game check:** right. Same as a hero that is no illusion (98,840 of 98,840 looks, 60,982 telling).
---
---It says no for illusions and for Arc Warden's Tempest Double. `NPC.IsIllusion` counts the double as an illusion too, so the two never differed.
---
---Example `XHelpers.XNPC:IsTrueHero(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsTrueHero(self, npc) end

---Checks for detection effects, respecting True Sight immunity by default.
---
---**In-game check:** differs in some looks. With `ignore_immune`: `modifier_truesight` is on the unit (81,299 of 81,882 looks, 15,311 telling).
---
---Always pass `true` as `ignore_immune`. Without it the call fails inside the library, which looks for a function of its own that is not there (`IsTrueSightImmune`). It also says yes for a unit under Dust of Appearance (`modifier_item_dustofappearance`), as far as those looks were written out, so it is the better question than the modifier alone. It differed on five days up to 28 December, and agreed in all 742 looks of the demo game since, 11 of them telling.
---
---Example `XHelpers.XNPC:IsTrueSight(npc, ignore_immune)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param ignore_immune boolean
---@return boolean
function XHelpers.XNPC.IsTrueSight(self, npc, ignore_immune) end

---Checks True Sight immunity through the state flag and specific modifiers.
---
---**In-game check:** differs in some looks. Closest to the state TRUESIGHT_IMMUNE (98,903 of 98,918 looks, 1,364 telling).
---
---Now and then it said yes while the state was off: for a Slark in three games, a Skywrath Mage, a Primal Beast, a Pangolier, a Dragon Knight, a Clockwerk, a Shadow Demon and our own Lion. Why is not known. It differed on six days up to 28 December, and agreed in all 9,638 looks since, 104 of them telling.
---
---Example `XHelpers.XNPC:IsTrueSightImmune(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsTrueSightImmune(self, npc) end

---Recognizes Warlock's golem by class.
---
---**In-game check:** answers, gave `false`: 9,287, `true`: 2.
---
---It said yes for Warlock's golem and no for every other unit in our games.
---
---Example `XHelpers.XNPC:IsWarlockGolem(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsWarlockGolem(self, npc) end

---Recognizes the wraith state granted by Wraith King's upgraded Reincarnation.
---
---**In-game check:** answers, gave `false`: 9,286, `true`: 3.
---
---Example `XHelpers.XNPC:IsWraith(npc)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XNPC.IsWraith(self, npc) end

---Reads AutoAttacksByDefault by unit name. Only the string "0" disables default autoattacks.
---
---**In-game check:** answers, for 488 units: `true`: 476, `false`: 12.
---
---Example `XHelpers.XNPC:RAutoAttacksByDefault(unit_name)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@return boolean
function XHelpers.XNPC.RAutoAttacksByDefault(self, unit_name) end

---Looks up attack backswing time by unit name, defaulting to 0.3.
---
---**In-game check:** answers, for 488 units: `0.300`: 414, `0.400`: 20, `0.770`: 8, `1.300`: 6, others 40.
---
---The same list by name: 414 of 488 units got the default of 0.3.
---
---Example `XHelpers.XNPC:RGetAttackBackswingTime(unit_name)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@return number
function XHelpers.XNPC.RGetAttackBackswingTime(self, unit_name) end

---Converts AttackCapabilities in KeyValues to a numeric attack type mask.
---
---**In-game check:** answers, for 488 units: `1`: 185, `2`: 162, `0`: 141.
---
---0 for no attack, 1 for melee and 2 for ranged. It was what the game's file says for all 359 units in it, also for the 43 that take over from another one. Heroes were not held against the file.
---
---Example `XHelpers.XNPC:RGetAttackCapability(unit_name)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@return number
function XHelpers.XNPC.RGetAttackCapability(self, unit_name) end

---Selects a probable autoattack target relative to a position and team using acquisition range and hull
---sizes.
---
---**In-game check:** answers, gave an object: 9,205, `nil`: 7,017.
---
---The same for a place, a team and a range instead of a unit. It found the same target as `GetAutoAttackTarget` in every look that was written out.
---
---**Correction:** The declared return is `userdata`. It is nil when nobody is in reach.
---
---Example `XHelpers.XNPC:RGetAutoAttackTarget(position, team, attack_acquisition_range, hull_size, ignore_neutrals_override)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param team integer Team number.
---@param attack_acquisition_range number
---@param hull_size? any
---@param ignore_neutrals_override? boolean
---@return userdata|nil
function XHelpers.XNPC.RGetAutoAttackTarget(self, position, team, attack_acquisition_range, hull_size, ignore_neutrals_override) end

---Converts MovementCapabilities in KeyValues to a numeric movement type mask.
---
---**In-game check:** answers, for 488 units: `1`: 359, `0`: 107, `2`: 22.
---
---0 for a unit that does not move, 1 for one that walks and 2 for one that flies. It was what the game's file says for all 359 units in it, also for the 43 that take over from another one.
---
---Example `XHelpers.XNPC:RGetMovementCapability(unit_name)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@return number
function XHelpers.XNPC.RGetMovementCapability(self, unit_name) end

---Computes turn time from rate and degrees. The move and attack modes allow a partial turn.
---
---**In-game check:** differs in some looks: 0.03 x angle / turn rate for 45, 90 and 180 degrees up to 23 December, and more than that since.
---
---The angle is in degrees, not in radians. Since 24 December it gives 0.133 seconds for 45 degrees at a turn rate of 1, and 0.200 for 90 and 0.333 for 180 degrees at 0.6. That is two ticks of 1/30 second and one more for every 22.5 degrees, and the 0.2 that `GetTurnTime` gives for 90 degrees fits it at every turn rate we met, from 0.6 to 0.9. The part about the angle is our reading of four numbers, so ask for the angle you need before you build on it. Use instead: `NPC.GetTimeToFacePosition`, for a unit with its place: `Entity.GetAbsOrigin(unit)`.
---
---Example `XHelpers.XNPC.RGetTurnTime(turn_rate, angle, check_type)`.
---@param turn_rate any
---@param angle number
---@param check_type? any
---@return number
function XHelpers.XNPC.RGetTurnTime(turn_rate, angle, check_type) end

---Recognizes internal hero names by the npc_dota_hero_ prefix.
---
---**In-game check:** answers, for 488 units: `false`: 359, `true`: 129.
---
---Example `XHelpers.XNPC:RIsHero(unit_name)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@return boolean
function XHelpers.XNPC.RIsHero(self, unit_name) end

---Checks team, unit type and target flags. Returns a UF_RESULT success or rejection code.
---
---**In-game check:** differs in some looks. Closest to 0 for an enemy hero that is not invulnerable, another number for the rest (58,702 of 58,736 looks, 12,873 of 12,884 telling).
---
---0 means that a spell may be cast on the unit. The other numbers say why not, and `GetUFResultErrorMessage` turns them into the text the game shows. Asked with the enemy team, heroes and no flags. A debuff immune hero gets a 0 too, in every look at one, such as a Lifestealer in his Rage, so it does not tell you whether the spell will do anything to him. The looks that differ are of two kinds. It knows more: a no for a Dawnbreaker in the air, who is out of the game and not invulnerable. And it gave a 0 to a few things that are no heroes: Warlock's Golem, a Storm Brewling, Elder Titan's spirit, Invoker's tornado, Zeus's Nimbus, the invisible helper units of a spell (`thinker`) and twice a lane creep. A no for a Bristleback, a Void Spirit and a Nature's Prophet is open. It differed only in three of the five matches of 27 December, three of the four demo games of 28 December and the two matches of 28 December, and agreed in all 742 looks of the demo game since, 342 of them telling.
---
---Example `XHelpers.XNPC:UnitFilter(npc, target_team, target_type, target_flags, team)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param target_team any
---@param target_type any
---@param target_flags any
---@param team integer Team number.
---@return number
function XHelpers.XNPC.UnitFilter(self, npc, target_team, target_type, target_flags, team) end

---Matches a unit against a UnitTypeFlags mask and returns the corresponding UF_RESULT.
---
---**In-game check:** right with a limit. Same as `NPC.IsHero` (81,638 of 81,832 looks, 55,907 telling).
---
---0 means that the unit is of that kind. Asked for heroes it now and then also gave 0 for something that is none: thinkers, a Poogie, the spirits of Io.
---
---Example `XHelpers.XNPC:UnitTypeFlagsFilter(npc, unit_type_flags)`.
---@param self XHelpers.XNPC Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param unit_type_flags integer
---@return number
function XHelpers.XNPC.UnitTypeFlagsFilter(self, npc, unit_type_flags) end

---Maps a single unit type to a UF_RESULT targeting error.
---
---**In-game check:** answers: 3 for `TYPE_HERO` and 5 for `TYPE_CREEP`.
---
---These are the numbers with which Dota says that a spell can not be cast on heroes, or on creeps.
---
---Example `XHelpers.XNPC.UnitTypeFlagsToUFResult(unit_type_flags)`.
---@param unit_type_flags integer
---@return number
function XHelpers.XNPC.UnitTypeFlagsToUFResult(unit_type_flags) end
