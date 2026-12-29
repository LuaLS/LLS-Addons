---@meta

mesh = {}

function mesh.advanceVertex() end

---@return Mesh
function mesh.createEmpty() end

---@return Mesh
function mesh.createEmptySkinned() end

---@param obj string
---@param threaded? boolean
---@param triangulate? boolean
---@return table
function mesh.createFromObj(obj, threaded, triangulate) end

---@param vertices table
---@param threaded? boolean
---@return Mesh
function mesh.createFromTable(vertices, threaded) end

---@param vertices table
---@param threaded? boolean
---@return table, table
function mesh.findConvexHull(vertices, threaded) end

---@param mesh_obj? Mesh
---@param prim_type number
---@param prim_count number
---@param func function
function mesh.generate(mesh_obj, prim_type, prim_count, func) end

---@param vertices table
---@param inverted? boolean
---@param smooth_limit? number
function mesh.generateNormals(vertices, inverted, smooth_limit) end

---@param vertices table
function mesh.generateTangents(vertices) end

---@param vertices table
---@param scale number
function mesh.generateUV(vertices, scale) end

---@param model string
---@param lod? number
---@param bodygroupMask? number
---@return table, table
function mesh.getModelMeshes(model, lod, bodygroupMask) end

---@param obj string
---@param threaded? boolean
---@param triangulate? boolean
---@return table, table
function mesh.parseObj(obj, threaded, triangulate) end

---@return number
function mesh.trianglesLeft() end

---@return number
function mesh.trianglesLeftRender() end

---@param index number
---@param matrixId number
---@param weight number
function mesh.writeBoneData(index, matrixId, weight) end

---@param r number
---@param g number
---@param b number
---@param a number
function mesh.writeColor(r, g, b, a) end

---@param normal Vector
function mesh.writeNormal(normal) end

---@param pos Vector
function mesh.writePosition(pos) end

---@param v1 Vector
---@param v2 Vector
---@param v3 Vector
---@param v4 Vector
---@param col Color
function mesh.writeQuad(v1, v2, v3, v4, col) end

---@param position Vector
---@param normal Vector
---@param w number
---@param h number
---@param col Color
function mesh.writeQuadEasy(position, normal, w, h, col) end

---@param stage number
---@param u number
---@param v number
function mesh.writeUV(stage, u, v) end

---@param x number
---@param y number
---@param z number
---@param handedness number
function mesh.writeUserData(x, y, z, handedness) end
