---@meta

---Logs module warnings.
---@class g_logger
g_logger = {}

---Records a warning about missing or inconsistent data.
---
---**In-game check:** not found in the game: its library is an object of the game that a script can not look into.
---
---Example `g_logger:warning(message)`.
---@param self g_logger Receiver supplied automatically by the colon call syntax.
---@param message string
function g_logger.warning(self, message) end
