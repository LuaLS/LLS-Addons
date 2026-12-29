---@meta

---@class Raytracer: Object
local Methods = {}

---@overload fun(model: Model, x?: number, y?: number, z?: number, scale?: number, angle?: number, ax?: number, ay?: number, az?: number, layers?: number, tag?: number): number
---@overload fun(mesh: Mesh, position: vector, scale3: vector, orientation: quaternion, layers?: number, tag?: number): number
---@overload fun(model: Model, position: vector, scale3: vector, orientation: quaternion, layers?: number, tag?: number): number
---@overload fun(mesh: Mesh, transform: Mat4, layers?: number, tag?: number): number
---@overload fun(model: Model, transform: Mat4, layers?: number, tag?: number): number
---@param mesh Mesh
---@param x? number
---@param y? number
---@param z? number
---@param scale? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param layers? number
---@param tag? number
---@return number
function Methods:add(mesh, x, y, z, scale, angle, ax, ay, az, layers, tag) end

function Methods:build() end

function Methods:clear() end

---@return number
function Methods:getCapacity() end

---@return number
function Methods:getCount() end

---@overload fun(id: number, position: vector, scale3: vector, orientation: quaternion, layers?: number, tag?: number)
---@overload fun(id: number, transform: Mat4, layers?: number, tag?: number)
---@param id number
---@param x? number
---@param y? number
---@param z? number
---@param scale? number
---@param angle? number
---@param ax? number
---@param ay? number
---@param az? number
---@param layers? number
---@param tag? number
function Methods:set(id, x, y, z, scale, angle, ax, ay, az, layers, tag) end
