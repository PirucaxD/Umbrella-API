---@meta

---The XLocalizer subtable of XHelpers.
---@class XHelpers.XLocalizer
XHelpers.XLocalizer = {}

---Temporarily changes the locale for a function call, restoring it on normal return.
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
---Example `XHelpers.XLocalizer:GameLanguageToLanguage(language)`.
---Verified in game.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param language any
---@return string
function XHelpers.XLocalizer.GameLanguageToLanguage(self, language) end

---Reads the selected language from the hidden Language menu option.
---
---Example `XHelpers.XLocalizer:GetLanguage()`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@return string
function XHelpers.XLocalizer.GetLanguage(self) end

---Selects one of three Russian word forms by count, handling 11–14 specially. Returns nothing for other
---languages.
---
---Example `XHelpers.XLocalizer:GetPluralForm(n, forms, language)`.
---Verified in game.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param n any
---@param forms any
---@param language any
---@return string|nil
function XHelpers.XLocalizer.GetPluralForm(self, n, forms, language) end

---Indexes abilities by owner for localized labels that include a hero or unit.
---
---Example `XHelpers.XLocalizer:Init()`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
function XHelpers.XLocalizer.Init(self) end

---Maps a two-letter language code, or the selected language, to a locale name.
---
---Example `XHelpers.XLocalizer:LanguageToISO639(language)`.
---Returned en-US.UTF8 for `en` and nil for `english`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param language any
---@return string|nil
function XHelpers.XLocalizer.LanguageToISO639(self, language) end

---Looks up a localized item or ability name, falling back to a readable version of its internal name.
---
---Example `XHelpers.XLocalizer:LocalizeAbilityName(name)`.
---Verified in game.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return string
function XHelpers.XLocalizer.LocalizeAbilityName(self, name) end

---Builds an owner-aware localized ability label, handling items separately.
---
---Example `XHelpers.XLocalizer:LocalizeAbilityNameWithOwner(name, return_table)`.
---Returns a list with the name and the hero when `return_table` is true.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param return_table? boolean
---@return string|table
function XHelpers.XLocalizer.LocalizeAbilityNameWithOwner(self, name, return_table) end

---Returns a localized primary attribute name for an attribute ID.
---
---Example `XHelpers.XLocalizer:LocalizeAttribute(attribute)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param attribute any
---@return string
function XHelpers.XLocalizer.LocalizeAttribute(self, attribute) end

---Looks up a translated team label by team ID.
---
---Example `XHelpers.XLocalizer:LocalizeTeamID(team_id, season)`.
---@param self XHelpers.XLocalizer Receiver supplied automatically by the colon call syntax.
---@param team_id any
---@param season any
---@return any
function XHelpers.XLocalizer.LocalizeTeamID(self, team_id, season) end
