---@meta

material = {}

---@param shader string
---@return Material
function material.create(shader) end

---@param path string
---@param params string
---@return Material
function material.createFromImage(path, params) end

---@param path string
---@param x number
---@param y number
---@return Color
function material.getColor(path, x, y) end

---@param path string
---@param key string
---@return number?
function material.getFloat(path, key) end

---@param path string
---@return number
function material.getHeight(path) end

---@param path string
---@param key string
---@return number?
function material.getInt(path, key) end

---@param path string
---@return table
function material.getKeyValues(path) end

---@param path string
---@param key string
---@return VMatrix?
function material.getMatrix(path, key) end

---@param path string
---@return string
function material.getName(path) end

---@param path string
---@return string
function material.getShader(path) end

---@param path string
---@param key string
---@return string?
function material.getString(path, key) end

---@param path string
---@param texture string
---@return string?
function material.getTexture(path, texture) end

---@param path string
---@param key string
---@return Vector?
function material.getVector(path, key) end

---@param path string
---@param key string
---@return Vector?
function material.getVectorLinear(path, key) end

---@param path string
---@return number
function material.getWidth(path) end

---@param path string
---@return LockedMaterial
function material.load(path) end
