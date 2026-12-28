---@meta

---Retrieves and caches HUD panels, scale factors and geometry.
---@class HudOverlayManager
HudOverlayManager = {}

---Initializes the panel, scale and bounds caches.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:constructor()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.constructor(self) end

---Resolves the root panel for the current context.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `HudOverlayManager:context_panel()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function HudOverlayManager.context_panel(self) end

---Computes or reuses the bounds of an inventory slot. Set overwrite_cache to refresh the measurement.
---
---**In-game check:** answers, gave a point on the screen, a point on the screen.
---
---Example `HudOverlayManager:GetInventorySlotBounds(slot)`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@param overwrite_cache? boolean
---@return any
---@return any
function HudOverlayManager.GetInventorySlotBounds(self, slot, overwrite_cache) end

---Resolves the panel for an inventory slot.
---
---**In-game check:** answers, gave an object.
---
---Example `HudOverlayManager:GetInventorySlotPanel(slot)`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return PanoramaPanel|nil
function HudOverlayManager.GetInventorySlotPanel(self, slot) end

---Reads the scale of the lower HUD panel.
---
---**In-game check:** answers, gave `1`.
---
---Example `HudOverlayManager:GetLowerHudScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return number
function HudOverlayManager.GetLowerHudScale(self) end

---Reads the scale of the shop launcher.
---
---**In-game check:** answers, gave `0.471`.
---
---Example `HudOverlayManager:GetShopLauncherScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return number
function HudOverlayManager.GetShopLauncherScale(self) end

---Verifies that a cached inventory panel still refers to the requested slot.
---
---**In-game check:** answers, gave `true`.
---
---Example `HudOverlayManager:is_inventory_slot_panel_valid(slot)`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return boolean
function HudOverlayManager.is_inventory_slot_panel_valid(self, slot) end

---Returns the lower HUD panel.
---
---**In-game check:** answers, gave an object.
---
---Example `HudOverlayManager:lower_hud_panel()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function HudOverlayManager.lower_hud_panel(self) end

---Refreshes cached layout data after the ability bar changes.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `HudOverlayManager:OnAbilityLayoutChanged()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.OnAbilityLayoutChanged(self) end

---Clears references to the previous match's HUD panels.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:OnGameEnd()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.OnGameEnd(self) end

---Discards cached panel information before a reload.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:OnPreReload()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.OnPreReload(self) end

---Forgets inventory slot panel references.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:reset_inventory_slots_panel_cache()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.reset_inventory_slots_panel_cache(self) end

---Clears the cached panel references.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:reset_panel_caches()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.reset_panel_caches(self) end

---Invalidates the stored inventory slot bounds.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `HudOverlayManager:ResetInventorySlotsBoundsCache()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetInventorySlotsBoundsCache(self) end

---Forgets the lower HUD scale.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:ResetLowerHudScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetLowerHudScale(self) end

---Clears cached panel bounds.
---
---**In-game check:** runs: our calls and the library's own went through without an error.
---
---Example `HudOverlayManager:ResetPanelBoundsCache()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetPanelBoundsCache(self) end

---Forgets the shop button scale.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `HudOverlayManager:ResetShopLauncherScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetShopLauncherScale(self) end

---Returns the shop launcher panel.
---
---**In-game check:** answers, gave an object.
---
---Example `HudOverlayManager:shop_launcher_panel()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function HudOverlayManager.shop_launcher_panel(self) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GetGlyphBounds(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GetInventoryBounds(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GetMinimapScale(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GetRoshanTimerBounds(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GetScanBounds(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GetTormentorTimerBounds(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.GlyphPanel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.InventoryPanel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetGlyphBoundsCache(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetInventoryBoundsCache(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetMinimapPanelsBoundsCache(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetMinimapScale(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetRoshanTimerBoundsCache(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetScanBoundsCache(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ResetTormentorTimerBoundsCache(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.RoshanTimerPanel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.ScanPanel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.StashPanel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.TormentorTimerPanel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.minimap_panel(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function HudOverlayManager.right_flare_panel(...) end
