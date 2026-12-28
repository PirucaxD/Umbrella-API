---@meta

---Positions controlled units relative to a target.
---@class Bdbl
Bdbl = {}

---Selects a controlled unit for repositioning relative to the target.
---
---**In-game check:** answers: nil for a list with your own hero alone.
---
---It is meant for several units under control.
---
---**Correction:** The declared return is `userdata`. It can be nil.
---
---Example `Bdbl.get_best_unit_in_orbwalker(units, target)`.
---@param units table
---@param target any
---@return userdata|nil
function Bdbl.get_best_unit_in_orbwalker(units, target) end

---Computes a ground position from the source, target and extra spacing.
---
---**In-game check:** answers, gave a point.
---
---Not understood. With 0 as `extra_offset` it gave a point 200 units away from the target in six of ten looks that were written out, and one 156 to 5,527 units away in the others.
---
---Example `Bdbl.get_position(source, target, extra_offset)`.
---@param source any
---@param target any
---@param extra_offset any
---@return Vector
function Bdbl.get_position(source, target, extra_offset) end

---Clears the stored formation around the current target.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `Bdbl.surround_reset()`.
function Bdbl.surround_reset() end

---Tries to assign surrounding positions to controlled units and reports whether it succeeded.
---
---**In-game check:** answers, gave `false`.
---
---Example `Bdbl.try_surround_block(target, player_ref)`.
---@param target any
---@param player_ref userdata
---@return boolean
function Bdbl.try_surround_block(target, player_ref) end
