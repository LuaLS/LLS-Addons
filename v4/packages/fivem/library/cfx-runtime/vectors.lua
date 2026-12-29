---@meta

---@alias Player number
---@alias Hash number
---@alias Entity number
---@alias Ped number
---@alias Object number
---@alias Vehicle number
---@alias Pickup number
---@alias Blip number
---@alias Cam number
---@alias FireId number
---@alias Interior number
---@alias ScrHandle number

---@class vector2
---@field x number
---@field y number
---@field xy vector2
---@field yx vector2
---@operator len: number
---@operator unm: vector2
---@operator add(number): vector2
---@operator add(vector2): vector2
---@operator sub(number): vector2
---@operator sub(vector2): vector2
---@operator mul(number): vector2
---@operator mul(vector2): vector2
---@operator div(number): vector2
---@operator div(vector2): vector2
---@operator mod(number): vector2
---@operator mod(vector2): vector2
---@operator pow(number): vector2
---@operator pow(vector2): vector2
local Vector2 = {}

---@overload fun(value: number): vector2
---@overload fun(value: vector2): vector2
---@param x number
---@param y number
---@return vector2
function vector2(x, y) end


---@class vector3
---@field x number
---@field y number
---@field z number
---@field xy vector2
---@field xyz vector3
---@field yz vector2
---@field xz vector2
---@field yx vector2
---@field yzx vector3
---@field zxy vector3
---@field xzy vector3
---@field zyx vector3
---@operator len: number
---@operator unm: vector3
---@operator add(number): vector3
---@operator add(vector3): vector3
---@operator sub(number): vector3
---@operator sub(vector3): vector3
---@operator mul(number): vector3
---@operator mul(vector3): vector3
---@operator div(number): vector3
---@operator div(vector3): vector3
---@operator mod(number): vector3
---@operator mod(vector3): vector3
---@operator pow(number): vector3
---@operator pow(vector3): vector3
local Vector3 = {}

---@overload fun(value: number): vector3
---@overload fun(xy: vector2, z: number): vector3
---@overload fun(value: vector3): vector3
---@param x number
---@param y number
---@param z number
---@return vector3
function vector3(x, y, z) end


---@class vector4
---@field x number
---@field y number
---@field z number
---@field w number
---@field xy vector2
---@field xyz vector3
---@field zw vector2
---@field yz vector2
---@field xz vector2
---@field yx vector2
---@field yzx vector3
---@field zxy vector3
---@field xzy vector3
---@field zyx vector3
---@operator len: number
---@operator unm: vector4
---@operator add(number): vector4
---@operator add(vector4): vector4
---@operator sub(number): vector4
---@operator sub(vector4): vector4
---@operator mul(number): vector4
---@operator mul(vector4): vector4
---@operator div(number): vector4
---@operator div(vector4): vector4
---@operator mod(number): vector4
---@operator mod(vector4): vector4
---@operator pow(number): vector4
---@operator pow(vector4): vector4
local Vector4 = {}

---@overload fun(value: number): vector4
---@overload fun(xy: vector2, z: number, w: number): vector4
---@overload fun(xyz: vector3, w: number): vector4
---@overload fun(xy: vector2, zw: vector2): vector4
---@overload fun(value: vector4): vector4
---@param x number
---@param y number
---@param z number
---@param w number
---@return vector4
function vector4(x, y, z, w) end

---@class quat
---@field x number
---@field y number
---@field z number
---@field w number
---@operator len: number
---@operator mul(vector3): vector3
---@operator mul(quat): quat
---@operator unm: quat
local Quaternion = {}

---@overload fun(angle: number, axis: vector3): quat
---@overload fun(from: vector3, to: vector3): quat
---@overload fun(): quat
---@overload fun(value: quat): quat
---@overload fun(euler: vector3): quat
---@overload fun(vector: vector3, scalar: number): quat
---@param w number
---@param x number
---@param y number
---@param z number
---@return quat
function quat(w, x, y, z) end

---@overload fun(x: number): number
---@overload fun(x: number, y: number): vector2
---@overload fun(x: number, y: number, z: number): vector3
---@param x number
---@param y number
---@param z number
---@param w number
---@return vector4
function vec(x, y, z, w) end

---@generic T: vector2|vector3|vector4|quat
---@param value T
---@return T
function norm(value) end

---@generic T: vector2|vector3|vector4|quat
---@param left T
---@param right T
---@return number
function dot(left, right) end

---@overload fun(left: vector2, right: vector2): number
---@overload fun(left: quat, right: quat): quat
---@overload fun(left: quat, right: vector3): vector3
---@overload fun(left: vector3, right: quat): vector3
---@param left vector3
---@param right vector3
---@return vector3
function cross(left, right) end

---@overload fun(from: vector2, to: vector2, amount: number): vector2
---@overload fun(from: vector3, to: vector3, amount: number): vector3
---@overload fun(from: vector4, to: vector4, amount: number): vector4
---@param from quat
---@param to quat
---@param amount number
---@return quat
function slerp(from, to, amount) end

---@overload fun(matrix: FiveM.Matrix): FiveM.Matrix
---@param rotation quat
---@return quat
function inv(rotation) end

---@param x number
---@return number
function vector1(x) end

vec1 = vector1
vec2 = vector2
vec3 = vector3
vec4 = vector4
vector = vec
qua = quat
