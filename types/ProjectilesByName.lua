---@meta

---Metatable for the linear projectile index.
---@class ProjectilesByName
local ProjectilesByName = {}

---Handles a missing name in the projectile index.
---
---**In-game check:** answers, gave an empty table.
---
---Example `local item = LinearProjectilesManager.projectiles_by_name[k]`.
---Observed as `LinearProjectilesManager.projectiles_by_name.<metatable>.__index`.
---Parameter names are inferred from a matching debug record.
---@param t any
---@param k any
---@return table
function ProjectilesByName.__index(t, k) end
