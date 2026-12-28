---@meta

---Tracks the state of one neutral creep.
---@class JungleCreep
local JungleCreep = {}

---Stores the creep reference, index, creation time, spawn cycle and group. Reads the stack count from a
---modifier or cache.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `creep:__init__(creep_ref)`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@param creep_ref userdata
function JungleCreep.__init__(self, creep_ref) end

---Returns the recorded neutral creep spawn cycle number.
---
---**In-game check:** answers, gave `0`: 226, `-1`: 197, `2`: 30, `4`: 21, others 549.
---
---The number of the spawn the creep came with, probably on the count of `JungleCreepsManager:get_spawn_number`. What the -1 in nearly every fifth look means is not known.
---
---Example `creep:get_creation_number()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCreep.get_creation_number(self) end

---Returns estimated damage per second for the creep.
---
---**In-game check:** right. Same as `NPC.GetTrueDamage` / `NPC.GetSecondsPerAttack` (1,058 of 1,058 looks, 1,058 telling).
---
---Example `creep:get_dps()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCreep.get_dps(self) end

---Estimates the gold bounty for killing the creep.
---
---**In-game check:** differs in some looks. Closest to the middle of `NPC.GetGoldBountyMin` and `NPC.GetGoldBountyMax` (1,206 of 1,258 looks, 1,206 of 1,258 telling).
---
---The middle of the lowest and the highest bounty. For a mud golem it was 20 more in every look that was written out. That may be for the two small golems he leaves, which is a guess: the game's file gives 6 to 10 for each of them. It differed on six days up to 27 December, and agreed in all 156 looks since.
---
---Example `creep:get_gold_bounty()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCreep.get_gold_bounty(self) end

---Returns the creep’s current health.
---
---**In-game check:** right. Same as `Entity.GetHealth` (1,258 of 1,258 looks, 1,258 telling).
---
---Example `creep:get_health()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCreep.get_health(self) end

---Returns the entity index saved at initialization.
---
---**In-game check:** right. Same as `Entity.GetIndex` (1,258 of 1,258 looks, 1,258 telling).
---
---Example `creep:get_index()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCreep.get_index(self) end

---Returns the engine class name.
---
---**In-game check:** right. Same as `Entity.GetClassName` (1,058 of 1,058 looks, 1,058 telling).
---
---Example `creep:get_name_class()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return string
function JungleCreep.get_name_class(self) end

---Reads the internal name through Entity.GetUnitName.
---
---**In-game check:** right. Same as `Entity.GetUnitName` (1,058 of 1,058 looks, 1,058 telling).
---
---Example `creep:get_name_entity()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return string
function JungleCreep.get_name_entity(self) end

---Reads the internal unit name through NPC.GetUnitName.
---
---**In-game check:** right. Same as `NPC.GetUnitName` (1,058 of 1,058 looks, 1,058 telling).
---
---Example `creep:get_name_npc()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return string
function JungleCreep.get_name_npc(self) end

---Returns the cached camp stack count or nil if unknown.
---
---**In-game check:** differs in some looks. Closest to `Camp.GetKnownStackCount` of the camp (987 of 1,012 looks, 8 of 30 telling).
---
---Do not count on it: nil in most looks at a creep whose camp had a known stack, and nil for nearly all others.
---
---**Correction:** The declared return is `number`. It is nil for a camp without a known stack.
---
---Example `creep:get_stacked_count()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number|nil
function JungleCreep.get_stacked_count(self) end

---Returns the creep’s team number.
---
---**In-game check:** right. Same as `Entity.GetTeamNum` (1,258 of 1,258 looks, 1,258 telling).
---
---Example `creep:get_team()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return number
function JungleCreep.get_team(self) end

---Checks the local death marker before asking the engine whether the creep is alive.
---
---**In-game check:** agrees so far, not proven. Same as `Entity.IsAlive` (1,258 of 1,258 looks, 1,258 telling).
---
---Example `creep:is_alive()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function JungleCreep.is_alive(self) end

---Checks whether initialization classified the creep as a member of flooded_neutrals_name.
---
---**In-game check:** answers, gave `false`: 851, `true`: 207.
---
---A yes in about a fifth of the looks. By its description it goes by a list of names, which we have not seen.
---
---Example `creep:is_flooded()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function JungleCreep.is_flooded(self) end

---Tests whether the creep is waiting to spawn through NPC.IsWaitingToSpawn.
---
---**In-game check:** right with a limit. Same as `NPC.IsWaitingToSpawn` (1,256 of 1,258 looks, 546 of 548 telling).
---
---Twice it said no for a creep that was still waiting to spawn (`neutral_odobenus_footman`, `neutral_odobenus_frostmage`). It differed only in two of the six matches of 23 December, and agreed in all 868 looks since, 375 of them telling.
---
---Example `creep:is_w2s()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return boolean
function JungleCreep.is_w2s(self) end

---Marks the record as dead for subsequent is_alive checks.
---
---**In-game check:** right: after the call `is_alive` said no.
---
---Example `creep:mark_as_dead()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
function JungleCreep.mark_as_dead(self) end

---Creates a JungleCreep instance and initializes it from the supplied creep reference.
---
---**In-game check:** answers, gave a table with `creation_number_`, `creation_tick_`, `dormant_health_delta`, `dormant_spawn`, `flooded_`, `index_`, `marked_dead`, `name_` and more.
---
---Example `creep:new(creep_ref)`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@param creep_ref userdata
---@return table|nil
function JungleCreep.new(self, creep_ref) end

---Returns the creep’s current world position.
---
---**In-game check:** right. Same as `Entity.GetAbsOrigin` (1,258 of 1,258 looks, 1,258 telling).
---
---Example `creep:position()`.
---@param self JungleCreep Receiver supplied automatically by the colon call syntax.
---@return Vector
function JungleCreep.position(self) end
