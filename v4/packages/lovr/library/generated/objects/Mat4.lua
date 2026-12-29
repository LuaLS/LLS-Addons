---@meta

---@class Mat4: Object
---@operator mul(Mat4): Mat4
---@operator mul(vector): vector
local Methods = {}

---@param n Mat4
---@return boolean
function Methods:equals(n) end

---@param left number
---@param right number
---@param up number
---@param down number
---@param near number
---@param far? number
---@return Mat4
function Methods:fov(left, right, up, down, near, far) end

---@return number, number, number, number
function Methods:getOrientation() end

---@return number, number, number, number, number, number, number
function Methods:getPose() end

---@return number, number, number
function Methods:getPosition() end

---@return number, number, number
function Methods:getScale() end

---@return Mat4
function Methods:identity() end

---@return Mat4
function Methods:invert() end

---@param from vector
---@param to vector
---@param up? vector
---@return Mat4
function Methods:lookAt(from, to, up) end

---@overload fun(x: number, y: number, z: number, w?: number): (number, number, number, number)
---@overload fun(v: vector): vector
---@param n Mat4
---@return Mat4
function Methods:mul(n) end

---@overload fun(width: number, height: number, near: number, far: number): Mat4
---@param left number
---@param right number
---@param bottom number
---@param top number
---@param near number
---@param far number
---@return Mat4
function Methods:orthographic(left, right, bottom, top, near, far) end

---@param fov number
---@param aspect number
---@param near number
---@param far? number
---@return Mat4
function Methods:perspective(fov, aspect, near, far) end

---@param position vector
---@param normal vector
---@return Mat4
function Methods:reflect(position, normal) end

---@overload fun(angle: number, ax?: number, ay?: number, az?: number): Mat4
---@param q quaternion
---@return Mat4
function Methods:rotate(q) end

---@overload fun(sx: number, sy?: number, sz?: number): Mat4
---@param scale vector
---@return Mat4
function Methods:scale(scale) end

---@overload fun(n: Mat4): Mat4
---@overload fun(x: number, y: number, z: number, sx: number, sy: number, sz: number, angle: number, ax: number, ay: number, az: number): Mat4
---@overload fun(x: number, y: number, z: number, angle: number, ax: number, ay: number, az: number): Mat4
---@overload fun(position: vector, scale: vector, rotation: quaternion): Mat4
---@overload fun(position: vector, rotation: quaternion): Mat4
---@overload fun(...: number): Mat4
---@overload fun(d: number): Mat4
---@return Mat4
function Methods:set() end

---@overload fun(orientation: quaternion): Mat4
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@return Mat4
function Methods:setOrientation(angle, ax, ay, az) end

---@overload fun(position: vector, orientation: quaternion): Mat4
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@return Mat4
function Methods:setPose(x, y, z, angle, ax, ay, az) end

---@overload fun(position: vector): Mat4
---@param x number
---@param y number
---@param z number
---@return Mat4
function Methods:setPosition(x, y, z) end

---@overload fun(scale: vector): Mat4
---@param sx? number
---@param sy? number
---@param sz? number
---@return Mat4
function Methods:setScale(sx, sy, sz) end

---@param from vector
---@param to vector
---@param up? vector
---@return Mat4
function Methods:target(from, to, up) end

---@overload fun(x: number, y: number, z: number): Mat4
---@param v vector
---@return Mat4
function Methods:translate(v) end

---@return Mat4
function Methods:transpose() end

---@param raw? boolean
---@return ... number
function Methods:unpack(raw) end
