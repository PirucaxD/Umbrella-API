---@meta

---Provides web requests, server time and token creation.
---@class HTTP
HTTP = {}

---Builds a JWT from the encoded header, payload and signing key.
---
---**In-game check:** right: the known HS256 token when header and content are handed over as JSON texts.
---
---Example `HTTP.BuildJWT(header, payload, key)`.
---@param header string
---@param payload string
---@param key string
---@return string
function HTTP.BuildJWT(header, payload, key) end

---Reads the time reported by the server.
---
---**In-game check:** answers, gave a time of this decade, in seconds.
---
---Example `HTTP.GetServerTime()`.
---@return number
function HTTP.GetServerTime() end

---Sends an HTTP request and forwards the response to a callback with optional context.
---
---**In-game check:** not called: left alone on purpose, because it asks the web.
---
---Example `HTTP.Request(method, url, data, callback)`.
---@param method string
---@param url string
---@param data table Input data for this handler.
---@param callback function Callback function.
---@param param? any
---@return boolean
function HTTP.Request(method, url, data, callback, param) end
