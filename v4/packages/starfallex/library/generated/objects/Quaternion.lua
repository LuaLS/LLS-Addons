---@meta

---@class Quaternion
---@field r number
---@field i number
---@field j number
---@field k number
---@field [integer] number
---@operator unm: Quaternion
---@operator add(Quaternion): Quaternion
---@operator add(number): Quaternion
---@operator sub(Quaternion): Quaternion
---@operator sub(number): Quaternion
---@operator mul(Quaternion): Quaternion
---@operator mul(number): Quaternion
---@operator div(Quaternion): Quaternion
---@operator div(number): Quaternion
---@operator pow(number): Quaternion
---@operator pow(Quaternion): Quaternion
local Methods = {}

---@return Quaternion
function Methods:clone() end

function Methods:conjugate() end

---@param quat Quaternion
---@return number
function Methods:dot(quat) end

function Methods:exp() end

---@return Quaternion
function Methods:getConjugate() end

---@return Angle
function Methods:getEulerAngle() end

---@return Quaternion
function Methods:getExp() end

---@return Vector
function Methods:getForward() end

---@return Quaternion
function Methods:getInverse() end

---@return Quaternion
function Methods:getLog() end

---@param Optional? boolean
---@return VMatrix
function Methods:getMatrix(Optional) end

---@return Quaternion
function Methods:getMod() end

---@return number
function Methods:getNorm() end

---@return number
function Methods:getNormSqr() end

---@return Quaternion
function Methods:getNormalized() end

---@return Vector
function Methods:getRight() end

---@param full? boolean
---@return number
function Methods:getRotationAngle(full) end

---@return Vector
function Methods:getRotationAxis() end

---@return Vector
function Methods:getRotationVector() end

---@return Vector
function Methods:getUp() end

---@return Vector
function Methods:getVector() end

function Methods:inverse() end

function Methods:log() end

function Methods:mod() end

function Methods:normalize() end

---@param r number
---@param i number
---@param j number
---@param k number
function Methods:pack(r, i, j, k) end

---@param quat Quaternion
function Methods:set(quat) end

---@param i number
---@return Quaternion
function Methods:setI(i) end

---@param j number
---@return Quaternion
function Methods:setJ(j) end

---@param k number
---@return Quaternion
function Methods:setK(k) end

---@param r number
---@return Quaternion
function Methods:setR(r) end

---@return number, number, number, number
function Methods:unpack() end
