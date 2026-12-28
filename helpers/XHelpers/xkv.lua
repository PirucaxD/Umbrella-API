---@meta

---Reads KeyValues data with hero-specific and ability-specific rules.
---@class XHelpers.xkv
XHelpers.xkv = {}

---Facet ID to name placeholder. The recovered implementation always returns nil.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.xkv:FacetIDToName(hero_name, facet_id)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@param facet_id any
---@return nil
function XHelpers.xkv.FacetIDToName(self, hero_name, facet_id) end

---Facet name to ID placeholder. The recovered implementation always returns nil.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.xkv:FacetNameToID(hero_name, facet_name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@param facet_name string
---@return nil
function XHelpers.xkv.FacetNameToID(self, hero_name, facet_name) end

---Looks up an ability or item in DOTAAbilities by name, returning an empty table when absent.
---
---**In-game check:** agrees so far, not proven. Same as at least one entry for a real name (26,643 of 26,643 looks, 26,643 telling).
---
---It had something for every name of the matches. What is in the record was not held against anything.
---
---Example `XHelpers.xkv:GetAbilityKeyValues(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return table|userdata
function XHelpers.xkv.GetAbilityKeyValues(self, name) end

---Copies AbilityValues, optionally splitting level values and converting numeric fields.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetLevelSpecialValueFor` for three keys (19,931 of 20,957 looks, 19,931 of 20,957 telling).
---
---The base values from the framework's copy of the game files. Talents and what a spell gains with the hero's level are not in them: 30 against 32 for Crystal Maiden's Glacial Guard at the first level, 2.5 against 2.6 for Juggernaut's Bladeform. A helper spell such as Bex's `bex_shriek_stop` has no `AbilityValues`, and its cooldown was missing in the answer. For a spell that has an entry without a base value, such as one that only counts with a Shard, it ends in an error inside the library ("attempt to index a nil value (local 'str')"), so call it through `pcall`. That is worked out from the counts of three matches: 17 times the names that had answered were as many as the names without such an entry. Use instead: `Ability.GetLevelSpecialValueFor` for a live spell.
---
---Example `XHelpers.xkv:GetAbilitySpecials(name, return_simple)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param return_simple any
---@return table
function XHelpers.xkv.GetAbilitySpecials(self, name, return_simple) end

---Counts slots before AbilityTalentStart, defaulting to nine when the field is missing.
---
---**In-game check:** answers, for 129 heroes: `9`: 123, `11`: 2, `14`: 2, `16`: 1, others 1.
---
---9 for 123 of the 129 heroes, 10 to 16 for the other six.
---
---Example `XHelpers.xkv:GetHeroAbilityCount(hero_name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@return number
function XHelpers.xkv.GetHeroAbilityCount(self, hero_name) end

---Lists one facet's abilities. Numeric IDs rely on FacetIDToName, which returns nil in this version.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.xkv:GetHeroFacetAbilities(name, facet)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param facet any
---@return table
function XHelpers.xkv.GetHeroFacetAbilities(self, name, facet) end

---Collects ability names from all hero facets except those marked Deprecated.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.xkv:GetHeroFacetsAbilities(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return table
function XHelpers.xkv.GetHeroFacetsAbilities(self, name) end

---Maps AttributePrimary to Enum.Attributes, using the base hero record and then DOTA_ATTRIBUTE_INVALID as
---fallbacks.
---
---**In-game check:** answers, for 129 heroes: `0`: 36, `2`: 35, `1`: 35, `3`: 23.
---
---Example `XHelpers.xkv:GetHeroPrimaryAttribute(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return any
function XHelpers.xkv.GetHeroPrimaryAttribute(self, name) end

---Searches KV_LIB, the local cache and a JSON asset in order, returning an empty table if unavailable.
---
---**In-game check:** right: the whole table of the game's data, Lion among its heroes.
---
---Example `XHelpers.xkv:GetKV(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return table
function XHelpers.xkv.GetKV(self, name) end

---Collects unique neutral abilities in the order of localized neutral names.
---
---**In-game check:** answers, gave a list of 68 texts.
---
---Example `XHelpers.xkv:GetNeutralAbilities()`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@return table
function XHelpers.xkv.GetNeutralAbilities(self) end

---Returns zero-based ability slots by unit name, optionally including talents.
---
---**In-game check:** answers, for 488 units: a table.
---
---The names of the unit's abilities in the order of its slots, without the empty ones. It was the list of the game's file for all 359 units in it, also for the 43 that take over from another one.
---
---Example `XHelpers.xkv:GetUnitAbilities(name, include_talents)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@param include_talents boolean
---@return table
function XHelpers.xkv.GetUnitAbilities(self, name, include_talents) end

---Counts ability slots using GetHeroAbilityCount for heroes.
---
---**In-game check:** answers: 9 for Anti-Mage, as `GetHeroAbilityCount`.
---
---Example `XHelpers.xkv:GetUnitAbilityCount(unit_name, exclude_empty, fast)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@param exclude_empty? boolean
---@param fast? any
---@return number
function XHelpers.xkv.GetUnitAbilityCount(self, unit_name, exclude_empty, fast) end

---Looks up a hero or unit and merges base properties. Unknown names return an empty table.
---
---**In-game check:** right. The field `MovementSpeed`: `NPC.GetBaseSpeed` (5,595 of 5,595 looks, 5,595 telling).
---
---Only the field `MovementSpeed` was held against the game, and only for heroes. The function of the same name in `KV_LIB` has wrong records for 43 units that take over from another one. Whether this one does too was not asked.
---
---Example `XHelpers.xkv:GetUnitKV(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return table
function XHelpers.xkv.GetUnitKV(self, name) end

---Reads eight slots from AbilityTalentStart and maps talent names to Enum.TalentTypes keys.
---
---**In-game check:** answers, for 129 heroes: a table.
---
---Example `XHelpers.xkv:GetUnitTalents(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return any
function XHelpers.xkv.GetUnitTalents(self, name) end

---Builds item, recipe, neutral item and ability indexes from loaded game data.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.xkv:Init()`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
function XHelpers.xkv.Init(self) end

---Loads a named JSON file from assets/data and caches the decoded table in loaded_kvs.
---
---**In-game check:** answers, gave a table with `neutral_items`.
---
---Example `XHelpers.xkv:LoadKVfromAssetsJSON(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return any
function XHelpers.xkv.LoadKVfromAssetsJSON(self, name) end

---Placeholder for VPK KeyValues loading. The recovered function body is empty.
---
---**In-game check:** answers, gave nothing for `npc_heroes`: its body is empty.
---
---Example `XHelpers.xkv:LoadKVfromVPK(name)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
function XHelpers.xkv.LoadKVfromVPK(self, name) end

---Determines when a special value satisfies the supplied test, including upgrade conditions.
---
---**In-game check:** answers, gave `{ "special_bonus_unique_lion_4" }`.
---
---It read `value` from `special`.
---
---Example `XHelpers.xkv:RGetSpecialRequirements(special, condition)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param special any
---@param condition? any
---@return table|nil
function XHelpers.xkv.RGetSpecialRequirements(self, special, condition) end

---Resolves a numeric special value for a level and conditions. Returns zero at level zero or for a missing
---value.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetLevelSpecialValueFor` (58,640 of 60,176 looks, 58,640 of 60,176 telling).
---
---It wants one entry of a spell's `AbilityValues`, not the whole table. It gives the base value, without what the spell gains with the hero's level: 30 against 32 for Crystal Maiden's Glacial Guard, 10 against 12.5 for Slark's Essence Shift. Since the probe compares with the base too, from the match of Legion Commander on, every look at such a value fits. The other looks that were written out are a talent (120 against 420 for Ancient Apparition's Chilling Touch), the bigger areas of a Rubick with his Curiosity (300 against 302), Ogre Magi's Multicast, which goes up with his strength (75 against 78), and values that the game works out live, for which it says 0: 1.667 for Axe's One Man Army, 198.5 for Techies' Mutually Assured Destruction, 4.3 for Io's Equilibrium. Use instead: `Ability.GetLevelSpecialValueFor` for a live spell.
---
---Example `XHelpers.xkv:RParseSpecials(special, level, ctx)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param special any
---@param level integer Level used for the lookup.
---@param ctx table Context supplied by the caller.
---@return number
function XHelpers.xkv.RParseSpecials(self, special, level, ctx) end

---Splits flag names, looks them up in an enum and sums the values. Unknown names contribute zero.
---
---**In-game check:** right: 3 for `A|B` with A = 1 and B = 2, and 1 for `A|C`.
---
---It keeps the spaces, so `A | B` split at `|` gave 0. The game files write it with spaces: `" | "` as the delimiter should work, which is not tested.
---
---Example `XHelpers.xkv:RParseSum(value, enum, delimiter)`.
---@param self XHelpers.xkv Receiver supplied automatically by the colon call syntax.
---@param value any
---@param enum table
---@param delimiter any
---@return number
function XHelpers.xkv.RParseSum(self, value, enum, delimiter) end
