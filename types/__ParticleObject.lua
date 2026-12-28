---@meta

---Manages a visual effect and its control points.
---@class __ParticleObject
local __ParticleObject = {}

---Initializes tables for control point values, transforms and bindings, then resets the creation tick.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:__init__()`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
function __ParticleObject.__init__(self) end

---Caches a control point value, converting colors to RGB vectors. Changes to selected components can trigger
---recreation.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:control_point(control_point, value, recreates_on_change)`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@param control_point any
---@param value any
---@param recreates_on_change any
function __ParticleObject.control_point(self, control_point, value, recreates_on_change) end

---Stores the control point’s binding to an entity and one of its model attachments.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:control_point_entity(control_point, entity, attach_type, attach_name, position, lock_orientation)`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@param control_point any
---@param entity userdata Entity handle.
---@param attach_type any
---@param attach_name string
---@param position Vector Position in the coordinate space used by this method.
---@param lock_orientation any
function __ParticleObject.control_point_entity(self, control_point, entity, attach_type, attach_name, position, lock_orientation) end

---Stores the control point’s position and angle and applies its transform to the effect.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:control_point_transform(control_point, position, angle)`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@param control_point any
---@param position Vector Position in the coordinate space used by this method.
---@param angle number
function __ParticleObject.control_point_transform(self, control_point, position, angle) end

---Creates an effect or requests recreation when its asset or attachment changes. Checks for pause and
---creation tick.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:create(path, attach, attach_entity)`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@param path any
---@param attach any
---@param attach_entity any
---@return any
function __ParticleObject.create(self, path, attach, attach_entity) end

---Destroys the effect when permitted and clears its reference and control point cache. Full removal queues
---the object for cleanup.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:destroy(full_destroy)`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@param full_destroy any
---@return boolean
function __ParticleObject.destroy(self, full_destroy) end

---Checks whether an effect reference is present.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:exists()`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@return boolean
function __ParticleObject.exists(self) end

---Saves control points, defers effect replacement and restores the saved parameters.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:recreate()`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@return boolean
function __ParticleObject.recreate(self) end

---Changes effect visibility through Particle.SetShouldDraw.
---
---**In-game check:** not found in the game: we found no object of its class to look at.
---
---Example `effect:should_draw(value)`.
---@param self __ParticleObject Receiver supplied automatically by the colon call syntax.
---@param value any
function __ParticleObject.should_draw(self, value) end
