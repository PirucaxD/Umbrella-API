---@meta

---The toml subtable of XHelpers.
---@class XHelpers.toml
XHelpers.toml = {}

---Encodes a Lua table as TOML with multiline strings disabled by default.
---
---**In-game check:** answers, gave a text in TOML with `a = 1`, `[b]` and `c = "x"`, for the table with the same content.
---
---Example `XHelpers.toml.encode(input_table, options)`.
---@param input_table table
---@param options? table
---@return string
function XHelpers.toml.encode(input_table, options) end

---Parses TOML from a file or string with depth, size and date conversion settings.
---
---**In-game check:** right: the text `a = 1`, `[b]`, `c = "x"` came back as a table, with `{ load_from_string = true }`.
---
---Example `XHelpers.toml.parse(filename, options)`.
---@param filename string
---@param options table
---@return table
function XHelpers.toml.parse(filename, options) end
