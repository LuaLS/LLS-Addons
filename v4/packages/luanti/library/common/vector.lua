---@meta

---@alias core.Position { x: number, y: number, z: number }

vector = {}

---@type table
vector.metatable = {}
---@overload fun(): vector.Vector
---@overload fun(value:core.Position): vector.Vector
---@param x number
---@param y number
---@param z number
---@return vector.Vector
function vector.new(x, y, z) end

---@return vector.Vector
function vector.zero() end

---@param text string
---@param init? number
---@return ...([vector.Vector,number]|[nil,nil])
function vector.from_string(text, init) end

---@param value any
---@return boolean
function vector.check(value) end

---@return vector.Vector
function vector.random_direction() end

---@param min core.Position
---@param max core.Position
---@return vector.Vector
function vector.random_in_area(min, max) end

---@param v core.Position
---@return vector.Vector
function vector.copy(v) end

---@param v core.Position
---@return string
function vector.to_string(v) end

---@param v core.Position
---@param other core.Position
---@return boolean
function vector.equals(v, other) end

---@param v core.Position
---@return number
function vector.length(v) end

---@param v core.Position
---@return vector.Vector
function vector.normalize(v) end

---@param v core.Position
---@return vector.Vector
function vector.floor(v) end

---@param v core.Position
---@return vector.Vector
function vector.round(v) end

---@param v core.Position
---@return vector.Vector
function vector.ceil(v) end

---@param v core.Position
---@param tolerance? number
---@return vector.Vector
function vector.sign(v, tolerance) end

---@param v core.Position
---@return vector.Vector
function vector.abs(v) end

---@param v core.Position
---@param transform fun(component:number,...:any):number
---@param ... any
---@return vector.Vector
function vector.apply(v, transform, ...) end

---@param v core.Position
---@param other core.Position
---@param transform fun(left:number,right:number):number
---@return vector.Vector
function vector.combine(v, other, transform) end

---@param v core.Position
---@param other core.Position
---@return number
function vector.distance(v, other) end

---@param v core.Position
---@param other core.Position
---@return vector.Vector
function vector.direction(v, other) end

---@param v core.Position
---@param other core.Position
---@return number
function vector.angle(v, other) end

---@param v core.Position
---@param other core.Position
---@return number
function vector.dot(v, other) end

---@param v core.Position
---@param other core.Position|number
---@return vector.Vector
function vector.add(v, other) end

---@param v core.Position
---@param other core.Position|number
---@return vector.Vector
function vector.subtract(v, other) end

---@param v core.Position
---@param other core.Position|number
---@return vector.Vector
function vector.multiply(v, other) end

---@param v core.Position
---@param other core.Position|number
---@return vector.Vector
function vector.divide(v, other) end

---@param v core.Position
---@param x number
---@param y number
---@param z number
---@return vector.Vector
function vector.offset(v, x, y, z) end

---@param v core.Position
---@param other core.Position
---@return vector.Vector,vector.Vector
function vector.sort(v, other) end

---@param v core.Position
---@param min core.Position
---@param max core.Position
---@return boolean
function vector.in_area(v, min, max) end

---@param v core.Position
---@param other core.Position
---@return vector.Vector
function vector.cross(v, other) end

---@param v core.Position
---@param rotation core.Position
---@return vector.Vector
function vector.rotate(v, rotation) end

---@param v core.Position
---@param axis core.Position
---@param angle number
---@return vector.Vector
function vector.rotate_around_axis(v, axis, angle) end

---@param v core.Position
---@param up? core.Position
---@return vector.Vector
function vector.dir_to_rotation(v, up) end

---@class vector.Vector
---@field x number
---@field y number
---@field z number
---@field [integer] number
---@operator unm: vector.Vector
---@operator add(vector.Vector): vector.Vector
---@operator sub(vector.Vector): vector.Vector
---@operator mul(number): vector.Vector
---@operator div(number): vector.Vector
local Coordinates = {}

---@return vector.Vector
function Coordinates:copy() end

---@return string
function Coordinates:to_string() end

---@param other core.Position
---@return boolean
function Coordinates:equals(other) end

---@return number
function Coordinates:length() end

---@return vector.Vector
function Coordinates:normalize() end

---@return vector.Vector
function Coordinates:floor() end

---@return vector.Vector
function Coordinates:round() end

---@return vector.Vector
function Coordinates:ceil() end

---@param tolerance? number
---@return vector.Vector
function Coordinates:sign(tolerance) end

---@return vector.Vector
function Coordinates:abs() end

---@param transform fun(component:number,...:any):number
---@param ... any
---@return vector.Vector
function Coordinates:apply(transform, ...) end

---@param other core.Position
---@param transform fun(left:number,right:number):number
---@return vector.Vector
function Coordinates:combine(other, transform) end

---@param other core.Position
---@return number
function Coordinates:distance(other) end

---@param other core.Position
---@return vector.Vector
function Coordinates:direction(other) end

---@param other core.Position
---@return number
function Coordinates:angle(other) end

---@param other core.Position
---@return number
function Coordinates:dot(other) end

---@param other core.Position|number
---@return vector.Vector
function Coordinates:add(other) end

---@param other core.Position|number
---@return vector.Vector
function Coordinates:subtract(other) end

---@param other core.Position|number
---@return vector.Vector
function Coordinates:multiply(other) end

---@param other core.Position|number
---@return vector.Vector
function Coordinates:divide(other) end

---@param x number
---@param y number
---@param z number
---@return vector.Vector
function Coordinates:offset(x, y, z) end

---@param other core.Position
---@return vector.Vector,vector.Vector
function Coordinates:sort(other) end

---@param min core.Position
---@param max core.Position
---@return boolean
function Coordinates:in_area(min, max) end

---@param other core.Position
---@return vector.Vector
function Coordinates:cross(other) end

---@param rotation core.Position
---@return vector.Vector
function Coordinates:rotate(rotation) end

---@param axis core.Position
---@param angle number
---@return vector.Vector
function Coordinates:rotate_around_axis(axis, angle) end

---@param up? core.Position
---@return vector.Vector
function Coordinates:dir_to_rotation(up) end
