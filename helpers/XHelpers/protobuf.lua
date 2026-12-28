---@meta

---Converts between Protocol Buffers messages and JSON.
---@class XHelpers.protobuf
XHelpers.protobuf = {}

---Converts a binary protobuf message of the given type to JSON.
---
---**In-game check:** right: our numbers after the way there and back.
---
---Example `XHelpers.protobuf.decodeToJSON(message_type, buffer, size)`.
---@param message_type string
---@param buffer any
---@param size integer
---@return string
function XHelpers.protobuf.decodeToJSON(message_type, buffer, size) end

---Converts an existing protobuf message object to JSON.
---
---**In-game check:** right: a text in JSON.
---
---Example `XHelpers.protobuf.decodeToJSONfromObject(object)`.
---@param object any
---@return string
function XHelpers.protobuf.decodeToJSONfromObject(object) end

---Serializes JSON to a protobuf message with binary and size fields.
---
---**In-game check:** right: a table with `binary` and `size`, and `decodeToJSON` gave our numbers back.
---
---Example `XHelpers.protobuf.encodeFromJSON(message_type, json)`.
---@param message_type string
---@param json string
---@return table
function XHelpers.protobuf.encodeFromJSON(message_type, json) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.protobuf.decodeToJSONfromString(...) end
