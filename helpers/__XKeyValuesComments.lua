---@meta

---Manages comments attached to KeyValues nodes.
---@class __XKeyValuesComments
__XKeyValuesComments = {}

---Appends a single-line comment and raises an error on embedded newlines.
---
---**In-game check:** right: the same object, with the new comments in it.
---
---Example `__XKeyValuesComments:AppendComment(comment)`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param comment any
---@return __XKeyValuesComments
function __XKeyValuesComments.AppendComment(self, comment) end

---Initializes the comment list and the separate end-of-line comment string.
---
---**In-game check:** right: a list with the comments we handed over.
---
---Example `__XKeyValuesComments:constructor(comments, endOfLineComment)`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param comments any
---@param endOfLineComment any
function __XKeyValuesComments.constructor(self, comments, endOfLineComment) end

---Gets or replaces the end-of-line comment, rejecting embedded newlines.
---
---**In-game check:** right: it gave back the comment we had set.
---
---Example `__XKeyValuesComments:EndOfLineComment(end_of_line_comment)`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param end_of_line_comment? any
---@return string
function __XKeyValuesComments.EndOfLineComment(self, end_of_line_comment) end

---Returns the node's internal list of comments.
---
---**In-game check:** right: it gave back the comments we had set.
---
---Example `__XKeyValuesComments:GetComments()`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@return any
function __XKeyValuesComments.GetComments(self) end

---Checks for at least one stored comment.
---
---**In-game check:** right: `false` before the first comment and `true` after it.
---
---Example `__XKeyValuesComments:HasComments()`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@return boolean
function __XKeyValuesComments.HasComments(self) end

---Checks whether the end-of-line comment is nonempty.
---
---**In-game check:** right: `false` before we set one and `true` after it.
---
---Example `__XKeyValuesComments:HasEndOfLineComment()`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@return boolean
function __XKeyValuesComments.HasEndOfLineComment(self) end

---Replaces the comment list after checking that each entry fits on one line.
---
---**In-game check:** right: the same object, with the new comments in it.
---
---Example `__XKeyValuesComments:SetComments(comments)`.
---@param self __XKeyValuesComments Receiver supplied automatically by the colon call syntax.
---@param comments any
---@return __XKeyValuesComments
function __XKeyValuesComments.SetComments(self, comments) end
