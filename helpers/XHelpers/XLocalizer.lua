---@meta

---The XLocalizer subtable of XHelpers.
---@class XHelpers.XLocalizer
XHelpers.XLocalizer = {}

---Temporarily changes the locale for a function call, restoring it on normal return.
---
---**In-game check:** answers, gave what our own function gave.
---
---Example `XHelpers.XLocalizer:CallLocaledFunction(locale, category, func)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param locale any
---@param category any
---@param func function Function to invoke.
---@param ... any
---@return string
function XHelpers.XLocalizer.CallLocaledFunction(self, locale, category, func, ...) end

---Maps a game language name to a library language code, defaulting to Steam's current language.
---
---**In-game check:** right: the same as `XLocalizer:GetLanguage()`.
---
---Example `XHelpers.XLocalizer:GameLanguageToLanguage(language)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param language any
---@return any
function XHelpers.XLocalizer.GameLanguageToLanguage(self, language) end

---Reads the selected language from the hidden Language menu option.
---
---**In-game check:** answers, gave `"en"`.
---
---Example `XHelpers.XLocalizer:GetLanguage()`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@return string
function XHelpers.XLocalizer.GetLanguage(self) end

---Selects one of three Russian word forms by count, handling 11–14 specially. Returns nothing for other
---languages.
---
---**In-game check:** right: with `"ru"` the right form for 1, 3, 5, 11 and 21. The language is the short code: with `"english"` it gave `nil`.
---
---Example `XHelpers.XLocalizer:GetPluralForm(n, forms, language)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param n any
---@param forms any
---@param language any
---@return string|nil
function XHelpers.XLocalizer.GetPluralForm(self, n, forms, language) end

---Indexes abilities by owner for localized labels that include a hero or unit.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XLocalizer:Init()`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
function XHelpers.XLocalizer.Init(self) end

---Maps the supplied or selected language to an ISO 639 code.
---
---**In-game check:** differs: `en` gave `en-US.UTF8` and `ru` gave `ru-RU.UTF8`, but `english` and `russian` gave `nil`.
---
---**Correction:** The text says that it gives an ISO 639 code. It gives the name of a locale, and it wants the two letters, not the name of the language.
---
---Example `XHelpers.XLocalizer:LanguageToISO639(language)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param language any
---@return string|nil
function XHelpers.XLocalizer.LanguageToISO639(self, language) end

---Looks up a localized item or ability name, falling back to a readable version of its internal name.
---
---**In-game check:** right: the name the player reads in the game: Earth Spike for `lion_impale`, Blink Dagger for `item_blink`.
---
---Example `XHelpers.XLocalizer:LocalizeAbilityName(name)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return string
function XHelpers.XLocalizer.LocalizeAbilityName(self, name) end

---Builds an owner-aware localized ability label, handling items separately.
---
---**In-game check:** differs: `Earth Spike` for `lion_impale`, without a word on the hero. With `true` as the last value it gave `{ "Earth Spike", "npc_dota_hero_lion" }`.
---
---**Correction:** `return_table` is declared as a table. It is a yes or no: with `true` the name and the hero come as a list.
---
---Example `XHelpers.XLocalizer:LocalizeAbilityNameWithOwner(name, return_table)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param return_table? boolean
---@return string|table
function XHelpers.XLocalizer.LocalizeAbilityNameWithOwner(self, name, return_table) end

---Returns a localized primary attribute name for an attribute ID.
---
---**In-game check:** answers, gave `"Strength"`.
---
---Example `XHelpers.XLocalizer:LocalizeAttribute(attribute)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param attribute any
---@return string
function XHelpers.XLocalizer.LocalizeAttribute(self, attribute) end

---Looks up a translated team label by team ID.
---
---**In-game check:** answers, gave `nil`.
---
---Example `XHelpers.XLocalizer:LocalizeTeamID(team_id, season)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param team_id any
---@param season any
---@return any
function XHelpers.XLocalizer.LocalizeTeamID(self, team_id, season) end
