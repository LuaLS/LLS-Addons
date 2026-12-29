---@meta

---@class vector
---@field x number
---@field y number
---@field z number
---@overload fun(x?:number,y?:number,z?:number):vector
---@overload fun(v:vector):vector
---@operator unm: vector
---@operator add(number): vector
---@operator add(vector): vector
---@operator sub(number): vector
---@operator sub(vector): vector
---@operator mul(number): vector
---@operator mul(vector): vector
---@operator div(number): vector
---@operator div(vector): vector
vector = {}

---@param a vector
---@param b vector
---@param axis? vector
---@return number
function vector.angle(a, b, axis) end

---@param a vector
---@param b vector
---@return vector
function vector.cross(a, b) end

---@param a vector
---@param b vector
---@return number
function vector.distance(a, b) end

---@param a vector
---@param b vector
---@return number
function vector.dot(a, b) end

---@param v vector
---@return number
function vector.length(v) end

---@param a vector
---@param b vector
---@param t number
---@return vector
function vector.lerp(a, b, t) end

---@param v vector
---@return vector
function vector.normalize(v) end

---@overload fun(n: number): vector
---@param x number
---@param y number
---@param z? number
---@return vector
function vector.pack(x, y, z) end

---@param v vector
---@param q quaternion
---@return vector
function vector.rotate(v, q) end

---@param v vector
---@return number, number, number
function vector.unpack(v) end
