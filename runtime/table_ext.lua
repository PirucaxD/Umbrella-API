---@meta

---Checks whether every element passes the predicate.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.all(t, func)`.
---@param t table
---@param func function Function to invoke.
---@return boolean
function table.all(t, func) end

---Checks whether any element passes the predicate.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.any(t, func)`.
---@param t table
---@param func function Function to invoke.
---@return boolean
function table.any(t, func) end

---Deletes all entries in place.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.clear(t)`.
---@param t table
function table.clear(t) end

---Clears the indexed part of an array.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.clear_i(t)`.
---@param t table
function table.clear_i(t) end

---Copies a table, including its nested structure.
---
---**In-game check:** right: an equal table that is another one, down to the inner tables.
---
---Example `table.Copy(orig)`.
---@param orig table
---@return table
function table.Copy(orig) end

---Copies a table with table.Copy and passes other values through unchanged.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.copy(orig)`.
---@param orig any
---@return any
function table.copy(orig) end

---Copies the first level and keeps nested references.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.copy_shallow(orig)`.
---@param orig table
---@param ignore_mt? boolean
---@return table
function table.copy_shallow(orig, ignore_mt) end

---Copies only the top level, preserving nested references.
---
---**In-game check:** right: an equal table with the same inner tables.
---
---Example `table.CopyShallow(orig)`.
---@param orig table
---@param ignore_mt? boolean
---@return table
function table.CopyShallow(orig, ignore_mt) end

---Computes the differences between two tables.
---
---**In-game check:** answers, gave `{ b = 2 }`.
---
---Example `table.Diff(left, right)`.
---@param left table
---@param right table
---@return table
function table.Diff(left, right) end

---Computes the differences between tables.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.diff(left, right)`.
---@param left table
---@param right table
---@return table
function table.diff(left, right) end

---Compares two tables with the option to ignore their metatables.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.equals(t1, t2)`.
---@param t1 table
---@param t2 table
---@param ignore_mt? boolean
---@return boolean
function table.equals(t1, t2, ignore_mt) end

---Compares two arrays by index.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.equals_i(t1, t2)`.
---@param t1 table
---@param t2 table
---@return boolean
function table.equals_i(t1, t2) end

---Keeps elements accepted by a predicate.
---
---**In-game check:** right: a function for even numbers left `{ 2, 4 }` of `{ 1, 2, 3, 4 }`.
---
---Example `table.Filter(t, fn)`.
---@param t table
---@param fn function Callback function.
---@return table
function table.Filter(t, fn) end

---Builds a new table of elements accepted by the predicate.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.filter(t, func)`.
---@param t table
---@param func function Function to invoke.
---@return table
function table.filter(t, func) end

---Searches for the specified value.
---
---**In-game check:** answers, gave `"b"`, `2`.
---
---Example `table.Find(t, value)`.
---@param t table
---@param value any
---@return any
function table.Find(t, value) end

---Returns the first matching value or nil, using a value or predicate as the test.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.find(t, el_or_func)`.
---@param t table
---@param el_or_func function
---@return any
function table.find(t, el_or_func) end

---Returns the first matching key or nil.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.find_index(t, func)`.
---@param t table
---@param func function Function to invoke.
---@return any
function table.find_index(t, func) end

---Tests whether a table is empty.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.is_empty(t)`.
---@param t table
---@return boolean
function table.is_empty(t) end

---Tests whether a table contains no entries.
---
---**In-game check:** right: `true` for `{}` and `false` for a table with one key.
---
---Example `table.IsEmpty(t)`.
---@param t table
---@return boolean
function table.IsEmpty(t) end

---Collects the keys in a separate table.
---
---**In-game check:** right: `({ a = 1, b = 2 })` gave the two keys, in no fixed order.
---
---Example `table.Keys(t)`.
---@param t table
---@return table
function table.Keys(t) end

---Returns a list of the table's keys.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.keys(t)`.
---@param t table
---@return table
function table.keys(t) end

---Inverts a mapping by exchanging keys and values.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.kv_swap(t)`.
---@param t table
---@param flag? boolean
---@return table
function table.kv_swap(t, flag) end

---Swaps the keys and values of a mapping.
---
---**In-game check:** right: `({ a = "x" })` gave `{ x = "a" }`.
---
---Example `table.KvSwap(t)`.
---@param t table
---@param flag? boolean
---@return table
function table.KvSwap(t, flag) end

---Counts entries, including non-array keys.
---
---**In-game check:** right: 3 for a table with two entries and one key: it counts both.
---
---Example `table.Length(t)`.
---@param t table
---@return integer
function table.Length(t) end

---Counts all entries in a table.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.length(t)`.
---@param t table
---@return integer
function table.length(t) end

---Applies a callback to each element and gathers the results.
---
---**In-game check:** right: a function that doubles made `{ 2, 4, 6 }` of `{ 1, 2, 3 }`.
---
---Example `table.Map(t, fn)`.
---@param t table
---@param fn function Callback function.
---@return table
function table.Map(t, fn) end

---Builds a new table from the callback results.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.map(t, func)`.
---@param t table
---@param func function Function to invoke.
---@return table
function table.map(t, func) end

---Combines multiple collections.
---
---**In-game check:** right: `({ 1, 2 }, { 3 })` gave `{ 1, 2, 3 }`.
---
---Example `table.Merge(first)`.
---@param first table
---@param ... table Additional arguments.
---@return table
function table.Merge(first, ...) end

---Combines collections.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.merge(first)`.
---@param first table
---@param ... table Additional arguments.
---@return table
function table.merge(first, ...) end

---Merges mappings by key.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.merge_hm(first)`.
---@param first table
---@param ... table Additional arguments.
---@return table
function table.merge_hm(first, ...) end

---Combines mappings by key.
---
---**In-game check:** right: `({ a = 1 }, { b = 2 })` gave `{ a = 1, b = 2 }`.
---
---Example `table.MergeHm(first)`.
---@param first table
---@param ... table Additional arguments.
---@return table
function table.MergeHm(first, ...) end

---Removes the matching value and returns its index or nil.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.remove_element(t, element)`.
---@param t table
---@param element any
---@return integer|nil
function table.remove_element(t, element) end

---Removes an element by value.
---
---**In-game check:** right: `{ "a", "b", "c" }` had no `"b"` any more, and it gave `true`.
---
---Example `table.RemoveElement(t, value)`.
---@param t table
---@param value any
---@return any
function table.RemoveElement(t, value) end

---Reverses the order of the elements.
---
---**In-game check:** right: `({ 1, 2, 3 })` gave `{ 3, 2, 1 }`.
---
---Example `table.Reverse(list)`.
---@param list table
---@return table
function table.Reverse(list) end

---Reverses the order of an array.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.reverse(list)`.
---@param list table
---@return table
function table.reverse(list) end

---Returns elements of the first set absent from the other sets.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.set_difference(s)`.
---@param s table
---@param ... any
---@return table
function table.set_difference(s, ...) end

---Returns the elements shared by every supplied set.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.set_intersection(...)`.
---@param ... any
---@return table
function table.set_intersection(...) end

---Returns elements ordered by the optional comparator.
---
---**In-game check:** right: sorted by the numbers, and by our own function when we handed one over.
---
---Example `table.Sorted(t)`.
---@param t table
---@param less? function
---@return table
function table.Sorted(t, less) end

---Returns elements ordered by a comparator.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.sorted(t)`.
---@param t table
---@param less? function
---@return table
function table.sorted(t, less) end

---Adds the numeric values in a table.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.sum(t)`.
---@param t table
---@return number
function table.sum(t) end

---Collects the values in a separate table.
---
---**In-game check:** right: `({ a = 1, b = 2 })` gave the two values, in no fixed order.
---
---Example `table.Values(t)`.
---@param t table
---@return table
function table.Values(t) end

---Returns the values as a separate collection.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `table.values(t)`.
---@param t table
---@return table
function table.values(t) end
