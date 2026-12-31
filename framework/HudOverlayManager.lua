---@meta

---Retrieves and caches HUD panels, scale factors and geometry.
---@class HudOverlayManager
HudOverlayManager = {}

---Initializes the panel, scale and bounds caches.
---
---Example `HudOverlayManager:constructor()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.constructor(self) end

---Resolves the root panel for the current context.
---
---Example `HudOverlayManager:context_panel()`.
---Not found in the game.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function HudOverlayManager.context_panel(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GetGlyphBounds(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GetGlyphBounds(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GetInventoryBounds(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GetInventoryBounds(self, ...) end

---Computes or reuses the bounds of an inventory slot. Set overwrite_cache to refresh the measurement.
---
---Example `HudOverlayManager:GetInventorySlotBounds(slot)`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@param overwrite_cache? boolean
---@return Vec2
---@return Vec2
function HudOverlayManager.GetInventorySlotBounds(self, slot, overwrite_cache) end

---Resolves the panel for an inventory slot.
---
---Example `HudOverlayManager:GetInventorySlotPanel(slot)`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return PanoramaPanel|nil
function HudOverlayManager.GetInventorySlotPanel(self, slot) end

---Reads the scale of the lower HUD panel.
---
---Example `HudOverlayManager:GetLowerHudScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return number
function HudOverlayManager.GetLowerHudScale(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GetMinimapScale(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GetMinimapScale(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GetRoshanTimerBounds(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GetRoshanTimerBounds(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GetScanBounds(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GetScanBounds(self, ...) end

---Reads the scale of the shop launcher.
---
---Example `HudOverlayManager:GetShopLauncherScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return number
function HudOverlayManager.GetShopLauncherScale(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GetTormentorTimerBounds(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GetTormentorTimerBounds(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:GlyphPanel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.GlyphPanel(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:InventoryPanel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.InventoryPanel(self, ...) end

---Verifies that a cached inventory panel still refers to the requested slot.
---
---Example `HudOverlayManager:is_inventory_slot_panel_valid(slot)`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param slot integer Slot number.
---@return boolean
function HudOverlayManager.is_inventory_slot_panel_valid(self, slot) end

---Returns the lower HUD panel.
---
---Example `HudOverlayManager:lower_hud_panel()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function HudOverlayManager.lower_hud_panel(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:minimap_panel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.minimap_panel(self, ...) end

---Refreshes cached layout data after the ability bar changes.
---
---Example `HudOverlayManager:OnAbilityLayoutChanged()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.OnAbilityLayoutChanged(self) end

---Clears references to the previous match's HUD panels.
---
---Example `HudOverlayManager:OnGameEnd()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.OnGameEnd(self) end

---Discards cached panel information before a reload.
---
---Example `HudOverlayManager:OnPreReload()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.OnPreReload(self) end

---Forgets inventory slot panel references.
---
---Example `HudOverlayManager:reset_inventory_slots_panel_cache()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.reset_inventory_slots_panel_cache(self) end

---Clears the cached panel references.
---
---Example `HudOverlayManager:reset_panel_caches()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.reset_panel_caches(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetGlyphBoundsCache(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetGlyphBoundsCache(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetInventoryBoundsCache(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetInventoryBoundsCache(self, ...) end

---Invalidates the stored inventory slot bounds.
---
---Example `HudOverlayManager:ResetInventorySlotsBoundsCache()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetInventorySlotsBoundsCache(self) end

---Forgets the lower HUD scale.
---
---Example `HudOverlayManager:ResetLowerHudScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetLowerHudScale(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetMinimapPanelsBoundsCache(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetMinimapPanelsBoundsCache(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetMinimapScale(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetMinimapScale(self, ...) end

---Clears cached panel bounds.
---
---Example `HudOverlayManager:ResetPanelBoundsCache()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetPanelBoundsCache(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetRoshanTimerBoundsCache(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetRoshanTimerBoundsCache(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetScanBoundsCache(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetScanBoundsCache(self, ...) end

---Forgets the shop button scale.
---
---Example `HudOverlayManager:ResetShopLauncherScale()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
function HudOverlayManager.ResetShopLauncherScale(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ResetTormentorTimerBoundsCache(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ResetTormentorTimerBoundsCache(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:right_flare_panel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.right_flare_panel(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:RoshanTimerPanel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.RoshanTimerPanel(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:ScanPanel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.ScanPanel(self, ...) end

---Returns the shop launcher panel.
---
---Example `HudOverlayManager:shop_launcher_panel()`.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@return PanoramaPanel|nil
function HudOverlayManager.shop_launcher_panel(self) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:StashPanel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.StashPanel(self, ...) end

---Observed in the game, not documented yet.
---
---Example `HudOverlayManager:TormentorTimerPanel(...)`.
---Only the name was recovered.
---@param self HudOverlayManager Receiver supplied automatically by the colon call syntax.
---@param ... any
---@return any
function HudOverlayManager.TormentorTimerPanel(self, ...) end
