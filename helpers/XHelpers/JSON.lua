---@meta

---Encodes and decodes JSON data.
---@class XHelpers.JSON
XHelpers.JSON = {}

---Decodes JSON text to a Lua value.
---
---Example `XHelpers.JSON:decode(text)`.
---Verified in game.
---@param self XHelpers.JSON Receiver supplied automatically by the colon call syntax.
---@param text string Text to display or process.
---@return table
function XHelpers.JSON.decode(self, text) end

---Serializes a Lua value as JSON.
---
---Example `XHelpers.JSON:encode(value)`.
---Verified in game.
---@param self XHelpers.JSON Receiver supplied automatically by the colon call syntax.
---@param value any
---@return string
function XHelpers.JSON.encode(self, value) end
