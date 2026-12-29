---@meta

---@class Mesh: Object
local Methods = {}

function Methods:buildRaytracer() end

---@return boolean
function Methods:computeBoundingBox() end

---@return number
function Methods:getBaseVertex() end

---@return ...([number,number,number,number,number,number]|[nil,nil,nil,nil,nil,nil])
function Methods:getBoundingBox() end

---@return DrawMode
function Methods:getDrawMode() end

---@overload fun()
---@return number, number, number
function Methods:getDrawRange() end

---@return Buffer
function Methods:getIndexBuffer() end

---@return number[]?
function Methods:getIndices() end

---@return Material
function Methods:getMaterial() end

---@return Buffer
function Methods:getVertexBuffer() end

---@return number
function Methods:getVertexCount() end

---@return Lovr.Graphics.Mesh.GetVertexFormat.Format[]
function Methods:getVertexFormat() end

---@return number
function Methods:getVertexStride() end

---@param index? number
---@param count? number
---@return number[][]?
function Methods:getVertices(index, count) end

---@param offset? number
function Methods:setBaseVertex(offset) end

---@overload fun()
---@param minx number
---@param maxx number
---@param miny number
---@param maxy number
---@param minz number
---@param maxz number
function Methods:setBoundingBox(minx, maxx, miny, maxy, minz, maxz) end

---@param mode DrawMode
function Methods:setDrawMode(mode) end

---@overload fun(start: number, count: number, offset: number)
---@overload fun()
---@param start number
---@param count number
function Methods:setDrawRange(start, count) end

---@param buffer Buffer
function Methods:setIndexBuffer(buffer) end

---@overload fun(blob: Blob, type: DataType)
---@overload fun()
---@param t number[]
function Methods:setIndices(t) end

---@overload fun(texture: Texture)
---@param material Material
function Methods:setMaterial(material) end

---@overload fun(blob: Blob, index?: number, count?: number)
---@param vertices number[][]
---@param index? number
---@param count? number
function Methods:setVertices(vertices, index, count) end
