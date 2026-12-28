---@meta

---The XRender subtable of XHelpers.
---@class XHelpers.XRender
XHelpers.XRender = {}

---Draws a world-space circle or arc with configurable visibility checks and segment count.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XRender:CircleInWorld(pos, radius, check_visible, normalize_z, color, thickness, startDeg, percentage, rounded, segments)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param pos any
---@param radius number Radius around the center point.
---@param check_visible any
---@param normalize_z any
---@param color Color Drawing color.
---@param thickness any
---@param startDeg any
---@param percentage any
---@param rounded any
---@param segments any
function XHelpers.XRender.CircleInWorld(self, pos, radius, check_visible, normalize_z, color, thickness, startDeg, percentage, rounded, segments) end

---Creates a circular warning marker with the supplied position, color and radius.
---
---**In-game check:** answers, gave `16777365`.
---
---Example `XHelpers.XRender:DrawAlert(position, radius, duration, color)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param position any
---@param radius number Radius around the center point.
---@param duration number Effect duration.
---@param color Color Drawing color.
---@return integer|userdata
function XHelpers.XRender.DrawAlert(self, position, radius, duration, color) end

---Reproduces an order's visual feedback from an event record or explicit type, target and position.
---
---**In-game check:** answers, gave nothing.
---
---It read `showEffects`, `order`, `target`, `position` and `queue` from `order`.
---
---Example `XHelpers.XRender:DrawFakeOrder(order, target, position, queue)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param order UnitOrderData Order being processed.
---@param target any
---@param position any
---@param queue boolean Append to the order queue.
---@return any
function XHelpers.XRender.DrawFakeOrder(self, order, target, position, queue) end

---Creates a square world-space warning marker with the supplied rotation and color.
---
---**In-game check:** answers, gave `16777366`.
---
---Example `XHelpers.XRender:DrawSquareAlert(position, radius, angle, duration, color)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param position any
---@param radius number Radius around the center point.
---@param angle number
---@param duration number Effect duration.
---@param color Color Drawing color.
---@return integer|userdata
function XHelpers.XRender.DrawSquareAlert(self, position, radius, angle, duration, color) end

---Looks up the primary attribute icon path by attribute ID.
---
---**In-game check:** answers, gave the path of the attribute's icon, in `panorama/images/primary_attribute_icons/`.
---
---Example `XHelpers.XRender:GetAttributeIconPath(attribute)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param attribute any
---@return any
function XHelpers.XRender.GetAttributeIconPath(self, attribute) end

---Looks up a unit icon path, falling back to LIB_RENDER for unlisted heroes.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.XRender:GetNPCIconPath(unit_name)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param unit_name string
---@return any
function XHelpers.XRender.GetNPCIconPath(self, unit_name) end

---Calculates normalized texture coordinates for a one-based grid cell index and cell dimensions.
---
---**In-game check:** answers, gave `0`, `0`, `0.125`, `0.125`.
---
---Example `XHelpers.XRender:GridSpritesheetUV(path, tile, tile_width, tile_height)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param path any
---@param tile any
---@param tile_width any
---@param tile_height any
---@return any
---@return any
---@return any
---@return any
function XHelpers.XRender.GridSpritesheetUV(self, path, tile, tile_width, tile_height) end

---Resolves the atlas page and UV coordinates for a global index across multiple image grids.
---
---**In-game check:** answers, gave `1`, `0`, `0`, `0.125`, `0.125`.
---
---Example `XHelpers.XRender:PagedGridSpritesheetUV(paths, tile, tile_width, tile_height)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param paths any
---@param tile any
---@param tile_width any
---@param tile_height any
---@return any
---@return any
---@return any
---@return any
---@return any
function XHelpers.XRender.PagedGridSpritesheetUV(self, paths, tile, tile_width, tile_height) end

---Creates a local visual ping at the specified point using the selected marker type.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `XHelpers.XRender:PingLocal(position, ping_type, color, sound)`.
---@param self XHelpers.XRender Receiver supplied automatically by the colon call syntax.
---@param position any
---@param ping_type any
---@param color Color Drawing color.
---@param sound any
function XHelpers.XRender.PingLocal(self, position, ping_type, color, sound) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function XHelpers.XRender.FilledCircleProgress(...) end
