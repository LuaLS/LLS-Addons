---@meta

---@class quaternion
---@field x number
---@field y number
---@field z number
---@field w number
---@overload fun():quaternion
---@overload fun(q:quaternion):quaternion
---@overload fun(angle:number,ax:number,ay:number,az:number):quaternion
---@operator mul(vector): vector
---@operator mul(quaternion): quaternion
quaternion = {}

---@param angle number
---@param ax number
---@param ay number
---@param az number
---@return quaternion
function quaternion.angleaxis(angle, ax, ay, az) end

---@param a vector
---@param b vector
---@return quaternion
function quaternion.between(a, b) end

---@param q quaternion
---@return quaternion
function quaternion.conjugate(q) end

---@param q quaternion
---@return vector
function quaternion.direction(q) end

---@param pitch number
---@param yaw number
---@param roll number
---@return quaternion
function quaternion.euler(pitch, yaw, roll) end

---@param direction vector
---@param up? number
---@return quaternion
function quaternion.lookdir(direction, up) end

---@overload fun(): quaternion
---@param x number
---@param y number
---@param z number
---@param w number
---@return quaternion
function quaternion.pack(x, y, z, w) end

---@param a quaternion
---@param b vector
---@param t number
---@return quaternion
function quaternion.slerp(a, b, t) end

---@param q quaternion
---@return number, number, number, number
function quaternion.toangleaxis(q) end

---@param q quaternion
---@return number, number, number
function quaternion.toeuler(q) end

---@param q quaternion
---@return number, number, number, number
function quaternion.unpack(q) end
