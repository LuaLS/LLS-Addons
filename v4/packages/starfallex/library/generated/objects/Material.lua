---@meta

---@class Material: LockedMaterial
local Methods = {}

function Methods:destroy() end

---@param key string
function Methods:downloadTexture(key) end

function Methods:recompute() end

---@param key string
---@param v number
function Methods:setFloat(key, v) end

---@param key string
---@param v number
function Methods:setInt(key, v) end

---@param key string
---@param v VMatrix
function Methods:setMatrix(key, v) end

---@param key string
---@param v string
function Methods:setString(key, v) end

---@param key string
---@param v string
function Methods:setTexture(key, v) end

---@param key string
---@param name string
function Methods:setTextureRenderTarget(key, name) end

---@param key string
---@param url string
---@param cb? function
---@param done? function
function Methods:setTextureURL(key, url, cb, done) end

---@param key string
function Methods:setUndefined(key) end

---@param key string
---@param v Vector
function Methods:setVector(key, v) end
