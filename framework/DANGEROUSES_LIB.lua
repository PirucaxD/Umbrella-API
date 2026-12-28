---@meta

---Defines rules for individual abilities and items. Each entry supplies calculations for geometry, timing,
---damage and extra conditions.
---@class DANGEROUSES_LIB
---@field dodgeable DANGEROUSES_LIB.dodgeable
---@field settings DANGEROUSES_LIB.settings
---@field table DANGEROUSES_LIB.table
---@field TYPES table Referenced by dodger.
---@field animations_duples table Referenced by dodger.
---@field by_blink_particle table Referenced by dodger.
---@field by_linear table Referenced by dodger.
---@field by_modifier table Referenced by dodger.
---@field by_particle table Referenced by dodger.
---@field by_projectile table Referenced by dodger.
---@field by_thinker table Referenced by dodger.
DANGEROUSES_LIB = {}

---Predicts movement using heading, speed, and latency. Uses the current position when stationary or turning.
---
---**In-game check:** answers, gave `vec(-5992,3087,128)`: 6, `vec(4161,-5155,128)`: 3, `vec(4048,-5251,128)`: 3, `vec(5889,-4138,128)`: 3, others 5.
---
---Example `DANGEROUSES_LIB.predict_dodge_pos(npc)`.
---@param npc userdata Unit handle.
---@return Vector
function DANGEROUSES_LIB.predict_dodge_pos(npc) end

---A table of functions seen in the game. By their names they tell how far and how wide a dangerous spell or item reaches.
DANGEROUSES_LIB.radius = {}

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.cast_circle(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.cone(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.describe(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.forward(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.hero_abilities(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.is_active(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.is_neutral_item(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.item_catalog(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.item_kv_value(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.orbs_learned(...) end

---A name seen in the game. We never called it, so what it takes and gives is not known.
---@param ... any
---@return any
function DANGEROUSES_LIB.radius.value(...) end
