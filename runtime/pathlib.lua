---@meta

---Parses, normalizes and traverses file and directory paths.
---@class pathlib
pathlib = {}

---Resolves and normalizes an absolute path.
---
---**In-game check:** right: `("x:/probe/one/./two/./file.tar.gz")` gave the path without the detour.
---
---Example `pathlib.abspath(p)`.
---@param p string
---@return string
function pathlib.abspath(p) end

---Extracts the final path component.
---
---**In-game check:** right: `("x:/probe/two/file.tar.gz")` gave `"file.tar.gz"`.
---
---Example `pathlib.basename(p)`.
---@param p string
---@return string
function pathlib.basename(p) end

---Finds the deepest directory shared by all paths.
---
---**In-game check:** right: `("probe/two/a", "probe/two/b")` gave `"probe\two"`.
---
---Example `pathlib.commonpath(...)`.
---@param ... any
---@return string
function pathlib.commonpath(...) end

---Finds the shared text prefix without interpreting path boundaries.
---
---**In-game check:** differs: `internet` for `interview` and `internet`, which have only `inter` in common.
---
---Handed a list instead of the texts one by one, it raised an error ("attempt to call a nil value (method 'sub')").
---
---Example `pathlib.commonprefix(...)`.
---@param ... any
---@return string
function pathlib.commonprefix(...) end

---Returns the directory portion of a path.
---
---**In-game check:** right: `("x:/probe/two/file.tar.gz")` gave `"x:/probe/two"`.
---
---Example `pathlib.dirname(p)`.
---@param p string
---@return string
function pathlib.dirname(p) end

---Tests whether a file or directory exists.
---
---**In-game check:** right: `false` for a file that is not there.
---
---Example `pathlib.exists(p)`.
---@param p string
---@return boolean
function pathlib.exists(p) end

---Checks whether a path is absolute.
---
---**In-game check:** right: `("x:/probe")` gave `true`, `("probe/two")` gave `false`.
---
---Example `pathlib.isabs(s)`.
---@param s string
---@return boolean
function pathlib.isabs(s) end

---Tests whether the path refers to a directory.
---
---**In-game check:** right: `false` for a folder that is not there.
---
---Example `pathlib.isdir(p)`.
---@param p string
---@return boolean
function pathlib.isdir(p) end

---Tests whether the path refers to a file.
---
---**In-game check:** right: `false` for a file that is not there.
---
---Example `pathlib.isfile(p)`.
---@param p string
---@return boolean
function pathlib.isfile(p) end

---Combines path components using the platform separator.
---
---**In-game check:** right: `("x:/probe", "two", "c.txt")` gave the whole path.
---
---Example `pathlib.join(path)`.
---@param path string Path to resolve.
---@param ... any
---@return string
function pathlib.join(path, ...) end

---Lists entries in a directory.
---
---**In-game check:** our calls raised an error: access denied, for a folder that is not there.
---
---Example `pathlib.listdir(p)`.
---@param p string
---@return table
function pathlib.listdir(p) end

---Normalizes path separators and character case.
---
---**In-game check:** right: `("X:/Probe/File.TXT")` gave the path in small letters.
---
---Example `pathlib.normcase(s)`.
---@param s string
---@return string
function pathlib.normcase(s) end

---Simplifies separators, dot components and parent references.
---
---**In-game check:** right: `("x:/probe/one/./two/./file.tar.gz")` gave the path without the detour.
---
---Example `pathlib.normpath(p)`.
---@param p string
---@return string
function pathlib.normpath(p) end

---Builds a path relative to the starting directory.
---
---**In-game check:** right: `("x:/probe/b/c", "x:/probe/d")` gave `".\b\c"`.
---
---Example `pathlib.relpath(path, start)`.
---@param path string Path to resolve.
---@param start string Starting position or offset.
---@return string
function pathlib.relpath(path, start) end

---Splits a path into its directory and final component.
---
---**In-game check:** right: `("x:/probe/two/file.tar.gz")` gave `"x:/probe/two"`, `"file.tar.gz"`.
---
---Example `pathlib.split(p)`.
---@param p string
---@return string
---@return string
function pathlib.split(p) end

---Separates a drive or network share from the remaining path.
---
---**In-game check:** right: `("x:/probe")` gave `"x:"`, `"/probe"`.
---
---Example `pathlib.splitdrive(p)`.
---@param p string
---@return string
---@return string
function pathlib.splitdrive(p) end

---Separates the extension from the rest of the file name.
---
---**In-game check:** right: `("x:/probe/two/file.tar.gz")` gave `"x:/probe/two/file.tar"`, `".gz"`.
---
---Example `pathlib.splitext(p)`.
---@param p string
---@return string
---@return string
function pathlib.splitext(p) end

---Splits a path into a sequence of components.
---
---**In-game check:** right: `("x:/probe/two")` gave `{ "x:", "probe", "two" }`.
---
---Example `pathlib.splitpath(p)`.
---@param p string
---@return table
function pathlib.splitpath(p) end

---Returns the drive, root separator and remaining path.
---
---**In-game check:** right: `("x:/probe/two")` gave `"x:"`, `"/"`, `"probe/two"`.
---
---Example `pathlib.splitroot(p)`.
---@param p string
---@return string
---@return string
---@return string
function pathlib.splitroot(p) end

---Collects entries recursively under a directory.
---
---**In-game check:** right: one entry without folders and files for a folder that is not there.
---
---Example `pathlib.walk(p)`.
---@param p string
---@return table
function pathlib.walk(p) end
