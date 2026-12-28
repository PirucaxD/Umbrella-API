---@meta

---Adds ability-specific checks to the cursor controller.
---@class G_cursor_caster_condition_functions
G_cursor_caster_condition_functions = {}

---Checks the cursor-controller condition for Echo Slash.
---
---**In-game check:** answers, gave `true`.
---
---Example `G_cursor_caster_condition_functions.kez_echo_slash()`.
---@return boolean
function G_cursor_caster_condition_functions.kez_echo_slash() end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function G_cursor_caster_condition_functions.magnataur_reverse_polarity(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function G_cursor_caster_condition_functions.mirana_leap(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function G_cursor_caster_condition_functions.zuus_heavenly_jump(...) end
