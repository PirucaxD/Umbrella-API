---@meta

---The XEntity subtable of XHelpers.
---@class XHelpers.XEntity
XHelpers.XEntity = {}

---Checks a real hero's owner respawn timer when available, otherwise calls Entity.IsAlive.
---
---**In-game check:** right with a limit. Same as `Entity.IsAlive` (98,749 of 98,755 looks, 98,749 of 98,755 telling).
---
---Six times it said no for a living hero: Snapfire, Void Spirit, Axe, Nature's Prophet and twice Bristleback. What was on them then was not written down. It differed on three days up to 27 December, and agreed in all 25,294 looks since.
---
---Example `XHelpers.XEntity:IsAlive(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsAlive(self, entity) end

---Recognizes a bounty rune spawn point by entity class.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsBountyRuneSpawner(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsBountyRuneSpawner(self, entity) end

---Deprecated wrapper for Entity.IsMapTree. Logs a warning and checks for a permanent map tree.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsMapTree(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsMapTree(self, entity) end

---Recognizes a power rune spawn point by entity class.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsPowerupRuneSpawner(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsPowerupRuneSpawner(self, entity) end

---Checks for either a bounty or power rune spawner.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsRuneSpawner(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsRuneSpawner(self, entity) end

---Identifies shop entities by class.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsShop(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsShop(self, entity) end

---Deprecated wrapper for Entity.IsTempTree. Logs a warning and checks for a temporary tree.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsTempTree(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsTempTree(self, entity) end

---Deprecated wrapper for Entity.IsTree. Logs a warning and checks for a tree.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XEntity:IsTree(entity)`.
---@param self XHelpers.XEntity Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
---@return boolean
function XHelpers.XEntity.IsTree(self, entity) end
