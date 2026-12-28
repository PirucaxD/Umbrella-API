---@meta

---The XModifier subtable of XHelpers.
---@class XHelpers.XModifier
XHelpers.XModifier = {}

---Resolves dispel type from a live modifier's name, source ability and special cases.
---
---**In-game check:** answers, gave `0`: 171,823, `3`: 28,543, `2`: 28,211, `1`: 5,576.
---
---Example `XHelpers.XModifier:GetDispellableType(modifier)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@return any
function XHelpers.XModifier.GetDispellableType(self, modifier) end

---Returns time since last application, optionally measuring from creation instead.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XModifier:GetElapsedTime(modifier, use_creation_time)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@param use_creation_time number
---@return number
function XHelpers.XModifier.GetElapsedTime(self, modifier, use_creation_time) end

---Calculates remaining modifier time from application and expiry timestamps with special duration rules.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XModifier:GetRemainingTime(modifier)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@return number
function XHelpers.XModifier.GetRemainingTime(self, modifier) end

---Checks whether an active modifier can be dispelled based on buff type, dispel strength, expiry and aura
---state.
---
---**In-game check:** answers, gave `false`: 230,991, `true`: 3,162.
---
---Example `XHelpers.XModifier:IsDispellable(modifier, is_ally, strong)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@param is_ally boolean
---@param strong any
---@return boolean
function XHelpers.XModifier.IsDispellable(self, modifier, is_ally, strong) end

---Checks whether a modifier interrupts queued orders, falling back to the feared state.
---
---**In-game check:** differs in some looks. Closest to the modifier gives the state FEARED (196,818 of 196,820 looks, 181 telling).
---
---A yes for every fear we saw, such as Ringmaster's Tame the Beasts, and for the Spear of Mars that pins a hero to a wall (`modifier_mars_spear_impale`), which is a stun by its states. A no for all other stuns, for hexes, taunts and holds.
---
---Example `XHelpers.XModifier:IsInterruptsOrderQueue(modifier)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@return boolean
function XHelpers.XModifier.IsInterruptsOrderQueue(self, modifier) end

---Identifies Sentry Ward detection using the True Sight modifier and its source.
---
---**In-game check:** right. Same as `modifier_truesight` from a Sentry Ward (195,987 of 196,095 looks, 1,352 telling).
---
---A yes for true sight that comes from a Sentry Ward, a no for that of a tower. It also said yes in every look at a true sight whose source the documented calls did not give. Those that were written out fit an enemy ward that your team does not see, so it may tell you more than they do. That is a guess. It differed only in three of the six matches of 23 December, and agreed in all 165,442 looks since, 1,066 of them telling.
---
---Example `XHelpers.XModifier:IsSentryWard(modifier)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier userdata Modifier handle.
---@return boolean
function XHelpers.XModifier.IsSentryWard(self, modifier) end

---Resolves dispel type by modifier name and optional ability object or name.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetDispellableType` of the modifier's spell (164,837 of 175,746 looks, 38,189 of 43,804 telling).
---
---It judges the modifier itself, by its name, with the numbers of `Enum.DispellableTypes`. The documented call asks the spell behind the modifier, so the two can differ: 1 against 2 for `modifier_stunned`, 2 against 1 for the slow of `modifier_skeleton_king_hellfire_blast`, 3 against 2 for `modifier_chilling_touch`.
---
---Example `XHelpers.XModifier:RGetDispellableType(modifier_name, ability_or_name)`.
---@param self XHelpers.XModifier Receiver supplied automatically by the colon call syntax.
---@param modifier_name string Internal modifier name.
---@param ability_or_name string
---@return number
function XHelpers.XModifier.RGetDispellableType(self, modifier_name, ability_or_name) end
