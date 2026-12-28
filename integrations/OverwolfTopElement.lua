---@meta

---Represents an element of the Overwolf top panel.
---@class OverwolfTopElement
local OverwolfTopElement = {}

---Handles a click on the top bar element.
---
---**In-game check:** not called: left alone on purpose, because it opens the statistics window and loads the data of players.
---
---Example `instance.OnClick()`.
---Observed as `Overwolf.MainWindow.TopPanel[2].OnClick`.
function OverwolfTopElement.OnClick() end
