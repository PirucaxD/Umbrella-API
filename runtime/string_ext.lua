---@meta

---Capitalizes the first letter or each word.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.capitalize(str)`.
---@param str string Input string.
---@param every? boolean
---@return string
function string.capitalize(str, every) end

---Tests for a suffix within a range of the input.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.endswith(str, value, start, end_)`.
---@param str string Input string.
---@param value string
---@param start any
---@param end_ any
---@return boolean
function string.endswith(str, value, start, end_) end

---Decodes pairs of hexadecimal digits into bytes.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.fromhex(str)`.
---@param str string Input string.
---@return string
function string.fromhex(str) end

---Removes specified characters from the beginning.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.lstrip(str, characters)`.
---@param str string Input string.
---@param characters string
---@return string
function string.lstrip(str, characters) end

---Extracts JavaScript comments in source order.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.parse_js_comments(js_code)`.
---@param js_code string
---@return table
function string.parse_js_comments(js_code) end

---Finds the last occurrence in the specified range.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.rfind(str, value, start, end_)`.
---@param str string Input string.
---@param value string
---@param start any
---@param end_ any
---@return integer
function string.rfind(str, value, start, end_) end

---Removes specified characters from the end.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.rstrip(str, characters)`.
---@param str string Input string.
---@param characters string
---@return string
function string.rstrip(str, characters) end

---Splits on a separator with an optional limit and pattern mode.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.split(str, sep)`.
---@param str string Input string.
---@param sep string
---@param maxsplit? integer
---@param patterned? boolean
---@return string[]
function string.split(str, sep, maxsplit, patterned) end

---Tests for a prefix within the given range.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.startswith(str, value, start, end_)`.
---@param str string Input string.
---@param value string
---@param start any
---@param end_ any
---@return boolean
function string.startswith(str, value, start, end_) end

---Strips the specified characters from both ends.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.strip(str, characters)`.
---@param str string Input string.
---@param characters string
---@return string
function string.strip(str, characters) end

---Encodes bytes as hexadecimal digits.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `string.tohex(str)`.
---@param str string Input string.
---@return string
function string.tohex(str) end
