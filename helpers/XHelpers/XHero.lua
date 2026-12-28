---@meta

---The XHero subtable of XHelpers.
---@class XHelpers.XHero
XHelpers.XHero = {}

---Filters dead heroes and teams, then checks visibility and time since last seen.
---
---**In-game check:** answers, gave `true`, `true`, `nil`.
---
---Example `XHelpers.XHero:_DormantHeroFilter(hero, team_num, team_type, last_seen)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param hero userdata Hero handle.
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@return boolean
---@return boolean|nil
---@return any
function XHelpers.XHero._DormantHeroFilter(self, hero, team_num, team_type, last_seen) end

---Maps players to assigned heroes, skipping players without a hero.
---
---**In-game check:** right. Same as as many entries as there are players with a hero (3,103 of 3,103 looks, 3,103 telling).
---
---Example `XHelpers.XHero:GetAllPlayers()`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@return table
function XHelpers.XHero.GetAllPlayers(self) end

---Maps players to internal hero names using selected_hero_id from team data.
---
---**In-game check:** right with a limit. Same as as many entries as there are players on the two teams (2,782 of 2,784 looks, 2,782 of 2,784 telling). Same as every hero in the match is named (2,782 of 2,784 looks, 2,782 of 2,784 telling).
---
---A table with the players as keys and the names of their heroes as values. It goes by the picks: all names were there from the first look on, also in the first minutes, when the client knew only five to eight heroes. In a demo game it was a moment behind in two of 134 looks, while the menu brought heroes in and took them out. A good way to know the enemy's heroes before you have seen them. It differed only in the third of the four demo games of 28 December, and agreed in all 566 looks since.
---
---Example `XHelpers.XHero:GetAllPlayersHeroNames()`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@return table
function XHelpers.XHero.GetAllPlayersHeroNames(self) end

---Returns the visible hero's position or uses a teleport start and saved position for hidden heroes.
---
---**In-game check:** differs in some looks. Closest to `Entity.GetAbsOrigin` (64,770 of 65,502 looks, 64,770 of 65,502 telling). For a hero out of sight: `Hero.GetLastMaphackPos` (1,169 of 1,175 looks, 1,150 of 1,156 telling).
---
---For a hero in the fog it is the place where the framework had it last. In all but a few looks that is the place of `Hero.GetLastMaphackPos`, and where the two differ the documented one was right. All six looks of that kind were at a Nature's Prophet, who teleports across the map, with 3,900 to 15,400 units between the two places. In the same match a hero came back into sight seven times where they differed, each time within 150 units of the documented place and more than 1,000 away from this one. It is not a forecast. In the matches of 24 December half of the heroes who came back into sight stood more than 356 units away from it after less than 3 seconds in the fog, 492 after 3 to 10 seconds, and 1,243 after more. On 26 December it was 322, 648 and 632 units. It can be nil. `Entity.GetAbsOrigin`, which the table holds it against, is often another place, and for some heroes it gave the middle of the map. It differed on four days up to 24 December, and agreed in all 29,745 looks since, 29,739 of them telling. Use instead: `Hero.GetLastMaphackPos` for a hero in the fog.
---
---Example `XHelpers.XHero:GetDormantPosition(hero)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param hero userdata Hero handle.
---@return Vector|nil
function XHelpers.XHero.GetDormantPosition(self, hero) end

---Returns elapsed time since the recorded loss of visibility, or nil without a record.
---
---**In-game check:** differs in some looks. Closest to the seconds since the probe last saw the hero (1,032 of 1,458 looks, 1,032 of 1,458 telling). Closest to `nil` for a hero in sight (1,978 of 1,978 looks, none telling).
---
---The seconds since the framework last had the hero, which can be later than the last time you saw it: about seven of ten looks at hidden heroes were within half a second of our own clock, and in the others it was shorter, such as 2.1 for 15.0 seconds. On 24 and 26 December it was right within a second for 446 of the 480 returns into sight that were written down. It goes with the place that `GetDormantPosition` gives. nil for a hero in sight. The timer starts again when the scripts are reloaded.
---
---Example `XHelpers.XHero:GetDormantTime(hero)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param hero userdata Hero handle.
---@return number|nil
function XHelpers.XHero.GetDormantTime(self, hero) end

---Looks up the supplied ability names on the local hero.
---
---**In-game check:** right: the ability that `NPC.GetAbility` gives, and in the second table the name the hero does not have, 1,582 of 1,582.
---
---Example `XHelpers.XHero:GetLocalHeroAbilitiesByName(...)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return table
---@return table
function XHelpers.XHero.GetLocalHeroAbilitiesByName(self, ...) end

---Lists additional abilities a hero could obtain, using special rules for Rubick and Morphling.
---
---**In-game check:** answers, gave an empty table.
---
---Empty for Queen of Pain, Sniper, Grimstroke, Legion Commander, Ancient Apparition and Arc Warden. It is for heroes who can get the spells of others, such as Rubick and Morphling.
---
---Example `XHelpers.XHero:GetPossibleAdditionalAbilities(hero_name, team_type, ignore_players)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@param team_type integer Team relation filter.
---@param ignore_players boolean
---@return table
function XHelpers.XHero.GetPossibleAdditionalAbilities(self, hero_name, team_type, ignore_players) end

---Lists spells Morphling can copy, filtered by team and excluded players.
---
---**In-game check:** answers, gave a table, with this many entries: `5`: 2,183, `1`: 830, `3`: 82, `4`: 5, others 3.
---
---One entry for each enemy hero, as in `GetPossibleRubickSpells`. What is in them was not written down.
---
---Example `XHelpers.XHero:GetPossibleMorphlingSpells(team_type, ignore_players)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param team_type integer Team relation filter.
---@param ignore_players boolean
---@return table
function XHelpers.XHero.GetPossibleMorphlingSpells(self, team_type, ignore_players) end

---Lists spells Rubick can steal from selected teams, skipping excluded players.
---
---**In-game check:** answers, gave a table, with this many entries: `5`: 2,183, `1`: 830, `3`: 82, `4`: 5, others 3.
---
---One entry for each enemy hero: five in a match, and one to five in a demo game as heroes came and went. In a few looks at a match there were four, and in one match of 27 December three for most of the game. What is in them was not written down.
---
---Example `XHelpers.XHero:GetPossibleRubickSpells(team_type, ignore_players)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param team_type integer Team relation filter.
---@param ignore_players boolean
---@return table
function XHelpers.XHero.GetPossibleRubickSpells(self, team_type, ignore_players) end

---Returns heroes inside a cone defined by its starting and ending widths.
---
---**In-game check:** answers, gave a table of 0: 210, a table of 1: 135, a table of 2: 52, a table of 3: 3, others 4.
---
---Example `XHelpers.XHero:InCone(start_pos, end_pos, start_radius, end_radius, team_num, team_type, last_seen, filter)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param start_pos Vector
---@param end_pos Vector
---@param start_radius number
---@param end_radius number
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param filter any
---@return table
function XHelpers.XHero.InCone(self, start_pos, end_pos, start_radius, end_radius, team_num, team_type, last_seen, filter) end

---Collects heroes separately for each cone using direction, length, width and visibility conditions.
---
---**In-game check:** right: the enemy hero in front of us was in the list.
---
---Example `XHelpers.XHero:InCones(cones, team_num, team_type, last_seen, filter, unique)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param cones any
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen? any
---@param filter? any
---@param unique? boolean
---@return table
function XHelpers.XHero.InCones(self, cones, team_num, team_type, last_seen, filter, unique) end

---Calls InRadiuses for one circular area and returns the first list.
---
---**In-game check:** differs in some looks. Closest to those in the circle that are in sight, and those out of sight whose `Hero.GetLastMaphackPos` lies in it (5,094 of 5,247 looks, 1,943 of 2,015 telling). With `last_seen` 3: those in the circle that are in sight, or that went out of sight less than 3 seconds ago (2,715 of 2,781 looks, 1,128 of 1,165 telling).
---
---It counts heroes in the fog too, by the place where the library had them last (`GetDormantPosition`), so it can have more than you see. That fits nearly every look of 24 December, 1,209 of 1,245. In about one look in thirty it fits none of our counts, mostly with one more, such as 1 with nobody there. With `last_seen` 3 it never had fewer than those in sight. The definitions declare a number and describe a list, and `InRadiuses` does give lists. The probe counts the units in a list, so its lines do not tell the two apart: look at the answer once before you build on it. It differed on five days up to 28 December, and agreed in all 74 looks of the demo game since, 60 of them telling. Use instead: `my_hero:enemy_heroes_in_radius(radius, true, true)`, which was right in every look.
---
---Example `XHelpers.XHero:InRadius(position, radius, team_num, team_type, last_seen, filter)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen any
---@param filter any
---@return number
function XHelpers.XHero.InRadius(self, position, radius, team_num, team_type, last_seen, filter) end

---Collects heroes for each circular area, accounting for team and visibility.
---
---**In-game check:** differs in some looks. The first circle: those alive in the circle, in the fog or not, illusions included (2,630 of 2,822 looks, 1,260 of 1,393 telling). The second circle: those alive in the circle, in the fog or not, illusions included (2,728 of 2,822 looks, 1,334 of 1,398 telling).
---
---As `InRadius`, for several circles in one call. It gives one list for each circle. It differed on five days up to 28 December, and agreed in all 60 looks of the demo game since. Use instead: `my_hero:enemy_heroes_in_radius(radius, true, true)`, which was right in every look.
---
---Example `XHelpers.XHero:InRadiuses(positions, radiuses, team_num, team_type, last_seen, filter, unique)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param positions any
---@param radiuses any
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen? any
---@param filter? any
---@param unique? boolean
---@return table
function XHelpers.XHero.InRadiuses(self, positions, radiuses, team_num, team_type, last_seen, filter, unique) end

---Finds heroes inside a rotated square, optionally using saved positions for hidden heroes.
---
---**In-game check:** differs in some looks. Closest to those in sight within 300 on both axes (2,823 of 3,103 looks, 353 of 454 telling).
---
---What its size and its angle mean is not settled. Asked for a size of 600, neither a circle of 600 nor a square with 600 or 300 to each side fits all looks.
---
---Example `XHelpers.XHero:InSquare(position, radius, angle, team_num, team_type, last_seen, filter)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param angle number
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen? any
---@param filter? any
---@return table
function XHelpers.XHero.InSquare(self, position, radius, angle, team_num, team_type, last_seen, filter) end

---Checks whether at least one eligible hero is inside a circle.
---
---**In-game check:** differs in some looks. Closest to those alive in the circle, in the fog or not, illusions included (2,990 of 3,103 looks, 1,340 of 1,395 telling).
---
---It goes by the same places as `InRadius`. In about one look in fifty it said yes with nobody there by any count of ours, and a few times no for a hidden enemy who did stand there. It never said no while an enemy in sight stood there. It differed on five days up to 28 December, and agreed in all 37 looks of the demo game since, 30 of them telling.
---
---Example `XHelpers.XHero:IsInRadius(position, radius, team_num, team_type, last_seen, filter)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param radius number Radius around the center point.
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen? any
---@param filter? any
---@return boolean
function XHelpers.XHero.IsInRadius(self, position, radius, team_num, team_type, last_seen, filter) end

---Returns one boolean per center indicating whether any hero passed the filters.
---
---**In-game check:** differs in some looks. The first circle: those alive in the circle, in the fog or not, illusions included (2,709 of 2,822 looks, 1,339 of 1,394 telling). The second circle: those alive in the circle, in the fog or not, illusions included (2,781 of 2,822 looks, 1,389 of 1,399 telling).
---
---A yes when somebody stands in one of the circles. As `IsInRadius` it sometimes said yes with nobody there. It differed on five days up to 28 December, and agreed in all 60 looks of the demo game since.
---
---Example `XHelpers.XHero:IsInRadiuses(positions, radiuses, team_num, team_type, last_seen, filter)`.
---@param self XHelpers.XHero Receiver supplied automatically by the colon call syntax.
---@param positions any
---@param radiuses any
---@param team_num integer
---@param team_type integer Team relation filter.
---@param last_seen? any
---@param filter? any
---@return boolean
function XHelpers.XHero.IsInRadiuses(self, positions, radiuses, team_num, team_type, last_seen, filter) end
