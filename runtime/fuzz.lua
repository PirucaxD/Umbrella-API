---@meta

---Compares strings and sets of words approximately. Its distance modules use different similarity and
---distance algorithms.
---@class fuzz
---@field distance fuzz.distance
---@field utils fuzz.utils
fuzz = {}

---Finds the best matching substring of the longer input.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `63.158`, `("primal roar", "primal roar of the beast")` gave `100`.
---
---Example `fuzz.partial_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.partial_ratio(s1, s2, processor, score_cutoff) end

---Chooses the better partial match after token processing.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `100`, `("primal roar", "primal roar of the beast")` gave `100`.
---
---Example `fuzz.partial_token_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.partial_token_ratio(s1, s2, processor, score_cutoff) end

---Compares partial matches using shared and distinct token sets.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `100`, `("primal roar", "primal roar of the beast")` gave `100`.
---
---Example `fuzz.partial_token_set_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.partial_token_set_ratio(s1, s2, processor, score_cutoff) end

---Compares the best matching fragments after sorting tokens.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `100`, `("primal roar", "primal roar of the beast")` gave `100`.
---
---Example `fuzz.partial_token_sort_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.partial_token_sort_ratio(s1, s2, processor, score_cutoff) end

---Computes a quick similarity ratio with explicit handling of empty inputs.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `46.154`, `("primal roar", "primal roar of the beast")` gave `62.857`.
---
---Example `fuzz.QRatio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.QRatio(s1, s2, processor, score_cutoff) end

---Computes a similarity score from normalized insertion and deletion distance.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `46.154`, `("primal roar", "primal roar of the beast")` gave `62.857`.
---
---Example `fuzz.ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.ratio(s1, s2, processor, score_cutoff) end

---Takes the higher score from token sorting and token sets.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `100`, `("primal roar", "primal roar of the beast")` gave `100`.
---
---Example `fuzz.token_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.token_ratio(s1, s2, processor, score_cutoff) end

---Compares strings as sets of distinct words.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `100`, `("primal roar", "primal roar of the beast")` gave `100`.
---
---Example `fuzz.token_set_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.token_set_ratio(s1, s2, processor, score_cutoff) end

---Sorts words in each string before comparing them.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `100`, `("primal roar", "primal roar of the beast")` gave `62.857`.
---
---Example `fuzz.token_sort_ratio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.token_sort_ratio(s1, s2, processor, score_cutoff) end

---Combines several similarity measures with weights for string length.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `95`, `("primal roar", "primal roar of the beast")` gave `90`.
---
---Example `fuzz.WRatio(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.WRatio(s1, s2, processor, score_cutoff) end

---The distance subtable of fuzz.
---@class fuzz.distance
---@field indel fuzz.distance.indel
---@field lcsseq fuzz.distance.lcsseq
fuzz.distance = {}

---The utils subtable of fuzz.
---@class fuzz.utils
fuzz.utils = {}

---Normalizes case and separators for fuzzy matching.
---
---**In-game check:** right: `("Meteor-Hammer, 2!")` gave `"meteor hammer 2"`. The Python library it follows leaves two blanks before the 2.
---
---Example `fuzz.utils.default_process(sentence)`.
---@param sentence string
---@return string
function fuzz.utils.default_process(sentence) end

---Combines full and partial token-sort scores using the supplied weight.
---
---**In-game check:** answers, gave 100 for `"Meteor Hammer"` and `"Hammer Meteor"`, 90 for `"primal roar"` and `"primal roar of the beast"`.
---
---Example `fuzz.utils.token_sort_ratio_with_partial(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@param score_cutoff_partial? number
---@param partial_weight? number
---@return number
function fuzz.utils.token_sort_ratio_with_partial(s1, s2, processor, score_cutoff, score_cutoff_partial, partial_weight) end

---The indel subtable of fuzz.distance.
---@class fuzz.distance.indel
fuzz.distance.indel = {}

---Computes insertion and deletion distance from a precomputed block.
---
---**In-game check:** right: 14 and 13 for the two pairs of texts that `distance` gave the same for.
---
---Example `fuzz.distance.indel._block_distance(block, s1, s2)`.
---@param block any
---@param s1 string First input string.
---@param s2 string Second input string.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel._block_distance(block, s1, s2, score_cutoff) end

---Computes normalized insertion and deletion distance using a block.
---
---**In-game check:** right: 0.538 and 0.371, as `normalized_distance` for the same two pairs of texts.
---
---Example `fuzz.distance.indel._block_normalized_distance(block, s1, s2)`.
---@param block any
---@param s1 string First input string.
---@param s2 string Second input string.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel._block_normalized_distance(block, s1, s2, score_cutoff) end

---Computes normalized insertion and deletion similarity using a block.
---
---**In-game check:** right: 0.462 and 0.629, as `normalized_similarity` for the same two pairs of texts.
---
---Example `fuzz.distance.indel._block_normalized_similarity(block, s1, s2)`.
---@param block any
---@param s1 string First input string.
---@param s2 string Second input string.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel._block_normalized_similarity(block, s1, s2, score_cutoff) end

---Counts the minimum insertions and deletions between the inputs.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `14`, `("primal roar", "primal roar of the beast")` gave `13`.
---
---Example `fuzz.distance.indel.distance(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel.distance(s1, s2, processor, score_cutoff) end

---Normalizes the insertion and deletion distance by input length.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `0.538`, `("primal roar", "primal roar of the beast")` gave `0.371`.
---
---Example `fuzz.distance.indel.normalized_distance(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel.normalized_distance(s1, s2, processor, score_cutoff) end

---Returns the normalized similarity derived from insertion and deletion distance.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `0.462`, `("primal roar", "primal roar of the beast")` gave `0.629`.
---
---Example `fuzz.distance.indel.normalized_similarity(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel.normalized_similarity(s1, s2, processor, score_cutoff) end

---Computes similarity from insertion and deletion distance.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `12`, `("primal roar", "primal roar of the beast")` gave `22`.
---
---Example `fuzz.distance.indel.similarity(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.indel.similarity(s1, s2, processor, score_cutoff) end

---The lcsseq subtable of fuzz.distance.
---@class fuzz.distance.lcsseq
fuzz.distance.lcsseq = {}

---Uses a precomputed block to measure common subsequence length.
---
---**In-game check:** right: 6 and 11, as `similarity` for the same two pairs of texts.
---
---Example `fuzz.distance.lcsseq._block_similarity(block, s1, s2)`.
---@param block any
---@param s1 string First input string.
---@param s2 string Second input string.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.lcsseq._block_similarity(block, s1, s2, score_cutoff) end

---Calculates distance from the longest common subsequence.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `7`, `("primal roar", "primal roar of the beast")` gave `13`.
---
---Example `fuzz.distance.lcsseq.distance(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.lcsseq.distance(s1, s2, processor, score_cutoff) end

---Normalizes the distance derived from the longest common subsequence.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `0.538`, `("primal roar", "primal roar of the beast")` gave `0.542`.
---
---Example `fuzz.distance.lcsseq.normalized_distance(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.lcsseq.normalized_distance(s1, s2, processor, score_cutoff) end

---Normalizes the length of the longest common subsequence.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `0.462`, `("primal roar", "primal roar of the beast")` gave `0.458`.
---
---Example `fuzz.distance.lcsseq.normalized_similarity(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.lcsseq.normalized_similarity(s1, s2, processor, score_cutoff) end

---Returns the longest common subsequence score.
---
---**In-game check:** right: `("Meteor Hammer", "Hammer Meteor")` gave `6`, `("primal roar", "primal roar of the beast")` gave `11`.
---
---Example `fuzz.distance.lcsseq.similarity(s1, s2)`.
---@param s1 string First input string.
---@param s2 string Second input string.
---@param processor? function|nil Optional input normalization function.
---@param score_cutoff? number Minimum accepted score.
---@return number
function fuzz.distance.lcsseq.similarity(s1, s2, processor, score_cutoff) end
