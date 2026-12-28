---@meta

---Represents a wave of lane creeps. Includes instance and prototype methods.
---@class LaneGroup
local LaneGroup = {}

---Initializes a group of lane creeps.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `group:__init__(creeps, index, group_type)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.__init__`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param creeps any
---@param index integer Entry index.
---@param group_type any
function LaneGroup.__init__(self, creeps, index, group_type) end

---Adds a creep to the group.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `group:add_creep(creep)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.add_creep`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param creep any
function LaneGroup.add_creep(self, creep) end

---Checks whether a creep can join this group.
---
---**In-game check:** answers, gave `true`.
---
---Example `group:can_add_creep(arg2)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.can_add_creep`.
---Only the positional arity was recovered.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return boolean
function LaneGroup.can_add_creep(self, arg2) end

---Estimates whether a unit can clear this group.
---
---**In-game check:** answers, gave `true`.
---
---Asked for your own hero it said yes for every wave and in about seven of ten looks at a camp.
---
---Example `group:can_be_farmed_by(attacker, divisor)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.can_be_farmed_by`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param attacker userdata Source of the attack.
---@param divisor? any
---@return boolean
function LaneGroup.can_be_farmed_by(self, attacker, divisor) end

---Computes the combined health of the creeps.
---
---**In-game check:** differs in some looks. Closest to not less than that of the creep it was found by (2,337 of 2,337 looks, 2,337 telling). A camp of neutral creeps: not less than that of the creep it was found by (613 of 858 looks, 613 of 858 telling).
---
---The health of the whole wave, 2,086 for a fresh one. For a camp it was less than the one creep in sight had in more than a quarter of the looks, mostly 0, so ask the creeps of a camp one by one. It differed on four days up to 27 December, and agreed in all 147 looks of the demo games since.
---
---Example `group:get_creeps_health()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.get_creeps_health`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return number
function LaneGroup.get_creeps_health(self) end

---Estimates the current group position from its movement.
---
---**In-game check:** right with a limit. Same as a place at most 1,200 away from the creep it was found by (2,388 of 2,388 looks, 2,154 telling).
---
---The same place as `position` in every look that was written out. A camp has no such method.
---
---Example `group:get_current_group_position()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.get_current_group_position`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return Vector
function LaneGroup.get_current_group_position(self) end

---Estimates how long the specified unit would take to clear the group.
---
---**In-game check:** answers, gave `1`: 6, `14.240`: 2, `14.626`: 2, `27.984`: 2, others 2,285.
---
---How long your hero needs for the group, in seconds: 42.6 for a wave with 2,086 health and 20.1 for one with 1,073. 1 for a camp whose health it does not know.
---
---Example `group:get_farm_time_for(arg2, arg3)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.get_farm_time_for`.
---Only the positional arity was recovered.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3? any Positional argument. The original name is unavailable or repeated.
---@return number
function LaneGroup.get_farm_time_for(self, arg2, arg3) end

---Calculates the group's gold bounty.
---
---**In-game check:** differs in some looks. Closest to not less than that of the creep it was found by (2,388 of 2,388 looks, 2,388 telling). A camp of neutral creeps: not less than that of the creep it was found by (631 of 858 looks, 631 of 858 telling).
---
---The gold of the whole wave. For a camp it was less than the bounty of the one creep in sight in more than a quarter of the looks, mostly 0. It differed on four days up to 27 December, and agreed in all 147 looks of the demo games since.
---
---Example `group:get_gold_bounty()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.get_gold_bounty`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return number
function LaneGroup.get_gold_bounty(self) end

---Predicts the position where a unit will meet the group.
---
---**In-game check:** answers: within 12 units of `LaneGroup:position` in about seven of ten looks that were written out, and further on along the lane in the others.
---
---Where your hero would meet the group, by its name and description. For a wave that has met the enemy's it is the place of the group itself. The looks with another place are your own creeps that stand ready before the horn, with a point 360 to 5,020 units ahead of them, and once a wave in a demo game. Nothing documented says whether the hero would really meet it there. A camp has no such method.
---
---Example `group:get_meeting_position(npc, npc_movespeed)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.get_meeting_position`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param npc_movespeed any
---@return Vector
function LaneGroup.get_meeting_position(self, npc, npc_movespeed) end

---Returns the movement speed of the group.
---
---**In-game check:** right with a limit. Same as `NPC.GetMoveSpeed` (2,365 of 2,388 looks, 2,365 of 2,388 telling).
---
---A camp has no such method. It differed on four days up to 27 December, and agreed in all 147 looks of the demo games since.
---
---Example `group:get_movespeed()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.get_movespeed`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return number
function LaneGroup.get_movespeed(self) end

---Returns its tracking index.
---
---**In-game check:** answers, gave `50`: 26, `54`: 18, `64`: 14, `51`: 10, others 2,289.
---
---The number to hand to `LaneGroupsManager:get_group_by_index`, and for a camp to `JungleCampsManager:get_by_index`.
---
---Example `group:index()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.index`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return number
function LaneGroup.index(self) end

---Checks whether the group belongs to the local team.
---
---**In-game check:** differs in some looks. Closest to the creep it was found by is on your own team (2,388 of 2,388 looks, 1,316 telling). A camp of neutral creeps: the creep it was found by is on your own team (324 of 858 looks, none telling).
---
---Right for waves. For a camp of neutral creeps it said yes in about six looks of ten, and `is_enemy` no. That may be the side of the map the camp is on, which is a guess. It differed on four days up to 27 December, and agreed in all 147 looks of the demo games since, 76 of them telling.
---
---Example `group:is_ally()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.is_ally`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneGroup.is_ally(self) end

---Checks whether the group belongs to the opposing team.
---
---**In-game check:** differs in some looks. Closest to the creep it was found by is not on your own team (2,388 of 2,388 looks, 1,072 telling). A camp of neutral creeps: the creep it was found by is not on your own team (324 of 858 looks, 324 of 858 telling).
---
---Right for waves. For a camp of neutral creeps it said no in about six looks of ten, see `is_ally`. It differed on four days up to 27 December, and agreed in all 147 looks of the demo games since, 71 of them telling.
---
---Example `group:is_enemy()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.is_enemy`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneGroup.is_enemy(self) end

---Tests whether the group represents a neutral camp.
---
---**In-game check:** right. Same as yes for a group found by a neutral creep (2,388 of 2,388 looks, none telling). A camp of neutral creeps: yes for a group found by a neutral creep (858 of 858 looks, 858 telling).
---
---Example `group:is_jungle_camp()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.is_jungle_camp`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneGroup.is_jungle_camp(self) end

---Tests whether the group represents a wave on a lane.
---
---**In-game check:** right. Same as yes for a group found by a lane creep (2,388 of 2,388 looks, 2,388 telling). A camp of neutral creeps: yes for a group found by a lane creep (858 of 858 looks, none telling).
---
---Example `group:is_lane_group()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.is_lane_group`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneGroup.is_lane_group(self) end

---Checks visibility at the group position.
---
---**In-game check:** differs in some looks. Closest to `FogOfWar.IsPointVisible` for the place of the group (334 of 2,388 looks, 323 of 2,375 telling). A camp of neutral creeps: `FogOfWar.IsPointVisible` for the place of the group (163 of 858 looks, 70 of 756 telling).
---
---It is not what your team can see: it said no for most places that were in sight. What it means is not known. Use instead: `FogOfWar.IsPointVisible`.
---
---Example `group:is_position_visible()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.is_position_visible`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneGroup.is_position_visible(self) end

---Creates a tracked group.
---
---**In-game check:** answers, gave a table with `creeps`, `creeps_refs`, `get_gold_bounty_cache`, `index_`, `is_ally_`, `lane`, `lane_bounds`, `lane_path` and more.
---
---Example `group:new(arg2, arg3)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.new`.
---Only the positional arity was recovered.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@return table|nil
function LaneGroup.new(self, arg2, arg3) end

---Returns its world position.
---
---**In-game check:** differs in some looks. Closest to a place at most 900 away from the creep it was found by (2,388 of 2,388 looks, 2,154 telling). A camp of neutral creeps: a place at most 900 away from the creep it was found by (264 of 273 looks, 264 of 273 telling).
---
---For a camp it is the place of the camp, wherever its creeps are: in about three looks of a hundred more than 900 units away from the creep it was found by, up to 1,562. It differed only in four of the six matches of 23 December, and agreed in all 1,599 looks since, 1,454 of them telling.
---
---Example `group:position()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.position`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return Vector
function LaneGroup.position(self) end

---Returns the point used to draw the group.
---
---**In-game check:** differs in some looks. Closest to a place at most 900 away from the creep it was found by (2,388 of 2,388 looks, 2,154 telling). A camp of neutral creeps: a place at most 900 away from the creep it was found by (264 of 273 looks, 264 of 273 telling).
---
---The same place as `position` in every look that was written out. It differed only in four of the six matches of 23 December, and agreed in all 1,599 looks since, 1,454 of them telling.
---
---Example `group:position_draw()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.position_draw`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return Vector
function LaneGroup.position_draw(self) end

---Detaches a creep from the group.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `group:remove_creep(creep)`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.remove_creep`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@param creep any
function LaneGroup.remove_creep(self, creep) end

---Identifies the group category.
---
---**In-game check:** answers, gave `3`: 1,265, `4`: 1,067, `1`: 51, `5`: 5.
---
---3 is a wave of your own and 4 one of the enemy. 1 came three times in each match, for the own creeps that stood ready before the horn. 5 came once in three of the matches, and what it stands for is not known. A camp gave 0 to 3, which fits the sizes of `Enum.ECampType`: small, medium, large and ancient.
---
---Example `group:type()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.<metatable>.__index.type`.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
---@return number
function LaneGroup.type(self) end

---Recomputes the route along the lane.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---Example `group:update_path()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.update_path`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
function LaneGroup.update_path(self) end

---Refreshes the current position.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `group:update_position()`.
---Observed as `LaneGroupsManager.visible_enemy[1].<metatable>.update_position`.
---Parameter names are inferred from a matching debug record.
---@param self LaneGroup Receiver supplied automatically by the colon call syntax.
function LaneGroup.update_position(self) end
