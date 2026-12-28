---@meta

---The XPlayer subtable of XHelpers.
---@class XHelpers.XPlayer
XHelpers.XPlayer = {}

---Cancels active ability targeting using the engine command -dota_ability_execute.
---
---**In-game check:** answers, gave `nil`, both times we called it.
---
---**Correction:** The declared return is `boolean`. It gave nil both times.
---
---Example `XHelpers.XPlayer:CancelActiveAbility()`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@return boolean|nil
function XHelpers.XPlayer.CancelActiveAbility(self) end

---Returns stored input compensation minus 0.033 seconds.
---
---**In-game check:** answers, gave `0.066`.
---
---0.066 s in the demo game.
---
---Example `XHelpers.XPlayer:GetInputCompensationTime()`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@return number
function XHelpers.XPlayer.GetInputCompensationTime(self) end

---Returns the player's cached input delay.
---
---**In-game check:** answers, gave `0.099`.
---
---0.099 s in the demo game.
---
---Example `XHelpers.XPlayer:GetInputDelay()`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@return number
function XHelpers.XPlayer.GetInputDelay(self) end

---Returns two stored invisibility-related delays. Their precise distinction is unclear in the recovered
---body.
---
---**In-game check:** answers, gave `0.400,0.900`.
---
---Example `XHelpers.XPlayer:GetInvisibleDelay()`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@return number
---@return number
function XHelpers.XPlayer.GetInvisibleDelay(self) end

---Determines which units received an order from its issuer and order type.
---
---**In-game check:** right: the unit of the order and no other, for a move order.
---
---Example `XHelpers.XPlayer:GetOrderNPCs(order, as_ht)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@param as_ht? any
---@return table
function XHelpers.XPlayer.GetOrderNPCs(self, order, as_ht) end

---Reads respawnTime from team data. XEntity.IsAlive treats −1 as alive.
---
---**In-game check:** right. Same as `respawnTime` of `Player.GetTeamData` (6,460 of 6,460 looks, 6,447 telling).
---
---The seconds left, and -1 while the hero lives. It is not what `Hero.GetRespawnTime` says.
---
---Example `XHelpers.XPlayer:GetRespawnTime(player)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param player userdata Player issuing the order or being queried.
---@return number
function XHelpers.XPlayer.GetRespawnTime(self, player) end

---Reads the Steam ID from player data.
---
---**In-game check:** not called: left alone on purpose, because it reads or sends the data of an account.
---
---Example `XHelpers.XPlayer:GetSteamID(player)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param player userdata Player issuing the order or being queried.
---@return any
function XHelpers.XPlayer.GetSteamID(self, player) end

---Checks for orders that execute immediately, such as ability toggles.
---
---**In-game check:** right: yes for a toggle and no for a move.
---
---Example `XHelpers.XPlayer:IsImmediateOrder(order)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@return boolean
function XHelpers.XPlayer.IsImmediateOrder(self, order) end

---Checks whether an order type bypasses the queue, including training and inventory actions.
---
---**In-game check:** differs in some looks: no for a move, and no for training a spell too, where its description says yes.
---
---The probe only described the two orders, it did not give them.
---
---Example `XHelpers.XPlayer:IsOrderIgnoresQueue(order)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@return boolean
function XHelpers.XPlayer.IsOrderIgnoresQueue(self, order) end

---Infers player-issued orders from the issuer, identifier and showEffects flag.
---
---**In-game check:** agrees so far, not proven: no for an order with the name of a script.
---
---An order without such a name was a no as well, so a yes was never seen. The probe only described its orders, all of them as given by `DOTA_ORDER_ISSUER_PASSED_UNIT_ONLY`.
---
---Example `XHelpers.XPlayer:IsPlayerOrder(order)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@return boolean
function XHelpers.XPlayer.IsPlayerOrder(self, order) end

---Temporarily mutes a player and schedules restoration while respecting existing mutes.
---
---**In-game check:** not called: left alone on purpose, because it acts on other players.
---
---Example `XHelpers.XPlayer:MutePlayerFor(player_id, duration)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param player_id integer
---@param duration number Effect duration.
---@return boolean
function XHelpers.XPlayer.MutePlayerFor(self, player_id, duration) end

---Submits a player report for the current lobby. Filters duplicate reasons for that account by default.
---
---**In-game check:** not called: left alone on purpose, because it acts on other players.
---
---Example `XHelpers.XPlayer:SendReport(account_id, reasons, game_time, force_reason)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param account_id any
---@param reasons any
---@param game_time number
---@param force_reason any
---@return boolean
function XHelpers.XPlayer.SendReport(self, account_id, reasons, game_time, force_reason) end

---Changes a player's mute state through Panorama.
---
---**In-game check:** not called: left alone on purpose, because it acts on other players.
---
---Example `XHelpers.XPlayer:SetMuted(player_id, state)`.
---@param self XHelpers.XPlayer Receiver supplied automatically by the colon call syntax.
---@param player_id integer
---@param state any
---@return any
function XHelpers.XPlayer.SetMuted(self, player_id, state) end
