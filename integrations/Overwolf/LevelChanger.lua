---@meta

---The LevelChanger subtable of Overwolf.
---@class Overwolf.LevelChanger
Overwolf.LevelChanger = {}

---Checks dashboard and match state and updates profile display settings.
---
---**In-game check:** runs: the library's own calls went through without an error.
---
---Example `Overwolf.LevelChanger.OnFrame()`.
function Overwolf.LevelChanger.OnFrame() end

---Reads badges_enabled from the levels configuration and applies it to ProfileChanger.
---
---**In-game check:** not called: left alone on purpose, because it changes a setting of the player.
---
---Example `Overwolf.LevelChanger.ParseTogglerFromJson(is_enabled)`.
---@param is_enabled boolean
---@return any
function Overwolf.LevelChanger.ParseTogglerFromJson(is_enabled) end
