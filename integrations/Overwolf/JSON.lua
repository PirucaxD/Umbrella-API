---@meta

---The JSON subtable of Overwolf.
---@class Overwolf.JSON
Overwolf.JSON = {}

---Returns a string representation of the JSON helper.
---
---**In-game check:** answers, gave `"JSON_encode/decode_package"`.
---
---Example `local text = tostring(Overwolf.JSON)`.
---@return any
function Overwolf.JSON.__tostring() end

---Converts a JSON value to a numeric representation.
---
---**In-game check:** answers, gave `{ N = 5, S = "5" }`.
---
---Example `Overwolf.JSON:asNumber(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.asNumber(self, arg2) end

---Parses JSON text into Lua values.
---
---**In-game check:** right: `('{"a":[1,2]}')` came back as the table it says.
---
---Example `Overwolf.JSON:decode(arg2, arg3, arg4)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3? any Positional argument. The original name is unavailable or repeated.
---@param arg4? any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.decode(self, arg2, arg3, arg4) end

---Serializes a Lua value to JSON.
---
---**In-game check:** right: `({ a = 1 })` gave `{"a":1}`.
---
---Example `Overwolf.JSON:encode(arg2, arg3, arg4)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3? any Positional argument. The original name is unavailable or repeated.
---@param arg4? any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.encode(self, arg2, arg3, arg4) end

---Serializes a value with indentation and line breaks.
---
---**In-game check:** our calls raised an error: invalid conversion specification: '%0s'.
---
---Example `Overwolf.JSON:encode_pretty(arg2, arg3, arg4)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@param arg4 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.encode_pretty(self, arg2, arg3, arg4) end

---Requests numeric treatment during serialization.
---
---**In-game check:** answers, gave `5`.
---
---Example `Overwolf.JSON:forceNumber(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.forceNumber(self, arg2) end

---Requests string treatment during serialization.
---
---**In-game check:** answers, gave `"5"`.
---
---Example `Overwolf.JSON:forceString(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.forceString(self, arg2) end

---Tests for a JSON number.
---
---**In-game check:** answers, gave `5`.
---
---Example `Overwolf.JSON:isNumber(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.isNumber(self, arg2) end

---Tests for a JSON string.
---
---**In-game check:** answers, gave `nil`.
---
---Example `Overwolf.JSON:isString(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.isString(self, arg2) end

---Creates a JSON codec with the supplied settings.
---
---**In-game check:** answers, gave an empty table.
---
---Example `Overwolf.JSON:new(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return table|nil
function Overwolf.JSON.new(self, arg2) end

---Creates a table explicitly marked as a JSON array.
---
---**In-game check:** answers, gave `{ 1, 2 }`.
---
---Example `Overwolf.JSON:newArray(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.newArray(self, arg2) end

---Creates a table explicitly marked as a JSON object.
---
---**In-game check:** answers, gave `{ a = 1 }`.
---
---Example `Overwolf.JSON:newObject(arg2)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.newObject(self, arg2) end

---Handles a JSON parsing error.
---
---**In-game check:** right: it raises an error with the message we handed over.
---
---Example `Overwolf.JSON:onDecodeError(arg2, arg3, arg4, arg5)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@param arg4 any Positional argument. The original name is unavailable or repeated.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.onDecodeError(self, arg2, arg3, arg4, arg5) end

---Handles an HTML response where JSON was expected.
---
---**In-game check:** right: it raises an error with the message we handed over.
---
---Example `Overwolf.JSON:onDecodeOfHTMLError(arg2, arg3, arg4, arg5)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@param arg4 any Positional argument. The original name is unavailable or repeated.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.onDecodeOfHTMLError(self, arg2, arg3, arg4, arg5) end

---Handles an attempt to decode a missing value.
---
---**In-game check:** right: it raises an error with the message we handed over.
---
---Example `Overwolf.JSON:onDecodeOfNilError(arg2, arg3, arg4, arg5)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@param arg4 any Positional argument. The original name is unavailable or repeated.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.onDecodeOfNilError(self, arg2, arg3, arg4, arg5) end

---Handles a JSON serialization error.
---
---**In-game check:** right: it raises an error with the message we handed over.
---
---Example `Overwolf.JSON:onEncodeError(arg2, arg3)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.onEncodeError(self, arg2, arg3) end

---Handles unexpected text after a complete JSON value.
---
---**In-game check:** right: it raises an error that says trailing garbage.
---
---Example `Overwolf.JSON:onTrailingGarbage(arg2, arg3, arg4, arg5)`.
---Only the positional arity was recovered.
---@param self Overwolf.JSON Receiver supplied automatically by the colon call syntax.
---@param arg2 any Positional argument. The original name is unavailable or repeated.
---@param arg3 any Positional argument. The original name is unavailable or repeated.
---@param arg4 any Positional argument. The original name is unavailable or repeated.
---@param arg5 any Positional argument. The original name is unavailable or repeated.
---@return any
function Overwolf.JSON.onTrailingGarbage(self, arg2, arg3, arg4, arg5) end
