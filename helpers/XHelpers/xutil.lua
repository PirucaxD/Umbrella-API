---@meta

---The xutil subtable of XHelpers.
---@class XHelpers.xutil
XHelpers.xutil = {}

---Creates a MultiSelect menu for additional controllable units filtered by a bitmask.
---
---**In-game check:** answers, gave an object.
---
---Example `XHelpers.xutil:CreateAdditionalControllableUnits(parent, flags, name)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param parent any
---@param flags integer
---@param name string Lookup name.
---@return any
function XHelpers.xutil.CreateAdditionalControllableUnits(self, parent, flags, name) end

---Keeps the low 32 bits of a facet ID.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.xutil:FixFacetID(facet_id)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param facet_id any
---@return number
function XHelpers.xutil.FixFacetID(self, facet_id) end

---Identifies a base's team from altitude and fountain proximity, returning nil outside known bases.
---
---**In-game check:** answers, gave `nil`: 58,455, `3`: 4,271, `2`: 4,228.
---
---Example `XHelpers.xutil:GetBase(position)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@return integer|nil
function XHelpers.xutil.GetBase(self, position) end

---Returns days in a month, accounting for leap years in February.
---
---**In-game check:** right: 29 for February 2024, 28 for February 2023 and 31 for December.
---
---Example `XHelpers.xutil:GetDaysInMonth(month, year)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param month any
---@param year any
---@return number
function XHelpers.xutil.GetDaysInMonth(self, month, year) end

---Subtracts the game start time. Pregame returns zero unless negative times are enabled.
---
---**In-game check:** right with a limit. Same as `GameRules.GetDOTATime` (8,900 of 8,915 looks, 8,680 of 8,695 telling).
---
---The clock of the game as you see it on screen, and 0 before the horn. In about one look in five hundred it was 4 to 10 seconds ahead, in the middle of a match. It differed on six days up to 28 December, and agreed in all 37 looks of the demo game since.
---
---Example `XHelpers.xutil:GetIngameTime(include_pregame)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param include_pregame? boolean
---@return number
function XHelpers.xutil.GetIngameTime(self, include_pregame) end

---Looks up a rank from internal MMR thresholds, returning zero without a match.
---
---**In-game check:** right: the rank of the number `GetRankMMR` had given for it.
---
---Example `XHelpers.xutil:GetMMRRank(mmr)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param mmr any
---@return number
function XHelpers.xutil.GetMMRRank(self, mmr) end

---Returns the next rank's MMR threshold, nil at the top rank or the first threshold for unknown ranks.
---
---**In-game check:** answers, gave `924` for rank 21.
---
---Example `XHelpers.xutil:GetNextRankMMR(rank)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param rank any
---@return any
function XHelpers.xutil.GetNextRankMMR(self, rank) end

---Reads notification sound volume from hidden settings, defaulting to 1.0.
---
---**In-game check:** answers, gave `0.05`.
---
---Example `XHelpers.xutil:GetNotificationsVolume()`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@return any
function XHelpers.xutil.GetNotificationsVolume(self) end

---Finds the specified rank's MMR threshold in mmr_rank_table.
---
---**In-game check:** answers, gave `770` for rank 21.
---
---Example `XHelpers.xutil:GetRankMMR(rank)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param rank any
---@return any
function XHelpers.xutil.GetRankMMR(self, rank) end

---Maps game phases and engine state to Draft, Loading, Game or Dashboard.
---
---**In-game check:** answers, gave `4`.
---
---It gave 4 while a game was running.
---
---Example `XHelpers.xutil:GetState()`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@return number
function XHelpers.xutil.GetState(self) end

---Checks the daytime interval, accounting for temporary daylight when no time is supplied.
---
---**In-game check:** right. Same as `GameRules.GetTimeOfDay` between 0.25 and 0.75 (8,909 of 8,915 looks, 5,395 telling).
---
---Without a parameter it asks the game. With a number between 0 and 1 it judges that time of day. It differed only in two of the five matches of 27 December and the two matches of 28 December, and agreed in all 37 looks of the demo game since.
---
---Example `XHelpers.xutil:IsDayTime(time_of_day)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param time_of_day? any
---@return boolean
function XHelpers.xutil.IsDayTime(self, time_of_day) end

---Recognizes demo lobbies by Panorama elements and caches the result until forced to recheck.
---
---**In-game check:** right. Same as a map whose name holds `demo` (8,915 of 8,915 looks, 1,744 telling).
---
---Right in the demo games and in the matches.
---
---Example `XHelpers.xutil:IsInDemoLobby(ignore_cache)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param ignore_cache? boolean
---@return boolean
function XHelpers.xutil.IsInDemoLobby(self, ignore_cache) end

---Tests Gregorian leap-year rules using divisibility by 4, 100 and 400.
---
---**In-game check:** right: yes for 2000 and 2024, no for 1900 and 2023.
---
---Example `XHelpers.xutil:IsLeapYear(year)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param year any
---@return boolean
function XHelpers.xutil.IsLeapYear(self, year) end

---Checks nighttime, accounting for temporary day, temporary night and Night Stalker's night by default.
---
---**In-game check:** right. Same as the time of day, with temporary day, temporary night and Night Stalker's night counted (8,915 of 8,915 looks, 3,551 telling).
---
---Without a parameter it asks the game and counts a temporary night.
---
---Example `XHelpers.xutil:IsNightTime(time_of_day)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param time_of_day? any
---@return boolean
function XHelpers.xutil.IsNightTime(self, time_of_day) end

---Checks the HUD's IsLocalPlayerSpectating class. Spectating alone cannot confirm replay playback.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.xutil:IsWatchingReplay()`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@return boolean
function XHelpers.xutil.IsWatchingReplay(self) end

---Passes a URL to a Panorama script for opening in an external browser.
---
---**In-game check:** not called: left alone on purpose, because it opens a program or a page.
---
---Example `XHelpers.xutil:OpenUrlInExternalBrowser(url)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param url string
function XHelpers.xutil.OpenUrlInExternalBrowser(self, url) end

---Decodes the barracks mask into six melee and ranged flags across three lanes.
---
---**In-game check:** answers: every barracks a yes for 63, and every barracks a no for 0.
---
---For the mask of a team's barracks: `top_melee`, `top_ranged` and the same for `mid` and `bot`.
---
---Example `XHelpers.xutil:ParseBarracksStatus(barracks_status_bit_mask)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param barracks_status_bit_mask any
---@return table
function XHelpers.xutil.ParseBarracksStatus(self, barracks_status_bit_mask) end

---Decodes tower status by lane and tier. The recovered boundary tables omit bot2.
---
---**In-game check:** answers: every tower a yes for 2047, and every tower a no for 0.
---
---For the mask of a team's towers: `top1` to `top4`, `mid1` to `mid3` and `bot1` to `bot4`.
---
---**Correction:** The text says that `bot2` is left out. It is there.
---
---Example `XHelpers.xutil:ParseTowerStatus(tower_status_bit_mask)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param tower_status_bit_mask any
---@return table
function XHelpers.xutil.ParseTowerStatus(self, tower_status_bit_mask) end

---Extracts the account ID from the low 32 bits of SteamID64. Returns −1 on conversion failure.
---
---**In-game check:** right: right for a made up ID, handed over as a number and as a text.
---
---Example `XHelpers.xutil:SteamID64ToAccountID(steamid64)`.
---@param self XHelpers.xutil Receiver supplied automatically by the colon call syntax.
---@param steamid64 any
---@return number
function XHelpers.xutil.SteamID64ToAccountID(self, steamid64) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.xutil.GameTimeToDotaTime(...) end
