---@meta

---Registers extension modules, connects event handlers and provides calculations beyond the base API.
---@class XHelpers
---@field JSON XHelpers.JSON
---@field Timers XHelpers.Timers
---@field XAbility XHelpers.XAbility
---@field XEntity XHelpers.XEntity
---@field XGridNav XHelpers.XGridNav
---@field XHTTP XHelpers.XHTTP
---@field XHero XHelpers.XHero
---@field XInput XHelpers.XInput
---@field XItem XHelpers.XItem
---@field XLazyTable XHelpers.XLazyTable
---@field XLocalizer XHelpers.XLocalizer
---@field XMiniMap XHelpers.XMiniMap
---@field XModifier XHelpers.XModifier
---@field XNPC XHelpers.XNPC
---@field XNeutralCamps XHelpers.XNeutralCamps
---@field XOrderQueue XHelpers.XOrderQueue
---@field XPanorama XHelpers.XPanorama
---@field XPlayer XHelpers.XPlayer
---@field XRender XHelpers.XRender
---@field XTree XHelpers.XTree
---@field XVectorTargetManager XHelpers.XVectorTargetManager
---@field cachetools XHelpers.cachetools
---@field protobuf XHelpers.protobuf
---@field schema_validator XHelpers.schema_validator
---@field toml XHelpers.toml
---@field xbit XHelpers.xbit
---@field xkeyvalues XHelpers.xkeyvalues
---@field xkv XHelpers.xkv
---@field xmath XHelpers.xmath
---@field xstring XHelpers.xstring
---@field xtable XHelpers.xtable
---@field xutil XHelpers.xutil
---@field is_serverside boolean Indicates whether the environment runs on the server.
---@field XRune any Referenced by failswitch.
XHelpers = {}

---Registers a named module. Replaces an existing entry and logs a warning on duplicate names.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.AddModule(name, module)`.
---@param name string Lookup key in XHelpers.
---@param module table Module table to register.
function XHelpers.AddModule(name, module) end

---Stores a script by name and calls WrapCallbacks. Logs a warning if the name already exists.
---
---**In-game check:** answers, gave an empty table.
---
---Example `XHelpers.AddScript(name, script)`.
---@param name string Lookup name.
---@param script table Script callback table.
---@return table
function XHelpers.AddScript(name, script) end

---Deprecated wrapper for WrapCallbacks. Logs a warning before forwarding the script.
---
---**In-game check:** answers, gave an empty table.
---
---Example `XHelpers.BaseScript(script)`.
---@param script table Script callback table.
---@return table
function XHelpers.BaseScript(script) end

---Calls a named handler on subscribed modules and scripts. Caches subscribers and returns result/script
---pairs.
---
---**In-game check:** right: our own module was called.
---
---Example `XHelpers.EmitCallback(callback_name)`.
---@param callback_name string Event name or callback ID.
---@param ... any
---@return table
function XHelpers.EmitCallback(callback_name, ...) end

---Returns the build identifier in name and the display label in pretty_name.
---
---**In-game check:** answers, gave a table with `name` and `pretty_name`.
---
---Example `XHelpers.GetBuildInfo()`.
---@return table
function XHelpers.GetBuildInfo() end

---Lists known events, optionally limited to handlers the supplied script implements.
---
---**In-game check:** right: 80 events without a table, and the 5 handlers of the probe for the probe's own table.
---
---Example `XHelpers.GetCallbacks(script)`.
---@param script table Script callback table.
---@return table
function XHelpers.GetCallbacks(script) end

---Returns the named XHelpers member only if it is a table.
---
---**In-game check:** right with a limit: the library `XHelpers.XNPC` for `XNPC`, and nil for a name that does not exist.
---
---Example `XHelpers.GetModule(module_name)`.
---@param module_name string Module registry key.
---@return table|nil
function XHelpers.GetModule(module_name) end

---Returns a shallow copy of the registered module names.
---
---**In-game check:** answers, gave a list of 32 texts.
---
---Example `XHelpers.GetModuleList()`.
---@return table
function XHelpers.GetModuleList() end

---Looks up a registered script by name. Returns nothing if absent.
---
---**In-game check:** agrees so far, not proven: nil for a name that does not exist. A real script was not asked for.
---
---Example `XHelpers.GetScript(script_name)`.
---@param script_name string Script registry name.
---@return table|nil
function XHelpers.GetScript(script_name) end

---Lists the keys in the script registry.
---
---**In-game check:** answers, gave a list of 7 texts.
---
---Example `XHelpers.GetScriptList()`.
---@return table
function XHelpers.GetScriptList() end

---Checks for the beta build or a developer override.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.IsBetaOrOverride()`.
---@return boolean
function XHelpers.IsBetaOrOverride() end

---Tests whether the build name is dev.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.IsClientSide()`.
---@return boolean
function XHelpers.IsClientSide() end

---Reads the developer flag through is_dev.
---
---**In-game check:** answers, gave `false`.
---
---Example `XHelpers.IsDev()`.
---@return boolean
function XHelpers.IsDev() end

---Returns the stored first-load flag.
---
---**In-game check:** answers, gave `true`.
---
---Example `XHelpers.IsFirstLoad()`.
---@return boolean
function XHelpers.IsFirstLoad() end

---Returns the current update tick stored by the library.
---
---**In-game check:** answers, gave `4540`.
---
---Example `XHelpers.UpdateTick()`.
---@return number
function XHelpers.UpdateTick() end

---Binds script methods to CallbacksManager and calls Init and RegLocalizerTokens when present.
---
---**In-game check:** answers, gave an empty table.
---
---Example `XHelpers.WrapCallbacks(script)`.
---@param script table Script callback table.
---@param name? string Lookup name.
---@return table
function XHelpers.WrapCallbacks(script, name) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.IsGameThreadReady(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.IsSameMatchReload(...) end

---A table of functions seen in the game. By its name it makes a pool of something. Of what, we do not know.
XHelpers.PoolManager = {}

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.PoolManager.new(...) end
