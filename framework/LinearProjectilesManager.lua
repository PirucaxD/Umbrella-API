---@meta

---Tracks linear projectiles by name and handle, including those inferred from visual effects.
---@class LinearProjectilesManager
---@field fake_on_particle LinearProjectilesManager.fake_on_particle
LinearProjectilesManager = {}

---Records a projectile in the lookup tables.
---
---**In-game check:** answers, gave nothing.
---
---It read `handle`, `name`, `source`, `origin`, `velocity`, `fowRadius` and `distance` from `data`.
---
---Example `LinearProjectilesManager:add(data, is_from_particle)`.
---Parameter names are inferred from a matching debug record.
---@param self LinearProjectilesManager Receiver supplied automatically by the colon call syntax.
---@param data table Input data for this handler.
---@param is_from_particle boolean
---@return any
function LinearProjectilesManager.add(self, data, is_from_particle) end

---Looks up a tracked projectile by handle.
---
---**In-game check:** right with a limit. Same as the same entry that `get_list` holds (387 of 387 looks, 387 telling).
---
---Example `LinearProjectilesManager:get_by_handle(handle)`.
---Parameter names are inferred from a matching debug record.
---@param self LinearProjectilesManager Receiver supplied automatically by the colon call syntax.
---@param handle any
---@return table|nil
function LinearProjectilesManager.get_by_handle(self, handle) end

---Returns the tracked projectiles with a matching name.
---
---**In-game check:** right with a limit. Same as at least the one entry of that name in `get_list` (389 of 389 looks, 389 telling).
---
---Example `LinearProjectilesManager:get_by_name(projectile_name)`.
---Parameter names are inferred from a matching debug record.
---@param self LinearProjectilesManager Receiver supplied automatically by the colon call syntax.
---@param projectile_name string
---@return table|nil
function LinearProjectilesManager.get_by_name(self, projectile_name) end

---Lists the projectiles currently tracked by the manager.
---
---**In-game check:** answers, gave a table, with this many entries: `0`: 7,692, `1`: 339, `2`: 16, `11`: 11, others 83.
---
---Example `LinearProjectilesManager:get_list()`.
---@param self LinearProjectilesManager Receiver supplied automatically by the colon call syntax.
---@return table|nil
function LinearProjectilesManager.get_list(self) end

---Initializes the projectile indexes and event handlers.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `LinearProjectilesManager:init()`.
---Parameter names are inferred from a matching debug record.
---@param self LinearProjectilesManager Receiver supplied automatically by the colon call syntax.
function LinearProjectilesManager.init(self) end

---Removes a projectile from tracking and lookup tables.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---It read `handle`, `name`, `source`, `origin`, `velocity`, `fowRadius` and `distance` from `data`.
---
---Example `LinearProjectilesManager:remove(data)`.
---Parameter names are inferred from a matching debug record.
---@param self LinearProjectilesManager Receiver supplied automatically by the colon call syntax.
---@param data table Input data for this handler.
function LinearProjectilesManager.remove(self, data) end

---The fake_on_particle subtable of LinearProjectilesManager.
---@class LinearProjectilesManager.fake_on_particle
LinearProjectilesManager.fake_on_particle = {}

---Reconstructs projectile tracking data from the dawnbreaker_celestial_hammer_projectile particle event.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LinearProjectilesManager.fake_on_particle.dawnbreaker_celestial_hammer_projectile(data)`.
---Parameter names are inferred from a matching debug record.
---@param data table Input data for this handler.
---@return any
function LinearProjectilesManager.fake_on_particle.dawnbreaker_celestial_hammer_projectile(data) end

---Reconstructs projectile tracking data from the earthshaker_totem_leap_blur particle event.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LinearProjectilesManager.fake_on_particle.earthshaker_totem_leap_blur(data)`.
---Parameter names are inferred from a matching debug record.
---@param data table Input data for this handler.
---@return any
function LinearProjectilesManager.fake_on_particle.earthshaker_totem_leap_blur(data) end

---Reconstructs projectile tracking data from the hoodwink_bushwhack_projectile particle event.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LinearProjectilesManager.fake_on_particle.hoodwink_bushwhack_projectile(particle)`.
---@param particle table
---@return any
function LinearProjectilesManager.fake_on_particle.hoodwink_bushwhack_projectile(particle) end

---Reconstructs projectile tracking data from the largo_frogstomp_projectile particle event.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LinearProjectilesManager.fake_on_particle.largo_frogstomp_projectile(data)`.
---Parameter names are inferred from a matching debug record.
---@param data table Input data for this handler.
---@return any
function LinearProjectilesManager.fake_on_particle.largo_frogstomp_projectile(data) end

---Reconstructs projectile tracking data from the phoenix_fire_spirit_launch particle event.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LinearProjectilesManager.fake_on_particle.phoenix_fire_spirit_launch(particle)`.
---@param particle table
---@return any
function LinearProjectilesManager.fake_on_particle.phoenix_fire_spirit_launch(particle) end

---Reconstructs projectile tracking data from the techies_blast_off_trail particle event.
---
---**In-game check:** not called: it was not there on the day of the probe, or no object of its class was at hand.
---
---**Not there since 24 December.**
---
---Example `LinearProjectilesManager.fake_on_particle.techies_blast_off_trail(data)`.
---Parameter names are inferred from a matching debug record.
---@param data table Input data for this handler.
---@return any
function LinearProjectilesManager.fake_on_particle.techies_blast_off_trail(data) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LinearProjectilesManager.get_by_particle(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LinearProjectilesManager.get_leap(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LinearProjectilesManager.get_terrorize(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LinearProjectilesManager.index_projectile(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function LinearProjectilesManager.unindex_projectile(...) end
