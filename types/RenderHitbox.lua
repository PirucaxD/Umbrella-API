---@meta

---Represents an interactive region from LIB_RENDER.hitbox_array.
---@class RenderHitbox
local RenderHitbox = {}

---Deletes the interactive region and unregisters its handlers.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `hitbox:delete()`.
---Observed as `LIB_RENDER.hitbox_array[98].delete`.
---@param self RenderHitbox Receiver supplied automatically by the colon call syntax.
function RenderHitbox.delete(self) end

---Checks whether the hitbox should be disabled.
---
---**In-game check:** answers, gave a table with `block_dota_input`, `disable_func`, `func`, `id_x`, `key_code`, `last_curtime`, `last_usage_time`, `on_frame_enabled` and more.
---
---Example `hitbox:disable_condition(new_disable_fn)`.
---Observed as `LIB_RENDER.hitbox_array[98].disable_condition`.
---@param self RenderHitbox Receiver supplied automatically by the colon call syntax.
---@param new_disable_fn function
---@return any
function RenderHitbox.disable_condition(self, new_disable_fn) end

---Handles the region becoming inactive.
---
---**In-game check:** answers, gave `false`.
---
---Example `hitbox.disable_func()`.
---Observed as `LIB_RENDER.hitbox_array[98].disable_func`.
---@return any
function RenderHitbox.disable_func() end

---Runs the primary action associated with the region.
---
---**In-game check:** right: our own function ran.
---
---Example `hitbox.func()`.
---Observed as `LIB_RENDER.hitbox_array[98].func`.
function RenderHitbox.func() end

---Updates the region's interaction state for this frame.
---
---**In-game check:** answers, gave a table with `block_dota_input`, `disable_func`, `func`, `id_x`, `key_code`, `last_curtime`, `last_usage_time`, `on_frame_enabled` and more.
---
---**Correction:** No return is declared. It gives the region itself back.
---
---Example `hitbox:on_frame(enable)`.
---Observed as `LIB_RENDER.hitbox_array[98].on_frame`.
---@param self RenderHitbox Receiver supplied automatically by the colon call syntax.
---@param enable boolean
---@return RenderHitbox
function RenderHitbox.on_frame(self, enable) end

---Handles a single key press in the region.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `hitbox:on_key_event_once(data)`.
---Observed as `LIB_RENDER.hitbox_array[98].on_key_event_once`.
---@param self RenderHitbox Receiver supplied automatically by the colon call syntax.
---@param data table Input data for this handler.
function RenderHitbox.on_key_event_once(self, data) end

---Forwards a key event to the registered one-shot handler.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `hitbox.on_key_event_once_cb(data)`.
---Observed as `LIB_RENDER.hitbox_array[98].on_key_event_once_cb`.
---@param data table Input data for this handler.
function RenderHitbox.on_key_event_once_cb(data) end

---Changes the key associated with the region.
---
---**In-game check:** answers, gave a table with `block_dota_input`, `disable_func`, `func`, `id_x`, `is_active`, `key_code`, `last_curtime`, `last_usage_time` and more.
---
---Example `hitbox:override_key_code(new_key_code)`.
---Observed as `LIB_RENDER.hitbox_array[98].override_key_code`.
---@param self RenderHitbox Receiver supplied automatically by the colon call syntax.
---@param new_key_code any
---@return any
function RenderHitbox.override_key_code(self, new_key_code) end

---Handles the button release for this region.
---
---**In-game check:** answers, gave nothing.
---
---Example `hitbox.release_func()`.
---Observed as `LIB_RENDER.hitbox_array[98].release_func`.
---@return any
function RenderHitbox.release_func() end
