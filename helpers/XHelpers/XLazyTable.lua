---@meta

---The XLazyTable subtable of XHelpers.
---@class XHelpers.XLazyTable
XHelpers.XLazyTable = {}

---Creates a table with lazily computed fields. Exposes rules as __template and stored values as __raw.
---
---Example `XHelpers.XLazyTable:new(template)`.
---Verified in game.
---@param self XHelpers.XLazyTable Receiver supplied automatically by the colon call syntax.
---@param template any
---@return table|nil
function XHelpers.XLazyTable.new(self, template) end

---Replaces a field rule in __template and returns the same lazy table.
---
---Example `XHelpers.XLazyTable:set(lt, key, value)`.
---Verified in game.
---@param self XHelpers.XLazyTable Receiver supplied automatically by the colon call syntax.
---@param lt any
---@param key any
---@param value any
---@return table
function XHelpers.XLazyTable.set(self, lt, key, value) end
