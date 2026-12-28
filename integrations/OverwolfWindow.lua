---@meta

---Represents the main Overwolf window instance.
---@class OverwolfWindow
local OverwolfWindow = {}

---Centers the window in the available area.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:CenterWindow(lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.CenterWindow`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param lobby_bans any
function OverwolfWindow.CenterWindow(self, lobby_bans) end

---Closes the statistics window.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:Close()`.
---Observed as `Overwolf.MainWindow.<metatable>.Close`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.Close(self) end

---Handles window dragging.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:DragManager(w)`.
---Observed as `Overwolf.MainWindow.<metatable>.DragManager`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param w number
function OverwolfWindow.DragManager(self, w) end

---Reads the interpolated animation value.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `instance:GetAnimVal()`.
---Observed as `Overwolf.MainWindow.<metatable>.GetAnimVal`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@return number
function OverwolfWindow.GetAnimVal(self) end

---Returns a named menu setting.
---
---**In-game check:** answers, gave `nil`.
---
---Example `instance:GetMenuValue(name)`.
---Observed as `Overwolf.MainWindow.<metatable>.GetMenuValue`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param name string
---@return any
function OverwolfWindow.GetMenuValue(self, name) end

---Finds an option by name.
---
---**In-game check:** answers, gave `nil`.
---
---Example `instance:GetOptionByName(name)`.
---Observed as `Overwolf.MainWindow.<metatable>.GetOptionByName`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param name string
---@return any
function OverwolfWindow.GetOptionByName(self, name) end

---Returns the width of the window.
---
---**In-game check:** answers, gave a number.
---
---Example `instance:GetWindowWidth(lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.GetWindowWidth`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param lobby_bans any
---@return number
function OverwolfWindow.GetWindowWidth(self, lobby_bans) end

---Creates a statistics window.
---
---**In-game check:** answers, gave a table with `Ban`, `CustomMenu`, `Drag`, `Footer`.
---
---Example `instance:new(isCheatMode)`.
---Observed as `Overwolf.MainWindow.<metatable>.new`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param isCheatMode any
---@return table|nil
function OverwolfWindow.new(self, isCheatMode) end

---Opens the statistics window.
---
---**In-game check:** not called: left alone on purpose, because it opens the statistics window and loads the data of players.
---
---Example `instance:Open()`.
---Observed as `Overwolf.MainWindow.<metatable>.Open`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.Open(self) end

---Calculates layout metrics before painting.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:Precalculate()`.
---Observed as `Overwolf.MainWindow.<metatable>.Precalculate`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.Precalculate(self) end

---Draws the contents of the window.
---
---**In-game check:** answers, gave `nil`.
---
---Example `instance:Render(banList, draw_empty, lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.Render`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param banList any
---@param draw_empty any
---@param lobby_bans any
---@return any
function OverwolfWindow.Render(self, banList, draw_empty, lobby_bans) end

---Paints the window background.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:RenderBackground(lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderBackground`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param lobby_bans any
function OverwolfWindow.RenderBackground(self, lobby_bans) end

---Draws the list of banned heroes.
---
---**In-game check:** answers, gave `nil`.
---
---Example `instance:RenderBans(banList)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderBans`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param banList any
---@return any
function OverwolfWindow.RenderBans(self, banList) end

---Draws the window footer.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:RenderFooter(lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderFooter`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param lobby_bans any
function OverwolfWindow.RenderFooter(self, lobby_bans) end

---Displays bans associated with the lobby.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:RenderLobbyBans(lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderLobbyBans`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param lobby_bans any
function OverwolfWindow.RenderLobbyBans(self, lobby_bans) end

---Draws the menu and its options.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:RenderMenu(pos)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderMenu`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param pos Vec2
function OverwolfWindow.RenderMenu(self, pos) end

---Groups players who are in a party.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:RenderParties()`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderParties`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.RenderParties(self) end

---Draws the line joining party members.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:RenderPartyLine(startIndex, endIndex)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderPartyLine`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param startIndex any
---@param endIndex any
function OverwolfWindow.RenderPartyLine(self, startIndex, endIndex) end

---Draws the player statistics rows.
---
---**In-game check:** answers, gave `nil`.
---
---Example `instance:RenderRows(draw_empty, lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderRows`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param draw_empty any
---@param lobby_bans any
---@return any
function OverwolfWindow.RenderRows(self, draw_empty, lobby_bans) end

---Draws the top bar and its controls.
---
---**In-game check:** answers, gave a number.
---
---Example `instance:RenderTopPanel(lobby_bans)`.
---Observed as `Overwolf.MainWindow.<metatable>.RenderTopPanel`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
---@param lobby_bans any
---@return number
function OverwolfWindow.RenderTopPanel(self, lobby_bans) end

---Resets the window state.
---
---**In-game check:** runs: our calls went through without an error.
---
---Example `instance:ResetWindow()`.
---Observed as `Overwolf.MainWindow.<metatable>.ResetWindow`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.ResetWindow(self) end

---Starts a transition between window states.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `instance:StartAnim()`.
---Observed as `Overwolf.MainWindow.<metatable>.StartAnim`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.StartAnim(self) end

---Toggles the open state of the window.
---
---**In-game check:** not called: left alone on purpose, because it opens the statistics window and loads the data of players.
---
---Example `instance:SwitchOpenState()`.
---Observed as `Overwolf.MainWindow.<metatable>.SwitchOpenState`.
---@param self OverwolfWindow Receiver supplied automatically by the colon call syntax.
function OverwolfWindow.SwitchOpenState(self) end
