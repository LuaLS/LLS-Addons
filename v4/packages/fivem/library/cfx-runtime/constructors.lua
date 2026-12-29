---@meta

---@class FiveM.Matrix
---@field [integer] vector2|vector3|vector4
---@operator mul(FiveM.Matrix): FiveM.Matrix
---@operator mul(number): FiveM.Matrix
---@operator add(FiveM.Matrix): FiveM.Matrix
---@operator sub(FiveM.Matrix): FiveM.Matrix

---@alias FiveM.MatrixElement number|vector2|vector3|vector4|quat|FiveM.Matrix|table

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat2x2(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat2x3(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat2x4(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat3x2(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat3x3(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat3x4(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat4x2(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat4x3(...) end

---@param ... FiveM.MatrixElement
---@return FiveM.Matrix
function mat4x4(...) end

mat2 = mat2x2
mat3 = mat3x3
mat4 = mat4x4

---@overload fun(x: number): integer
---@overload fun(x: number, y: number): vector2
---@overload fun(x: number, y: number, z: number): vector3
---@param x number
---@param y number
---@param z number
---@param w number
---@return vector4
function ivec(x, y, z, w) end

---@param x number
---@return integer
function ivec1(x) end

---@param ... number|vector2|vector3|vector4
---@return vector2
function ivec2(...) end

---@param ... number|vector2|vector3|vector4
---@return vector3
function ivec3(...) end

---@param ... number|vector2|vector3|vector4
---@return vector4
function ivec4(...) end

---@overload fun(x: boolean|number): boolean
---@overload fun(x: boolean|number, y: boolean|number): vector2
---@overload fun(x: boolean|number, y: boolean|number, z: boolean|number): vector3
---@param x boolean|number
---@param y boolean|number
---@param z boolean|number
---@param w boolean|number
---@return vector4
function bvec(x, y, z, w) end

---@param x boolean|number
---@return boolean
function bvec1(x) end

---@param ... boolean|number|vector2|vector3|vector4
---@return vector2
function bvec2(...) end

---@param ... boolean|number|vector2|vector3|vector4
---@return vector3
function bvec3(...) end

---@param ... boolean|number|vector2|vector3|vector4
---@return vector4
function bvec4(...) end
