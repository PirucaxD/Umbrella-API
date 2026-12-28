---@meta

---The xmath subtable of XHelpers.
---@class XHelpers.xmath
XHelpers.xmath = {}

---Calculates two circles' intersection area, handling disjoint and fully nested circles.
---
---**In-game check:** right: 0 for two circles far apart and 314.16 for the same circle of radius 10 twice.
---
---Example `XHelpers.xmath.circle_intersection_area(vec1, vec2, radius1, radius2)`.
---@param vec1 Vector
---@param vec2 Vector
---@param radius1 any
---@param radius2 any
---@return number
function XHelpers.xmath.circle_intersection_area(vec1, vec2, radius1, radius2) end

---Samples concentric rings to estimate the area of a circle covered by at least one other circle.
---
---**In-game check:** right: exact for a circle that lies whole inside the other: 31,416 with a radius of 100.
---
---Example `XHelpers.xmath.circle_intersections_area_approximate(vec, radius, step)`.
---@param vec Vector
---@param radius number Radius around the center point.
---@param step any
---@param ... any
---@return number
function XHelpers.xmath.circle_intersections_area_approximate(vec, radius, step, ...) end

---Clamps a vector's planar length to the supplied limits while preserving direction.
---
---**In-game check:** right: a vector of length 10 clamped to 2 and 5 became 5 long.
---
---Example `XHelpers.xmath.clamp_direction(direction, min_length, max_length)`.
---@param direction Vector
---@param min_length any
---@param max_length any
---@return Vector|number
function XHelpers.xmath.clamp_direction(direction, min_length, max_length) end

---Calculates distance from elapsed time, initial speed and acceleration, with a separate speed-limit branch.
---
---**In-game check:** right: 100 for one second at speed 100, and 150 with an acceleration of 100.
---
---Example `XHelpers.xmath.distance_with_acceleration(time, base_speed, acceleration, max_speed)`.
---@param time number Time value used in the calculation.
---@param base_speed number
---@param acceleration any
---@param max_speed number
---@return number
function XHelpers.xmath.distance_with_acceleration(time, base_speed, acceleration, max_speed) end

---Advances a decelerating transition by one frame, snapping to the target within tolerance.
---
---**In-game check:** right: a step from 0 towards 100, and exactly 100 once it was next to it.
---
---Example `XHelpers.xmath.ease_out_progress(value, target, speed, error)`.
---@param value any
---@param target any
---@param speed number
---@param error any
---@return number
function XHelpers.xmath.ease_out_progress(value, target, speed, error) end

---Applies one exponential smoothing step using frame duration and the target tolerance.
---
---**In-game check:** right: a step from 0 towards 100, and exactly 100 once it was next to it.
---
---Example `XHelpers.xmath.exponential_progress(value, target, speed, error)`.
---@param value any
---@param target any
---@param speed number
---@param error any
---@return number
function XHelpers.xmath.exponential_progress(value, target, speed, error) end

---Computes a 32-bit integer hash with shifts, XOR and multiplication.
---
---**In-game check:** right: the well known 32 bit integer hash of 12345.
---
---Example `XHelpers.xmath.fast_hash32(x)`.
---@param x number X component.
---@return number
function XHelpers.xmath.fast_hash32(x) end

---Checks whether a point is near a line segment in 2D with a default tolerance of 50.
---
---**In-game check:** right: yes for a point 10 beside a line and no for one 200 beside it. With a tolerance of 5 the first one is a no too.
---
---Example `XHelpers.xmath.is_vector_between(v, v1, v2, tolerance)`.
---@param v any
---@param v1 any
---@param v2 any
---@param tolerance any
---@return boolean
function XHelpers.xmath.is_vector_between(v, v1, v2, tolerance) end

---Checks whether all vector components are zero.
---
---**In-game check:** not found in the game: its table is there and this name is not in it.
---
---Example `XHelpers.xmath.is_zero_vector(vec)`.
---The function may be absent from the host environment.
---@param vec Vector
---@return boolean
function XHelpers.xmath.is_zero_vector(vec) end

---Finds the first polyline segment with a box exit. Returns point, segment index and intersection parameter.
---
---**In-game check:** right: (10, 5) on the first piece, for a line from (5, 5) to (20, 5) and the box from (0, 0) to (10, 10).
---
---Example `XHelpers.xmath.polyline_box_intersection(box_min, box_max, line_points)`.
---@param box_min any
---@param box_max any
---@param line_points any
---@return any
---@return integer
---@return any
function XHelpers.xmath.polyline_box_intersection(box_min, box_max, line_points) end

---Returns either 1 or −1 with equal probability.
---
---**In-game check:** answers, gave `1`.
---
---Example `XHelpers.xmath.random_sign()`.
---@return number
function XHelpers.xmath.random_sign() end

---Returns a uniformly distributed random number between two bounds.
---
---**In-game check:** right: `(2, 3)` gave a number between the two.
---
---Example `XHelpers.xmath.random_uniform(min, max)`.
---@param min number
---@param max number
---@return number
function XHelpers.xmath.random_uniform(min, max) end

---Computes an axis-aligned box exit point and fractional distance along the segment.
---
---**In-game check:** right: the point (10, 5) and the fraction 1/3, for a line from (5, 5) to (20, 5) and the box from (0, 0) to (10, 10).
---
---Example `XHelpers.xmath.ray_aabb_slab_intersection_exit(box_min, box_max, line_start, line_end)`.
---@param box_min any
---@param box_max any
---@param line_start Vector
---@param line_end Vector
---@return Vec2
---@return number
function XHelpers.xmath.ray_aabb_slab_intersection_exit(box_min, box_max, line_start, line_end) end
