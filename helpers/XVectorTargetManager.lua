---@meta

---Creates controllers for vector-targeted abilities.
---@class XVectorTargetManager
---@field __vector_targets table Referenced by xlib_bundled.
---@field __vector_targets_auto_cache any Referenced by xlib_bundled.
---@field __vector_targets_auto_cancellable_cache any Referenced by xlib_bundled.
XVectorTargetManager = {}

---Creates a two-point targeting controller.
---
---**In-game check:** answers, gave a table with `__auto`, `__color`, `__end_position`, `__end_width`, `__fixed_length`, `__fx`, `__max_length`, `__start_position` and more.
---
---Example `XVectorTargetManager:XVectorTarget(position, color)`.
---@param self XVectorTargetManager Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param color Color Drawing color.
---@return __XVectorTarget
function XVectorTargetManager.XVectorTarget(self, position, color) end
