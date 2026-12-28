---@meta

---Represents a lane creep from LaneCreepsManager.
---@class LaneCreep
local LaneCreep = {}

---Determines which lane the unit belongs to.
---
---**In-game check:** answers, gave `2`.
---
---Example `creep:__get_lane()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.__get_lane`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.__get_lane(self) end

---Returns the bounds of its section of the lane.
---
---**In-game check:** answers, gave a list of 6.
---
---Example `creep:__get_lane_bounds()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.__get_lane_bounds`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return table
function LaneCreep.__get_lane_bounds(self) end

---Builds the route along the lane.
---
---**In-game check:** answers, gave a list of 10.
---
---Example `creep:__get_lane_path()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.__get_lane_path`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return table
function LaneCreep.__get_lane_path(self) end

---Determines the wave spawn time.
---
---**In-game check:** answers, gave `3.817`.
---
---Example `creep:__get_spawn_time()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.__get_spawn_time`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.__get_spawn_time(self) end

---Initializes a lane creep record.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `creep:__init__(creep_ref)`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.__init__`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@param creep_ref userdata
function LaneCreep.__init__(self, creep_ref) end

---Computes how long the creep has been dormant.
---
---**In-game check:** answers, gave `155.067`.
---
---Example `creep:get_dormant_time()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_dormant_time`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_dormant_time(self) end

---Estimates the gold bounty for this unit.
---
---**In-game check:** differs in some looks. Closest to the middle of `NPC.GetGoldBountyMin` and `NPC.GetGoldBountyMax` (9,679 of 10,280 looks, 9,679 of 10,280 telling).
---
---The middle of the lowest and the highest bounty. For a flagbearer about 50 more, which is his extra gold, and once 33 more for an upgraded one.
---
---Example `creep:get_gold_bounty()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_gold_bounty`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_gold_bounty(self) end

---Reads the last known health value.
---
---**In-game check:** right. Same as `Entity.GetHealth` (10,280 of 10,280 looks, 10,280 telling).
---
---Example `creep:get_health()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_health`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_health(self) end

---Retrieves the entity index.
---
---**In-game check:** right. Same as `Entity.GetIndex` (10,280 of 10,280 looks, 10,280 telling).
---
---Example `creep:get_index()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_index`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_index(self) end

---Returns its current movement speed.
---
---**In-game check:** right. Same as `NPC.GetMoveSpeed` (10,280 of 10,280 looks, 10,280 telling).
---
---Example `creep:get_movespeed()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_movespeed`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_movespeed(self) end

---Reads its base movement speed.
---
---**In-game check:** right. Same as `NPC.GetBaseSpeed` (10,280 of 10,280 looks, 10,280 telling).
---
---Example `creep:get_movespeed_base()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_movespeed_base`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_movespeed_base(self) end

---Identifies the creep's team.
---
---**In-game check:** right. Same as `Entity.GetTeamNum` (10,280 of 10,280 looks, 10,280 telling).
---
---Example `creep:get_team()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.get_team`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return number
function LaneCreep.get_team(self) end

---Tests whether the unit is still alive.
---
---**In-game check:** agrees so far, not proven. Same as `Entity.IsAlive` (10,280 of 10,280 looks, 10,280 telling).
---
---Every creep it was asked about lived.
---
---Example `creep:is_alive()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_alive`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_alive(self) end

---Tests membership of the local team.
---
---**In-game check:** right. Same as on the local hero's team (10,280 of 10,280 looks, 6,064 telling).
---
---Example `creep:is_ally()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_ally`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_ally(self) end

---Checks whether the entity is dormant.
---
---**In-game check:** right. Same as `Entity.IsDormant` (10,280 of 10,280 looks, 47 telling).
---
---Example `creep:is_dormant()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_dormant`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_dormant(self) end

---Tests membership of the opposing team.
---
---**In-game check:** right. Same as not on the local hero's team (10,280 of 10,280 looks, 4,216 telling).
---
---Example `creep:is_enemy()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_enemy`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_enemy(self) end

---Identifies a flagbearer creep.
---
---**In-game check:** right. Same as a unit whose name holds `flagbearer` (10,280 of 10,280 looks, 601 telling).
---
---Example `creep:is_flagbearer()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_flagbearer`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_flagbearer(self) end

---Checks whether this creep attacks at range.
---
---**In-game check:** right. Same as `NPC.IsRanged` (10,280 of 10,280 looks, 6,035 telling).
---
---Example `creep:is_ranged()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_ranged`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_ranged(self) end

---Checks whether the unit is running.
---
---**In-game check:** right. Same as `NPC.IsRunning` (10,280 of 10,280 looks, 2,600 telling).
---
---Example `creep:is_running()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_running`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_running(self) end

---Compares its team with that of another unit.
---
---**In-game check:** right. Same as the creep is on the team of the hero you hand in (8,721 of 8,721 looks, 5,195 telling).
---
---Asked about your own hero.
---
---Example `creep:is_same_team(other)`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_same_team`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@param other any
---@return boolean
function LaneCreep.is_same_team(self, other) end

---Identifies a siege creep.
---
---**In-game check:** right. Same as a unit whose name holds `siege` (10,280 of 10,280 looks, 1,184 telling).
---
---Example `creep:is_siege()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_siege`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_siege(self) end

---Checks the wave prediction flag for this creep.
---
---**In-game check:** answers, gave `false`: 9,806, `true`: 474.
---
---Example `creep:is_w2s()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_w2s`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_w2s(self) end

---Checks whether the recorded position is a prediction.
---
---**In-game check:** answers, gave `false`: 9,806, `true`: 474.
---
---Example `creep:is_w2s_predicted()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.is_w2s_predicted`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function LaneCreep.is_w2s_predicted(self) end

---Records the death of the unit.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `creep:mark_as_dead()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.mark_as_dead`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
function LaneCreep.mark_as_dead(self) end

---Creates a lane creep record.
---
---**In-game check:** answers, gave a table with `creation_time`, `index_`, `lane`, `lane_bounds`, `lane_path`, `marked_dead`, `ref`, `spawn_time` and more.
---
---Example `creep:new(creep_ref)`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.new`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@param creep_ref userdata
---@return table|nil
function LaneCreep.new(self, creep_ref) end

---Returns its observed or predicted world position.
---
---**In-game check:** right. Same as `Entity.GetAbsOrigin` (10,280 of 10,280 looks, 10,280 telling).
---
---Example `creep:position()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.position`.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return Vector
function LaneCreep.position(self) end

---Restores the tracking state for a respawn.
---
---**In-game check:** answers, gave nothing.
---
---Example `creep:respawn()`.
---Observed as `LaneCreepsManager.list_enemy[1].<metatable>.respawn`.
---Parameter names are inferred from a matching debug record.
---@param self LaneCreep Receiver supplied automatically by the colon call syntax.
---@return any
function LaneCreep.respawn(self) end
