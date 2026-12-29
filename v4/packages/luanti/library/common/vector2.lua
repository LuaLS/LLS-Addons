---@meta

---@alias core.Position2D { x: number, y: number }

vector2 = {}

---@type table
vector2.metatable = {}
---@param x number
---@param y number
---@return vector2.Vector
function vector2.new(x, y) end

---@return vector2.Vector
function vector2.zero() end

---@param text string
---@param init? number
---@return ...([vector2.Vector,number]|[nil,nil])
function vector2.from_string(text, init) end

---@param value any
---@return boolean
function vector2.check(value) end

---@return vector2.Vector
function vector2.random_direction() end

---@param angle number
---@return vector2.Vector
function vector2.from_angle(angle) end

---@param v core.Position2D
---@return vector2.Vector
function vector2.copy(v) end

---@param v core.Position2D
---@return string
function vector2.to_string(v) end

---@param v core.Position2D
---@param other core.Position2D
---@return boolean
function vector2.equals(v, other) end

---@param v core.Position2D
---@return number
function vector2.length(v) end

---@param v core.Position2D
---@return vector2.Vector
function vector2.normalize(v) end

---@param v core.Position2D
---@return vector2.Vector
function vector2.floor(v) end

---@param v core.Position2D
---@return vector2.Vector
function vector2.round(v) end

---@param v core.Position2D
---@return vector2.Vector
function vector2.ceil(v) end

---@param v core.Position2D
---@param tolerance? number
---@return vector2.Vector
function vector2.sign(v, tolerance) end

---@param v core.Position2D
---@return vector2.Vector
function vector2.abs(v) end

---@param v core.Position2D
---@param transform fun(component:number,...:any):number
---@param ... any
---@return vector2.Vector
function vector2.apply(v, transform, ...) end

---@param v core.Position2D
---@param other core.Position2D
---@param transform fun(left:number,right:number):number
---@return vector2.Vector
function vector2.combine(v, other, transform) end

---@param v core.Position2D
---@param other core.Position2D
---@return number
function vector2.distance(v, other) end

---@param v core.Position2D
---@param other core.Position2D
---@return vector2.Vector
function vector2.direction(v, other) end

---@param v core.Position2D
---@param other core.Position2D
---@return number
function vector2.angle(v, other) end

---@param v core.Position2D
---@param other core.Position2D
---@return number
function vector2.dot(v, other) end

---@param v core.Position2D
---@param other core.Position2D|number
---@return vector2.Vector
function vector2.add(v, other) end

---@param v core.Position2D
---@param other core.Position2D|number
---@return vector2.Vector
function vector2.subtract(v, other) end

---@param v core.Position2D
---@param other core.Position2D|number
---@return vector2.Vector
function vector2.multiply(v, other) end

---@param v core.Position2D
---@param other core.Position2D|number
---@return vector2.Vector
function vector2.divide(v, other) end

---@param v core.Position2D
---@param x number
---@param y number
---@return vector2.Vector
function vector2.offset(v, x, y) end

---@param v core.Position2D
---@param other core.Position2D
---@return vector2.Vector,vector2.Vector
function vector2.sort(v, other) end

---@param v core.Position2D
---@param min core.Position2D
---@param max core.Position2D
---@return boolean
function vector2.in_area(v, min, max) end

---@param v core.Position2D
---@return number
function vector2.to_angle(v) end

---@param v core.Position2D
---@param angle number
---@return vector2.Vector
function vector2.rotate(v, angle) end

---@class vector2.Vector
---@field x number
---@field y number
---@field [integer] number
---@operator unm: vector2.Vector
---@operator add(vector2.Vector): vector2.Vector
---@operator sub(vector2.Vector): vector2.Vector
---@operator mul(number): vector2.Vector
---@operator div(number): vector2.Vector
local Coordinates = {}

---@return vector2.Vector
function Coordinates:copy() end

---@return string
function Coordinates:to_string() end

---@param other core.Position2D
---@return boolean
function Coordinates:equals(other) end

---@return number
function Coordinates:length() end

---@return vector2.Vector
function Coordinates:normalize() end

---@return vector2.Vector
function Coordinates:floor() end

---@return vector2.Vector
function Coordinates:round() end

---@return vector2.Vector
function Coordinates:ceil() end

---@param tolerance? number
---@return vector2.Vector
function Coordinates:sign(tolerance) end

---@return vector2.Vector
function Coordinates:abs() end

---@param transform fun(component:number,...:any):number
---@param ... any
---@return vector2.Vector
function Coordinates:apply(transform, ...) end

---@param other core.Position2D
---@param transform fun(left:number,right:number):number
---@return vector2.Vector
function Coordinates:combine(other, transform) end

---@param other core.Position2D
---@return number
function Coordinates:distance(other) end

---@param other core.Position2D
---@return vector2.Vector
function Coordinates:direction(other) end

---@param other core.Position2D
---@return number
function Coordinates:angle(other) end

---@param other core.Position2D
---@return number
function Coordinates:dot(other) end

---@param other core.Position2D|number
---@return vector2.Vector
function Coordinates:add(other) end

---@param other core.Position2D|number
---@return vector2.Vector
function Coordinates:subtract(other) end

---@param other core.Position2D|number
---@return vector2.Vector
function Coordinates:multiply(other) end

---@param other core.Position2D|number
---@return vector2.Vector
function Coordinates:divide(other) end

---@param x number
---@param y number
---@return vector2.Vector
function Coordinates:offset(x, y) end

---@param other core.Position2D
---@return vector2.Vector,vector2.Vector
function Coordinates:sort(other) end

---@param min core.Position2D
---@param max core.Position2D
---@return boolean
function Coordinates:in_area(min, max) end

---@return number
function Coordinates:to_angle() end

---@param angle number
---@return vector2.Vector
function Coordinates:rotate(angle) end
