---@meta

---Implements HudOverlayManager methods on its prototype table.
---@class __HudOverlayManager
__HudOverlayManager = {}

---Initializes the panel, scale and bounds caches.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:constructor()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.constructor(self) end

---Resolves the root panel for the current context.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `__HudOverlayManager:context_panel()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function __HudOverlayManager.context_panel(self) end

---Computes or reuses the bounds of an inventory slot. Set overwrite_cache to refresh the measurement.
---
---**In-game check:** answers, gave a point on the screen, a point on the screen.
---
---Example `__HudOverlayManager:GetInventorySlotBounds(slot)`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@param overwrite_cache? boolean
---@return any
---@return any
function __HudOverlayManager.GetInventorySlotBounds(self, slot, overwrite_cache) end

---Resolves the panel for an inventory slot.
---
---**In-game check:** answers, gave an object.
---
---Example `__HudOverlayManager:GetInventorySlotPanel(slot)`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return PanoramaPanel|nil
function __HudOverlayManager.GetInventorySlotPanel(self, slot) end

---Reads the scale of the lower HUD panel.
---
---**In-game check:** answers, gave `1`.
---
---Example `__HudOverlayManager:GetLowerHudScale()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return number
function __HudOverlayManager.GetLowerHudScale(self) end

---Reads the scale of the shop launcher.
---
---**In-game check:** answers, gave `0.471`.
---
---Example `__HudOverlayManager:GetShopLauncherScale()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return number
function __HudOverlayManager.GetShopLauncherScale(self) end

---Verifies that a cached inventory panel still refers to the requested slot.
---
---**In-game check:** answers, gave `true`.
---
---Example `__HudOverlayManager:is_inventory_slot_panel_valid(slot)`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return boolean
function __HudOverlayManager.is_inventory_slot_panel_valid(self, slot) end

---Returns the lower HUD panel.
---
---**In-game check:** answers, gave an object.
---
---Example `__HudOverlayManager:lower_hud_panel()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function __HudOverlayManager.lower_hud_panel(self) end

---Refreshes cached layout data after the ability bar changes.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:OnAbilityLayoutChanged()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.OnAbilityLayoutChanged(self) end

---Clears references to the previous match's HUD panels.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:OnGameEnd()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.OnGameEnd(self) end

---Discards cached panel information before a reload.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:OnPreReload()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.OnPreReload(self) end

---Forgets inventory slot panel references.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:reset_inventory_slots_panel_cache()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.reset_inventory_slots_panel_cache(self) end

---Clears the cached panel references.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:reset_panel_caches()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.reset_panel_caches(self) end

---Invalidates the stored inventory slot bounds.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:ResetInventorySlotsBoundsCache()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.ResetInventorySlotsBoundsCache(self) end

---Forgets the lower HUD scale.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:ResetLowerHudScale()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.ResetLowerHudScale(self) end

---Clears cached panel bounds.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:ResetPanelBoundsCache()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.ResetPanelBoundsCache(self) end

---Forgets the shop button scale.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__HudOverlayManager:ResetShopLauncherScale()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
function __HudOverlayManager.ResetShopLauncherScale(self) end

---Returns the shop launcher panel.
---
---**In-game check:** answers, gave an object.
---
---Example `__HudOverlayManager:shop_launcher_panel()`.
---@param self __HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function __HudOverlayManager.shop_launcher_panel(self) end
