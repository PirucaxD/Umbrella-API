---@meta

---The XItem subtable of XHelpers.
---@class XHelpers.XItem
XHelpers.XItem = {}

---Collects normal and quickcast bindings for the item's slot. Returns an empty table if the slot is unknown.
---
---**In-game check:** answers, gave a table with `normal`.
---
---Example `XHelpers.XItem:GetKeybinds(item)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item userdata Item handle.
---@return table
function XHelpers.XItem.GetKeybinds(self, item) end

---Finds an item's slot by reference in the owner's inventory cache.
---
---**In-game check:** differs in some looks. Closest to the slot of `NPC.GetItemByIndex`, counted from 0 (15,088 of 15,123 looks, 13,282 of 13,317 telling).
---
---Counted from 0, as `NPC.GetItemByIndex` does. In two or three of a thousand looks it was wrong, and the name says why: it remembers. Mostly it gave nil for an item that was there, and a few times a slot in which something else lay by then, such as 7 for a Dust in slot 1. Three items that a Lion had just got in a demo game were all nil. It differed on six days up to 28 December, and agreed in all 131 looks of the demo game since, 107 of them telling. Use instead: `NPC.GetItemByIndex` for each slot.
---
---Example `XHelpers.XItem:GetSlotCached(item, owner)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item userdata Item handle.
---@param owner userdata
---@return integer|nil
function XHelpers.XItem.GetSlotCached(self, item, owner) end

---Builds item categories from KeyValues, resolves recipes and sorts entries by cost.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XItem:Init()`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
function XHelpers.XItem.Init(self) end

---Reads ItemCost by item name and returns zero if it cannot be converted to a number.
---
---**In-game check:** differs in some looks. Closest to `Item.GetCost` (14,216 of 15,123 looks, 10,866 of 11,773 telling).
---
---The price of one piece. `Item.GetCost` goes by what is left in the stack: 100 against 500 for five town portal scrolls, 90 against 60 for two of three tangos. The same goes for wards: 50 against 100 for sentries.
---
---Example `XHelpers.XItem:RGetCost(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return number
function XHelpers.XItem.RGetCost(self, item_name) end

---Finds the category whose item list includes the supplied name.
---
---**In-game check:** answers, for 566 items: `nil`: 377, `"Save"`: 23, `"Magic"`: 20, `"Sustainability"`: 12, others 134.
---
---A word such as `"Boots"`, `"Magic"`, `"Save"` or `"Disable"`. nil for 377 of 566 items.
---
---**Correction:** The declared return is `string`. It is nil for an item without a category.
---
---Example `XHelpers.XItem:RGetItemCategory(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return string|nil
function XHelpers.XItem.RGetItemCategory(self, item_name) end

---Parses recipe components and selects the main component using cost and recipe status.
---
---**In-game check:** answers, for 562 items: `nil`: 508, `"item_boots"`: 8, `"item_blink"`: 6, `"item_ghost"`: 4, others 36.
---
---Example `XHelpers.XItem:RGetMainItemInRecipe(item_name, not_strict)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@param not_strict? any
---@return any
function XHelpers.XItem.RGetMainItemInRecipe(self, item_name, not_strict) end

---Looks up the neutral item tier, returning zero for unknown or non-neutral items.
---
---**In-game check:** answers, for 566 items: `0`: 518, `"1"`: 12, `"3"`: 12, `"2"`: 12, others 12.
---
---A text, `"1"` to `"4"` in the games, and the number 0 for an item that is not neutral. Use `tonumber` on it.
---
---**Correction:** The declared return is `number`. For a neutral item it is a text.
---
---Example `XHelpers.XItem:RGetNeutralItemTier(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return string|number
function XHelpers.XItem.RGetNeutralItemTier(self, item_name) end

---Checks whether any requested item is a direct component of a recipe.
---
---**In-game check:** right: yes for Ogre Axe in Black King Bar and no for Blink Dagger.
---
---Example `XHelpers.XItem:RHasAnyItemInRecipe(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@param ... any
---@return boolean
function XHelpers.XItem.RHasAnyItemInRecipe(self, item_name, ...) end

---Searches a recipe and its nested component recipes for the requested items.
---
---**In-game check:** right: yes for Ogre Axe in Black King Bar and no for Blink Dagger.
---
---Ogre Axe is a direct part of that recipe, so the case does not show what the recursion adds.
---
---Example `XHelpers.XItem:RHasAnyItemInRecipeRecursive(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@param ... any
---@return boolean
function XHelpers.XItem.RHasAnyItemInRecipeRecursive(self, item_name, ...) end

---Classifies basic purchases using recipes and item-specific exceptions.
---
---**In-game check:** answers, for 566 items: `false`: 486, `true`: 80.
---
---Example `XHelpers.XItem:RIsBasics(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function XHelpers.XItem.RIsBasics(self, item_name) end

---Checks ItemIsNeutralPassiveDrop for passive neutral enhancements.
---
---**In-game check:** answers, for 566 items: `false`: 531, `true`: 35.
---
---Example `XHelpers.XItem:RIsNeutralEnhancement(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function XHelpers.XItem.RIsNeutralEnhancement(self, item_name) end

---Checks ItemIsNeutralActiveDrop for active neutral items.
---
---**In-game check:** answers, for 566 items: `false`: 413, `true`: 153.
---
---Example `XHelpers.XItem:RIsNeutralItem(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function XHelpers.XItem.RIsNeutralItem(self, item_name) end

---Checks the item's ItemRecipe flag in KeyValues.
---
---**In-game check:** right with a limit: yes for the recipe of Black King Bar and no for Blink Dagger, and `Item.IsRecipe` for live items in all looks but one.
---
---Example `XHelpers.XItem:RIsRecipe(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function XHelpers.XItem.RIsRecipe(self, item_name) end

---Checks whether the item has the SecretShop flag.
---
---**In-game check:** answers, for 566 items: `false`: 550, `true`: 16.
---
---Example `XHelpers.XItem:RIsSecretShop(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function XHelpers.XItem.RIsSecretShop(self, item_name) end

---Classifies item upgrades using recipe data and item-specific exceptions.
---
---**In-game check:** answers, for 566 items: `false`: 327, `true`: 239.
---
---Example `XHelpers.XItem:RIsUpgrades(item_name)`.
---@param self XHelpers.XItem Receiver supplied automatically by the colon call syntax.
---@param item_name string Internal item name.
---@return boolean
function XHelpers.XItem.RIsUpgrades(self, item_name) end

---Returns a copy of the item list sorted by category and within-category rules.
---
---**In-game check:** right. Same as as many entries as you hand in (1,947 of 1,947 looks, 1,947 telling). Same as every name you hand in (1,946 of 1,946 looks, 1,946 telling).
---
---Hand it a list of item names, and you get the same names back in another order. In the lists that were written out boots come first, then wards, then Iron Branches and what is used up, then the other small parts, and last what is built from them, such as a Magic Wand. It does not take item handles: with more than one of them it stops inside the library ("attempt to index a userdata value (local 'name')").
---
---Example `XHelpers.XItem.SortedByCategory(items)`.
---@param items table
---@return string[]
function XHelpers.XItem.SortedByCategory(items) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XItem.RCanBeUsedWithoutInventory(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XItem.RIsAllowedInBackpack(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XItem.RIsPurchasable(...) end
