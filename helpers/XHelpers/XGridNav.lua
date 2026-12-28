---@meta

---The XGridNav subtable of XHelpers.
---@class XHelpers.XGridNav
XHelpers.XGridNav = {}

---Builds a unit path accounting for heading, remaining flight time and tree traversal.
---
---**In-game check:** differs in some looks. Closest to within 10 percent of the length of `GridNav.BuildPath` (41 of 638 looks, 39 of 636 telling). With your own place as `origin`: within 10 percent of the length of `GridNav.BuildPath` (24 of 416 looks, 24 of 416 telling). With a unit as `target`: within 10 percent of the length of `GridNav.BuildPath` (397 of 416 looks, 397 of 416 telling).
---
---Hand it the target as a unit. Then it gave a path in 209 of the 212 looks of 24 and 26 December. The three without one were a Dark Willow and a Magnus 1,500 and 2,100 units away, and a Life Stealer right next to our hero. It goes around other units, so it can be longer than the documented one: 869 for 771, and once 4,173 for 2,224. Twice we asked `GridNav.BuildPath` right after it, with a map of the units without the two heroes, and both paths were as long. Hand it the position of a hero and it finds no way in about 19 of 20 looks, also with your own place as `origin`. That hero blocks the place it stands on, which is what we make of the maps in `BuildPathFromStart`. Its list leaves out the place of the unit itself. Use instead: the target itself as a unit, or `XHelpers.XGridNav:BuildPathFromStart` for a place.
---
---Example `XHelpers.XGridNav:BuildPathForNPC(npc, target, custom_npc_map, origin, after)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param target any
---@param custom_npc_map? table
---@param origin? Vector
---@param after? any
---@return Vector[]
function XHelpers.XGridNav.BuildPathForNPC(self, npc, target, custom_npc_map, origin, after) end

---Calls GridNav.BuildPath and prepends the starting point to a nonempty path when missing.
---
---**In-game check:** right. Same as the length of `GridNav.BuildPath`, with the way to its first point (639 of 639 looks, 637 telling). The first point: the place you start from (637 of 637 looks, 637 telling). With a map of the units, without the heroes at both ends: the length of `GridNav.BuildPath` with the same map, with the way to its first point (205 of 205 looks, 205 telling). With a map of the units that holds the target: the length of `GridNav.BuildPath` with the same map, with the way to its first point (9 of 9 looks, 9 telling).
---
---Your start is its first point. The list of `GridNav.BuildPath` began somewhere else in about every third look. To walk around units hand it a map of them: `local map = GridNav.CreateNpcMap({ me, target }, true)`, then the path, then `GridNav.ReleaseNpcMap(map)` in the same update. Leave the heroes at both ends out of the map, because a hero blocks the place it stands on: with the target in the map there was no path in 97 of 105 looks on 24 and 26 December, and without both there was one in 105 of 108.
---
---Example `XHelpers.XGridNav:BuildPathFromStart(start, end_, ignoreTrees, npc_map)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param start any
---@param end_ any
---@param ignoreTrees? any
---@param npc_map? table
---@return Vector[]
function XHelpers.XGridNav.BuildPathFromStart(self, start, end_, ignoreTrees, npc_map) end

---Builds a path, optionally includes its start, then trims the requested distance from its end.
---
---**In-game check:** right. Same as the length of `GridNav.BuildPath`, with the way to its first point, minus the 100 to strip (639 of 639 looks, 597 telling). With a map of the units, without the heroes at both ends: the length of `GridNav.BuildPath` with the same map, with the way to its first point, minus the 100 to strip (205 of 205 looks, 189 telling). With a map of the units that holds the target: the length of `GridNav.BuildPath` with the same map, with the way to its first point, minus the 100 to strip (9 of 9 looks, 9 telling).
---
---Asked to take 100 units off at the start (`from_start` as `true`). Of a path that is shorter than that nothing is left. It takes the same `npc_map` as `BuildPathFromStart`.
---
---Example `XHelpers.XGridNav:BuildPathWithStripped(start, end_, from_start, cut_length, ignoreTrees, npc_map)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param start any
---@param end_ any
---@param from_start any
---@param cut_length any
---@param ignoreTrees? any
---@param npc_map? table
---@return Vector[]
function XHelpers.XGridNav.BuildPathWithStripped(self, start, end_, from_start, cut_length, ignoreTrees, npc_map) end

---Splits a path at a distance. Negative values count back from the end.
---
---**In-game check:** right. The part behind the cut: half as long as the path, for a cut in its middle (416 of 416 looks, 416 telling). The part up to the cut: half as long as the path, for a cut in its middle (416 of 416 looks, 416 telling).
---
---It gives two lists: the way up to the cut, and the rest from there. A path of 200 cut at 150 gave three points and two, with the point at 150 in both. A negative distance counts from the end: -50 made the same cut.
---
---Example `XHelpers.XGridNav:CutPath(path, distance)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param path any
---@param distance number
---@return Vector[]
---@return Vector[]
function XHelpers.XGridNav.CutPath(self, path, distance) end

---Splits a path at the position reachable in the specified time, accounting for velocity and turns.
---
---**In-game check:** right with a limit. On a straight path: as long as speed x time, or the whole path when that is shorter (304 of 304 looks, 304 telling). On a path with corners: not longer than speed x time (112 of 112 looks, 112 telling).
---
---It cuts a path where the unit is after `travel_time` seconds and gives both parts, as `CutPath` does. It wants the same `velocity` as `GetTravelTime`, a vector as long as the speed, and up to 23 December it wanted a `turn_rate` too.
---
---Example `XHelpers.XGridNav:CutPathAtTravelTime(path, travel_time, velocity, turn_rate, move_speed_changes)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param path any
---@param travel_time number
---@param velocity any
---@param turn_rate any
---@param move_speed_changes any
---@return any
---@return table|nil
function XHelpers.XGridNav.CutPathAtTravelTime(self, path, travel_time, velocity, turn_rate, move_speed_changes) end

---Visualizes route diagnostics for a specific unit.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XGridNav:DebugNPCPath(npc, target)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param target any
function XHelpers.XGridNav.DebugNPCPath(self, npc, target) end

---Draws path points and segments for geometry checks.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XGridNav:DebugPath(path, id)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param path any
---@param id any
function XHelpers.XGridNav.DebugPath(self, path, id) end

---Sums travel and turn times along a path. Returns math.huge at zero speed.
---
---**In-game check:** right with a limit. On a straight path: the length of the path / the speed (304 of 304 looks, 304 telling). With a `velocity` the way your hero faces: not less than the length of the path / the speed (416 of 416 looks, 416 telling). On a path with corners: not less than the length of the path / the speed (112 of 112 looks, 112 telling).
---
---`path` is a list of points. `velocity` is a vector: the way the unit moves, as long as its speed, so `GetTravelTime(path, Vector(dx * speed, dy * speed, 0), turn_rate)` with `dx, dy` of length 1. Turns are not in the answer: 2.916 seconds for 1,006 units at 345 with three corners. With a `velocity` that points another way than the path it can be a little more, once 3.160 for 3.127. At speed 0 it is infinity. With a plain number as `velocity` it stops inside the library ("attempt to index a number value (local 'velocity')"). Up to 23 December it did that without a `turn_rate` too, so hand it one.
---
---Example `XHelpers.XGridNav:GetTravelTime(path, velocity, turn_rate, move_speed_changes)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param path any
---@param velocity any
---@param turn_rate any
---@param move_speed_changes any
---@return number
function XHelpers.XGridNav.GetTravelTime(self, path, velocity, turn_rate, move_speed_changes) end

---Calculates travel times and route data for several movement parameter sets.
---
---**In-game check:** our calls raised an error.
---
---By the error it raises it wants a list of paths, which we did not try. The definitions name no parameters, and our two guesses both handed it one single path, once with one velocity and once with a list of two ("attempt to get length of a Vector value (local 'path')"). By its name and its two results it does for several paths what `GetTravelTime` does for one. Use instead: `XHelpers.XGridNav:GetTravelTime`, once for each path.
---
---Example `XHelpers.XGridNav:GetTravelTimes(...)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
---@return any
function XHelpers.XGridNav.GetTravelTimes(self, ...) end

---Searches around a point for traversable space, increasing the search radius in steps of 64.
---
---**In-game check:** right with a limit. Same as the place you hand in, while it is free (2,819 of 2,819 looks, 2,819 telling). At a tree: a place that is free by `GridNav.IsTraversable` (1,220 of 1,222 looks, 1,220 of 1,222 telling). How far from the tree: at most 256 away from the place you hand in, the `max_distance` of the call (1,220 of 1,220 looks, 1,220 telling).
---
---At a free place it gives that place back. At a tree it found a free one 64 to 192 units away (asked with 256 as `max_distance`). Twice on 27 December it gave nil at a tree, probably because no free place was within `max_distance`. It differed only in two of the five matches of 27 December, and agreed in all 800 looks of the demo games since.
---
---Example `XHelpers.XGridNav:GetTraversableSpace(position, max_distance, flag, skip_initial, _i)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param max_distance number
---@param flag? any
---@param skip_initial? boolean
---@param _i? any
---@return Vector
function XHelpers.XGridNav.GetTraversableSpace(self, position, max_distance, flag, skip_initial, _i) end

---Checks the point and surrounding space for traversability using the unit's collision size.
---
---**In-game check:** differs in some looks. Where your hero stands: `GridNav.IsTraversable` (2,474 of 2,501 looks, 2,473 of 2,500 telling). At a tree: `GridNav.IsTraversable` (1,817 of 1,817 looks, none telling).
---
---Always pass a `hull_size`, such as `NPC.GetHullRadius(npc)`. Without one the call fails inside the library on free ground ("bad 'for' limit (number expected, got nil)"). With one it said no at every tree, and yes for the ground under your own hero in about 98 of 100 looks. Why it says no in the others is not known: in all that were written out since 24 December eight points around the hero, as far out as its hull, were free too. It differed on four days up to 27 December, and agreed in all 704 looks of the demo games since, 608 of them telling.
---
---Example `XHelpers.XGridNav:IsTraversable(pos, hull_size, flag)`.
---@param self XHelpers.XGridNav Receiver supplied automatically by the colon call syntax.
---@param pos Vector
---@param hull_size any
---@param flag any
---@return boolean
function XHelpers.XGridNav.IsTraversable(self, pos, hull_size, flag) end
