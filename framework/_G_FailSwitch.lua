---@meta

---Checks conditions before using abilities and items, including rules for area effects and the minimap.
---@class _G_FailSwitch
---@field abilities_config _G_FailSwitch.abilities_config
---@field failswitch_settings _G_FailSwitch.failswitch_settings
---@field ability_failswitches AbilitySwitchGroup[] Indexed groups of rules for individual abilities.
---@field enable any Referenced by hero_utility_helpers.
---@field failswitches OrderSwitchGroup[] Indexed rules for submitted orders.
_G_FailSwitch = {}

---Checks warning display time and removes expired effects from the cache.
---
---**In-game check:** answers, gave `false`.
---
---Example `_G_FailSwitch:ClearAlert(id)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param id any
---@return boolean
function _G_FailSwitch.ClearAlert(self, id) end

---Normalizes related item and ability names to a shared settings key.
---
---**In-game check:** right. Same as the name handed in (26,643 of 26,643 looks, 26,643 telling).
---
---It is there to take a level off a name. No name with a level came up.
---
---Example `_G_FailSwitch:GeneralizeAbilityName(ability_name, failswitch)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param failswitch? any
---@return string
function _G_FailSwitch.GeneralizeAbilityName(self, ability_name, failswitch) end

---Builds the Refresher checklist from the current hero, map mode, and options.
---
---**In-game check:** answers, gave `{ "lion_impale", "lion_voodoo", "lion_mana_drain", "lion_finger_of_death" }`.
---
---Example `_G_FailSwitch:GetRefresherFailSwitchAbilities()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@return table
function _G_FailSwitch.GetRefresherFailSwitchAbilities(self) end

---Initializes order validation rules, parameters, and interface controls.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `_G_FailSwitch:Init()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.Init(self) end

---Reads the saved setting for an ability check, falling back to the supplied default.
---
---**In-game check:** answers, gave `false`.
---
---Example `_G_FailSwitch:IsAbilityEnabled(name, ability_name, abilities_field, default, abilities_ht)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param ability_name string Internal ability name.
---@param abilities_field any
---@param default any Fallback or initial value.
---@param abilities_ht any
---@return boolean
function _G_FailSwitch.IsAbilityEnabled(self, name, ability_name, abilities_field, default, abilities_ht) end

---Checks whether the ability's area filter defaults to heroes only.
---
---**In-game check:** answers, gave `false`.
---
---Example `_G_FailSwitch:IsAoEFailSwitchHeroesOnlyByDefault(ability_name)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function _G_FailSwitch.IsAoEFailSwitchHeroesOnlyByDefault(self, ability_name) end

---Checks whether an ability or item belongs on the Refresher checklist, excluding internal entries.
---
---**In-game check:** answers, gave `true`: 16,648, `false`: 9,995.
---
---Whether the spell or item is on the list the fail switch goes through before a Refresher Orb. Asked by name only.
---
---Example `_G_FailSwitch:IsRefresherFailSwitchAbility(ability_or_name, stolen, facet)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param ability_or_name string
---@param stolen? any
---@param facet? any
---@return boolean
function _G_FailSwitch.IsRefresherFailSwitchAbility(self, ability_or_name, stolen, facet) end

---Examines behavior flags to determine whether the ability is excluded from Refresher checks by default.
---
---**In-game check:** answers, gave `false`: 22,257, `true`: 4,386.
---
---A yes means that this check skips the spell unless you say otherwise.
---
---Example `_G_FailSwitch:IsRefresherFailSwitchExceptionByDefault(ability_name)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return boolean
function _G_FailSwitch.IsRefresherFailSwitchExceptionByDefault(self, ability_name) end

---Draws a minimap hover warning using configured timing, size, and visibility options.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:OnDraw()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.OnDraw(self) end

---In demo mode, checks a new NPC after 0.1 seconds and refreshes the menu if it is a true hero.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:OnEntityCreate(entity)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function _G_FailSwitch.OnEntityCreate(self, entity) end

---Refreshes the menu when a true hero is removed in demo mode.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:OnEntityDestroy(entity)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param entity userdata Entity handle.
function _G_FailSwitch.OnEntityDestroy(self, entity) end

---Updates menu availability after a match ends.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `_G_FailSwitch:OnGameEnd()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.OnGameEnd(self) end

---Connects settings to their update handlers when the game thread starts.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `_G_FailSwitch:OnGameThreadInit()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.OnGameThreadInit(self) end

---Validates a pending order against active rules and may cancel it and display a warning.
---
---**In-game check:** answers, gave `true` for `nevermore_requiem`.
---
---It read `showEffects`, `ability`, `order`, `identifier`, `target`, `npc` and `player` from `data`.
---
---Example `_G_FailSwitch:OnPrepareUnitOrders(data)`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
---@param data table Input data for this handler.
---@return boolean
function _G_FailSwitch.OnPrepareUnitOrders(self, data) end

---Tracks minimap cursor presence and hover start time.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:OnUpdate()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.OnUpdate(self) end

---Rebuilds checks for available abilities, accounting for names and hero facets.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:UpdateAbilitiesFailSwitches()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.UpdateAbilitiesFailSwitches(self) end

---Updates hero selection controls according to match state.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:UpdateMenu()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.UpdateMenu(self) end

---Refreshes the ability list, icons, rule toggles, and target filters.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:UpdateMenuAbilities()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.UpdateMenuAbilities(self) end

---Applies the selected ability configuration mode for the current hero and map.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:UpdateMenuAbilitiesConfig()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.UpdateMenuAbilitiesConfig(self) end

---Refreshes the Refresher ability list with icons and default exceptions.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `_G_FailSwitch:UpdateMenuRefresherAbilities()`.
---@param self _G_FailSwitch Receiver supplied automatically by the colon call syntax.
function _G_FailSwitch.UpdateMenuRefresherAbilities(self) end
