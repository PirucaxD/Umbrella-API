---@meta

---Caches hero, item and ability properties from KeyValues files.
---@class KV_LIB
---@field loaded_kvs table Referenced by jungle_bot.
KV_LIB = {}

---Parses AbilityBehavior into a bitmask of item or ability behavior flags.
---
---**In-game check:** differs in some looks. Closest to `Ability.GetBehavior(ability, true)` (29,334 of 31,443 looks, 29,126 of 31,235 telling).
---
---Not the whole mask. The probe wrote out 35 spells and items, and in each a flag was missing. Mostly it is a high one, 33, 38, 43, 44, 45, 48, 49 or 50, counted from 0 (38 for Blink Dagger, 49 for innate abilities such as Runic Infusion). For six it was 0 (HIDDEN), for two 27 (IGNORE_BACKSWING), and for one of Riki's 6 (NOT_LEARNABLE). It never had one too many, and what to aim at, passive, channelled and toggle were right in all 35. For three other spells one of these is missing, see `HasAbilityBehavior`. Use instead: `Ability.GetBehavior` for a live spell.
---
---Example `KV_LIB:GetAbilityBehavior(ability_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return number
function KV_LIB.GetAbilityBehavior(self, ability_name) end

---Maps an AbilityCastAnimation name to an Enum.GameActivity value.
---
---**In-game check:** answers, gave `1510`: 1, `1511`: 1, `1522`: 1, `1514`: 1, others 2.
---
---nil for a spell without an animation of its own.
---
---Example `KV_LIB:GetAbilityCastAnimation(ability_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return number|nil
function KV_LIB.GetAbilityCastAnimation(self, ability_name) end

---Extracts AbilityValues or merges the legacy AbilitySpecial entries.
---
---**In-game check:** right. Same as as many entries as the spell's `AbilityValues` (25,676 of 25,676 looks, 25,676 telling).
---
---The spell's values as in the game files, and an empty table for a spell without any. Only the number of the entries was held against the live spell.
---
---Example `KV_LIB:GetAbilityKVS(ability_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table
function KV_LIB.GetAbilityKVS(self, ability_name) end

---Returns special value keys, or the whole value table when the flag is set.
---
---**In-game check:** right. Same as as many entries as the spell's `AbilityValues` (25,676 of 25,676 looks, 25,676 telling).
---
---The names of the spell's values, and an empty table for a spell without any (190 looks). Only their number was held against the live spell.
---
---Example `KV_LIB:GetAbilitySpecialKeys(ability_name, as_hm)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param as_hm? any
---@return table
function KV_LIB.GetAbilitySpecialKeys(self, ability_name, as_hm) end

---Returns the full DOTAAbilities record for an ability or item, or an empty table if absent.
---
---**In-game check:** right with a limit: 7,823 of 7,828 spell values equal to a table made from the data files in UCZone's folder.
---
---The whole record of a spell or item from the framework's copy of the game files. Its values are in the field `AbilityValues`, each one a text or a table. Which of the two can change with the framework, so be ready for both: since 24 December an entry that has nothing but a `value` comes as plain text. In a table `value` is the base value, and what a spell gains with the hero's level stands next to it: add `hero_levelup` once for every `levelup_interval` levels of the hero, or for every level when no interval is given. That sum was the live value in every look but those at Arc Warden's Tempest Double before he had learned it: the live spell says 0 then. Talents and area bonuses are in neither of the two. The copy can be behind the game: after a patch it kept Engorge's old cooldown of 13, 9 and 5 seconds where the game said 30.
---
---Example `KV_LIB:GetAbilitySpecialKeyValues(ability_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@return table|userdata
function KV_LIB.GetAbilitySpecialKeyValues(self, ability_name) end

---Looks up a top-level property, then checks special values and unwraps a nested value field.
---
---**In-game check:** right with a limit: `Ability.GetLevelSpecialValueFor` in 329 of 347 reads. The others had a talent or an area bonus on the live spell.
---
---It gives the text of the game file, for example `"1.0 1.5 2.0 2.5"` for the root of Bex's Cosmic Horrors, not the number at your level. It is the base value: talents, area bonuses and what a spell gains with the hero's level are not in it. The last of these stands in the record of `GetAbilitySpecialKeyValues`.
---
---Example `KV_LIB:GetAbilitySpecialValue(ability_name, value_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param value_name string
---@return string|table
function KV_LIB.GetAbilitySpecialValue(self, ability_name, value_name) end

---Returns a hero facet record by index using the original JSON key order.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `KV_LIB:GetFacetDataFromID(hero_name, facet_id)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@param facet_id any
---@return any
function KV_LIB.GetFacetDataFromID(self, hero_name, facet_id) end

---Looks up a facet by internal name in the hero's Facets section.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `KV_LIB:GetFacetDataFromName(hero_name, facet_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@param facet_name string
---@return any
function KV_LIB.GetFacetDataFromName(self, hero_name, facet_name) end

---Resolves a facet index to its name using __jsonorder.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `KV_LIB:GetFacetNameFromID(hero_name, facet_id)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param hero_name string Internal hero name.
---@param facet_id any
---@return any
function KV_LIB.GetFacetNameFromID(self, hero_name, facet_id) end

---Reads the primary attribute, falling back to npc_dota_hero_base.
---
---**In-game check:** answers, for 129 heroes: `"DOTA_ATTRIBUTE_STRENGTH"`: 36, `"DOTA_ATTRIBUTE_INTELLECT"`: 35, `"DOTA_ATTRIBUTE_AGILITY"`: 35, `"DOTA_ATTRIBUTE_ALL"`: 23.
---
---Example `KV_LIB:GetHeroAttribute(name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return any
function KV_LIB.GetHeroAttribute(self, name) end

---Returns cached KeyValues or loads JSON on first access. Returns an empty table if loading fails.
---
---**In-game check:** right: the whole table of the game's data, Lion among its heroes.
---
---Example `KV_LIB:GetKV(name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return table
function KV_LIB.GetKV(self, name) end

---Merges a hero or unit record with its corresponding base definition.
---
---**In-game check:** answers, for 488 units: a table.
---
---The unit's record from the framework's copy of the game files, with the fields it leaves out filled in from the base unit. For 43 names that is wrong, such as the second and third ward of Shadow Shaman or Lycan's wolves: their record has a field `include_keys_from` with the name of the unit they take the rest from, and this function does not follow it. More: docs/game-data.md. Use instead: for a record with `include_keys_from`: `XNPC:RGetAttackCapability`, `XNPC:RGetMovementCapability` and `xkv:GetUnitAbilities`, which ask by name as well.
---
---Example `KV_LIB:GetUnitKV(name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return table|nil
function KV_LIB.GetUnitKV(self, name) end

---Tests whether the ability behavior shares any bits with the supplied mask.
---
---**In-game check:** differs in some looks. Closest to that flag in `Ability.GetBehavior(ability, true)` (208,716 of 208,761 looks, 35,874 of 35,919 telling).
---
---Give it the flag as a number (`Enum.AbilityBehavior`). A text raises an error inside the library. It said that Dragon Blood is not passive, that Primal Beast's Pulverize and Lich's Sinister Gaze are not channelled and that Roshan's Banner has no area, where the documented call has the flag. It differed on six days up to 28 December, and agreed in all 2,534 looks of the demo game since, 453 of them telling.
---
---Example `KV_LIB:HasAbilityBehavior(ability_name, behavior)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param ability_name string Internal ability name.
---@param behavior integer
---@return boolean
function KV_LIB.HasAbilityBehavior(self, ability_name, behavior) end

---Caches HeroID-to-name mappings and returns the internal name for a numeric ID.
---
---**In-game check:** right: `Engine.GetHeroNameByID` for the ids 1 and 74 (`npc_dota_hero_antimage`, `npc_dota_hero_invoker`).
---
---Example `KV_LIB:HeroIDToName(id)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param id any
---@return string
function KV_LIB.HeroIDToName(self, id) end

---Checks AllowedInBackpack. A missing flag on a known item counts as permission.
---
---**In-game check:** answers, for 566 items: `true`: 558, `false`: 8.
---
---By name it said yes for 558 of 566 items.
---
---Example `KV_LIB:IsItemAllowedInBackpack(item_name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function KV_LIB.IsItemAllowedInBackpack(self, item_name) end

---Checks the item's ItemIsNeutralActiveDrop flag.
---
---**In-game check:** agrees so far, not proven: no for Blink Dagger.
---
---By name it said yes for 153 of 566 items, the same number as `XHelpers.XItem.RIsNeutralItem`.
---
---Example `KV_LIB:IsItemNeutral(name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return boolean
function KV_LIB.IsItemNeutral(self, name) end

---Reads a JSON file from assets/data and caches its parsed contents in loaded_kvs.
---
---**In-game check:** answers, gave a table with `neutral_items`.
---
---Example `KV_LIB:LoadKVfromAssetsJSON(name)`.
---@param self KV_LIB Receiver supplied automatically by the colon call syntax.
---@param name string Lookup name.
---@return any
function KV_LIB.LoadKVfromAssetsJSON(self, name) end
