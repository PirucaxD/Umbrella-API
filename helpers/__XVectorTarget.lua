---@meta

---Tracks and processes the second point in vector targeting.
---@class __XVectorTarget
__XVectorTarget = {}

---Gets or sets automatic mode and updates the XVectorTargetManager cache.
---
---**In-game check:** right: `(false)` gave `false`.
---
---Example `__XVectorTarget:Auto(auto)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param auto any
---@return any
function __XVectorTarget.Auto(self, auto) end

---Gets or changes the indicator color and updates its particle control point.
---
---**In-game check:** right: it gave back the color we had set.
---
---Example `__XVectorTarget:Color(color)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param color Color Drawing color.
---@return Color
function __XVectorTarget.Color(self, color) end

---Creates the cone indicator particle in world space and initializes its parameters.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__XVectorTarget:constructor(position, color)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param position Vector Position in the coordinate space used by this method.
---@param color Color Drawing color.
function __XVectorTarget.constructor(self, position, color) end

---Calls the registered cleanup handler, releases the particle effect, and removes registration.
---
---**In-game check:** right: our own function, set for its end, ran.
---
---Example `__XVectorTarget:Destroy(cancelled)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param cancelled any
function __XVectorTarget.Destroy(self, cancelled) end

---Checks whether the indicator has been destroyed.
---
---**In-game check:** right: `false` before `Destroy` and `true` after it.
---
---Example `__XVectorTarget:Destroyed()`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@return boolean
function __XVectorTarget.Destroyed(self) end

---Gets or sets the world-space endpoint and synchronizes the particle effect.
---
---**In-game check:** right: it gave back the place we had set.
---
---Example `__XVectorTarget:EndPosition(end_position)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param end_position any
---@return any
function __XVectorTarget.EndPosition(self, end_position) end

---Gets or sets the end width, defaulting to -1.
---
---**In-game check:** right: `(240)` gave `240`.
---
---Example `__XVectorTarget:EndWidth(end_width)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param end_width any
---@return number
function __XVectorTarget.EndWidth(self, end_width) end

---Gets or sets the fixed indicator length. A value of -1 disables the constraint.
---
---**In-game check:** right: `(700)` gave `700`.
---
---Example `__XVectorTarget:FixedLength(fixed_length)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param fixed_length any
---@return number
function __XVectorTarget.FixedLength(self, fixed_length) end

---Gets or sets the maximum indicator length. A value of -1 removes the limit.
---
---**In-game check:** right: `(800)` gave `800`.
---
---Example `__XVectorTarget:MaxLength(max_length)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param max_length any
---@return number
function __XVectorTarget.MaxLength(self, max_length) end

---Computes the XY endpoint by applying fixed length first, then maximum length.
---
---**In-game check:** right: a point 700 from the start, the fixed length we had set.
---
---Example `__XVectorTarget:NormalizedEndPosition()`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@return any
function __XVectorTarget.NormalizedEndPosition(self) end

---Registers the callback that Destroy invokes before releasing the indicator.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `__XVectorTarget:SetDestroyCallback(callback)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param callback function Callback function.
function __XVectorTarget.SetDestroyCallback(self, callback) end

---Gets or sets the world-space origin and synchronizes the particle effect.
---
---**In-game check:** right: it gave back the place we had set.
---
---Example `__XVectorTarget:StartPosition(start_position)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param start_position Vector
---@return Vector
function __XVectorTarget.StartPosition(self, start_position) end

---Gets or sets the start width, defaulting to -1.
---
---**In-game check:** right: `(120)` gave `120`.
---
---Example `__XVectorTarget:StartWidth(start_width)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param start_width any
---@return number
function __XVectorTarget.StartWidth(self, start_width) end

---Returns the start and end widths. Supplying a single size sets both.
---
---**In-game check:** right: the two widths we had set, 120 and 240.
---
---Example `__XVectorTarget:Width(start_width, end_width)`.
---@param self __XVectorTarget Receiver supplied automatically by the colon call syntax.
---@param start_width? any
---@param end_width? any
---@return number
---@return number
function __XVectorTarget.Width(self, start_width, end_width) end
