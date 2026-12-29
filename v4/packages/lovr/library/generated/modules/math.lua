---@meta

lovr.math = {}

function lovr.math.drain() end

---@overload fun(color: number[]): (number, number, number)
---@overload fun(x: number): number
---@param gr number
---@param gg number
---@param gb number
---@return number, number, number
function lovr.math.gammaToLinear(gr, gg, gb) end

---@return number
function lovr.math.getRandomSeed() end

---@overload fun(color: number[]): (number, number, number)
---@overload fun(x: number): number
---@param lr number
---@param lg number
---@param lb number
---@return number, number, number
function lovr.math.linearToGamma(lr, lg, lb) end

---@deprecated
---@overload fun(n: Mat4): Mat4
---@overload fun(position?: vector, scale?: vector, rotation?: quaternion): Mat4
---@overload fun(position?: vector, rotation?: quaternion): Mat4
---@overload fun(...: number): Mat4
---@overload fun(d: number): Mat4
---@return Mat4
function lovr.math.mat4() end

---@overload fun(v: vector, ...: any): Curve
---@overload fun(points: table): Curve
---@overload fun(n: number): Curve
---@param x number
---@param y number
---@param z number
---@param ... any
---@return Curve
function lovr.math.newCurve(x, y, z, ...) end

---@overload fun(n: Mat4): Mat4
---@overload fun(position?: vector, scale?: vector, rotation?: quaternion): Mat4
---@overload fun(position?: vector, rotation?: quaternion): Mat4
---@overload fun(...: number): Mat4
---@overload fun(d: number): Mat4
---@return Mat4
function lovr.math.newMat4() end

---@deprecated
---@overload fun(q: quaternion): quaternion
---@overload fun(angle: number, ax: number, ay: number, az: number): quaternion
---@return quaternion
function lovr.math.newQuat() end

---@overload fun(seed: number): RandomGenerator
---@overload fun(low: number, high: number): RandomGenerator
---@return RandomGenerator
function lovr.math.newRandomGenerator() end

---@deprecated
---@overload fun(v: vector): vector
---@param x? number
---@param y? number
---@param z? number
---@return vector
function lovr.math.newVec2(x, y, z) end

---@deprecated
---@overload fun(v: vector): vector
---@param x? number
---@param y? number
---@param z? number
---@return vector
function lovr.math.newVec3(x, y, z) end

---@deprecated
---@overload fun(v: vector): vector
---@param x? number
---@param y? number
---@param z? number
---@return vector
function lovr.math.newVec4(x, y, z) end

---@overload fun(x: number, y: number): number
---@overload fun(x: number, y: number, z: number): number
---@overload fun(x: number, y: number, z: number, w: number): number
---@param x number
---@return number
function lovr.math.noise(x) end

---@deprecated
---@overload fun(q: quaternion): quaternion
---@overload fun(angle: number, ax: number, ay: number, az: number): quaternion
---@return quaternion
function lovr.math.quat() end

---@overload fun(high: number): number
---@overload fun(low: number, high: number): number
---@return number
function lovr.math.random() end

---@param sigma? number
---@param mu? number
---@return number
function lovr.math.randomNormal(sigma, mu) end

---@param seed number
function lovr.math.setRandomSeed(seed) end

---@deprecated
---@overload fun(v: vector): vector
---@param x? number
---@param y? number
---@param z? number
---@return vector
function lovr.math.vec2(x, y, z) end

---@deprecated
---@overload fun(v: vector): vector
---@param x? number
---@param y? number
---@param z? number
---@return vector
function lovr.math.vec3(x, y, z) end

---@deprecated
---@overload fun(v: vector): vector
---@param x? number
---@param y? number
---@param z? number
---@return vector
function lovr.math.vec4(x, y, z) end
