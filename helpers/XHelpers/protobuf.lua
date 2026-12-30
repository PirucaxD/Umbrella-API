---@meta

---Converts between Protocol Buffers messages and JSON.
---@class XHelpers.protobuf
XHelpers.protobuf = {}

---Converts a binary protobuf message of the given type to JSON.
---
---Example `XHelpers.protobuf.decodeToJSON(message_type, buffer, size)`.
---Verified in game.
---@param message_type string
---@param buffer any
---@param size integer
---@return string
function XHelpers.protobuf.decodeToJSON(message_type, buffer, size) end

---Converts an existing protobuf message object to JSON.
---
---Example `XHelpers.protobuf.decodeToJSONfromObject(object)`.
---Verified in game.
---@param object any
---@return string
function XHelpers.protobuf.decodeToJSONfromObject(object) end

---Observed in the game, not documented yet.
---
---Example `XHelpers.protobuf.decodeToJSONfromString(...)`.
---Only the name was recovered.
---@param ... any
---@return any
function XHelpers.protobuf.decodeToJSONfromString(...) end

---Serializes JSON to a protobuf message with binary and size fields.
---
---Example `XHelpers.protobuf.encodeFromJSON(message_type, json)`.
---Verified in game.
---@param message_type string
---@param json string
---@return table
function XHelpers.protobuf.encodeFromJSON(message_type, json) end
