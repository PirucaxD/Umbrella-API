---@meta

---The xbit subtable of XHelpers.
---@class XHelpers.xbit
XHelpers.xbit = {}

---Checks whether a mask contains every bit in a flag. Zero matches only zero and nil fails.
---
---**In-game check:** right: `(6, 2)` gave `true`, `(6, 1)` gave `false`.
---
---Example `XHelpers.xbit.contains(a, b)`.
---@param a any
---@param b any
---@return boolean
function XHelpers.xbit.contains(a, b) end

---Checks whether the mask contains every supplied flag using contains.
---
---**In-game check:** right: `(7, 1, 2)` gave `true`, `(5, 1, 2)` gave `false`.
---
---Example `XHelpers.xbit.contains_all(a)`.
---@param a any
---@param ... any
---@return boolean
function XHelpers.xbit.contains_all(a, ...) end

---Checks whether the mask contains any supplied flag using contains.
---
---**In-game check:** right: `(4, 1, 4)` gave `true`, `(4, 1, 2)` gave `false`.
---
---Example `XHelpers.xbit.contains_any(a)`.
---@param a any
---@param ... any
---@return boolean
function XHelpers.xbit.contains_any(a, ...) end
