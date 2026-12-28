---@meta

---Tracks each unit’s order queue.
---@class XHelpers.XOrderQueue
XHelpers.XOrderQueue = {}

---Returns a copy of all tracked order queues.
---
---**In-game check:** answers, gave a table, with this many entries: `0`: 8,652, `1`: 263.
---
---Example `XHelpers.XOrderQueue:GetAllQueues()`.
---@param self XHelpers.XOrderQueue Receiver supplied automatically by the colon call syntax.
---@return table
function XHelpers.XOrderQueue.GetAllQueues(self) end

---Returns a shallow copy of the unit's queue or an empty table.
---
---**In-game check:** answers, gave a table, with this many entries: `0`: 8,652, `1`: 263.
---
---What you hand to `HandleOrder` goes in there: after three made-up orders in a demo game it held one entry until the end of that game. The orders of the selector and of the orb walker did not show up in it.
---
---Example `XHelpers.XOrderQueue:GetQueue(npc)`.
---@param self XHelpers.XOrderQueue Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return table
function XHelpers.XOrderQueue.GetQueue(self, npc) end

---Updates affected units' queues using immediate execution rules, the queue flag and Shift state.
---
---**In-game check:** runs: our calls went through without an error.
---
---It read `order`, `orderIssuer`, `npc`, `queue`, `hull_size`, `position`, `target`, `target_hull_size`, `target_collision_size`, `collision_size` and `ability` from `order` and wrote `pre_finished`, `hull_size`, `collision_size`, `origin`, `target_hull_size`, `target_collision_size`, `target_position_cache`, `collision_distance`, `ability_is_item`, `ability_ignores_silence`, `ability_toggle_state`, `ability_auto_cast_state` and more into it.
---
---Example `XHelpers.XOrderQueue:HandleOrder(order)`.
---@param self XHelpers.XOrderQueue Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
function XHelpers.XOrderQueue.HandleOrder(self, order) end

---Checks whether the unit's order queue is tracked.
---
---**In-game check:** right: no, yes, no around registering and unregistering a unit.
---
---Example `XHelpers.XOrderQueue:IsNPCRegistered(npc)`.
---@param self XHelpers.XOrderQueue Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return boolean
function XHelpers.XOrderQueue.IsNPCRegistered(self, npc) end

---Registers a queue subscription and returns an ID for unsubscribing.
---
---**In-game check:** right: `IsNPCRegistered` said no before the call and yes after it.
---
---Keep the text it gives. `UnregisterNPC` wants it back.
---
---Example `XHelpers.XOrderQueue:RegisterNPC(npc)`.
---@param self XHelpers.XOrderQueue Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@return string
function XHelpers.XOrderQueue.RegisterNPC(self, npc) end

---Removes a subscription by ID and clears the unit's queue after the last subscription ends.
---
---**In-game check:** right: `IsNPCRegistered` said no again after the call.
---
---Example `XHelpers.XOrderQueue:UnregisterNPC(npc, id)`.
---@param self XHelpers.XOrderQueue Receiver supplied automatically by the colon call syntax.
---@param npc userdata Unit handle.
---@param id any
function XHelpers.XOrderQueue.UnregisterNPC(self, npc, id) end
