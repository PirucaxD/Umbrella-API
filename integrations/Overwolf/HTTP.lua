---@meta

---The HTTP subtable of Overwolf.
---@class Overwolf.HTTP
Overwolf.HTTP = {}

---Builds a request JWT with time fields adjusted for server clock differences.
---
---**In-game check:** not called: left alone on purpose, because it asks the web.
---
---Example `Overwolf.HTTP.GenerateJWT()`.
---@return string
function Overwolf.HTTP.GenerateJWT() end

---Delegates the request to its internal handler as the first attempt.
---
---**In-game check:** not called: left alone on purpose, because it asks the web.
---
---Example `Overwolf.HTTP.OverwolfRequest(Ids)`.
---@param Ids any
function Overwolf.HTTP.OverwolfRequest(Ids) end

---Clears the waiting flag, measures request time, and handles the response code and payload.
---
---**In-game check:** not called: left alone on purpose, because it asks the web.
---
---Example `Overwolf.HTTP.OverwolfResponse(responseObject, Ids, used_idx, attempt)`.
---@param responseObject any
---@param Ids any
---@param used_idx any
---@param attempt any
function Overwolf.HTTP.OverwolfResponse(responseObject, Ids, used_idx, attempt) end

---Matches hero statistics and profile data to players by Steam ID and updates their models.
---
---**In-game check:** not called: left alone on purpose, because it asks the web.
---
---Example `Overwolf.HTTP.ProcessPlayers(playersJson)`.
---@param playersJson any
function Overwolf.HTTP.ProcessPlayers(playersJson) end
