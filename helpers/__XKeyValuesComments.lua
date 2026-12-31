---@meta

---Manages comments attached to KeyValues nodes.
---@class __XKeyValuesComments
__XKeyValuesComments = {}

---Appends a single-line comment and raises an error on embedded newlines.
---
---Example `__XKeyValuesComments:AppendComment(comment)`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param comment any
---@return __XKeyValuesComments
function __XKeyValuesComments.AppendComment(self, comment) end

---Initializes the comment list and the separate end-of-line comment string.
---
---Example `__XKeyValuesComments:constructor(comments, endOfLineComment)`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param comments any
---@param endOfLineComment any
function __XKeyValuesComments.constructor(self, comments, endOfLineComment) end

---Gets or replaces the end-of-line comment, rejecting embedded newlines.
---
---Example `__XKeyValuesComments:EndOfLineComment(end_of_line_comment)`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param end_of_line_comment? any
---@return string
function __XKeyValuesComments.EndOfLineComment(self, end_of_line_comment) end

---Returns the node's internal list of comments.
---
---Example `__XKeyValuesComments:GetComments()`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@return table
function __XKeyValuesComments.GetComments(self) end

---Checks for at least one stored comment.
---
---Example `__XKeyValuesComments:HasComments()`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@return boolean
function __XKeyValuesComments.HasComments(self) end

---Checks whether the end-of-line comment is nonempty.
---
---Example `__XKeyValuesComments:HasEndOfLineComment()`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@return boolean
function __XKeyValuesComments.HasEndOfLineComment(self) end

---Replaces the comment list after checking that each entry fits on one line.
---
---Example `__XKeyValuesComments:SetComments(comments)`.
---Verified in game.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param comments any
---@return __XKeyValuesComments
function __XKeyValuesComments.SetComments(self, comments) end
