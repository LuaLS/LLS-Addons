---@meta

---@class luvit.require.Module
---@field path string
---@field dir string
---@field exports any
local Module = {}

---@param path string
---@return string?
---@return string?
function Module:load(path) end

---@param path string
---@return any
function Module:scan(path) end

---@param path string
---@return table?
---@return string?
function Module:stat(path) end

---@param path string
---@param callback function
---@return any
function Module:action(path, callback) end

---@param name string
---@return string?
function Module:resolve(name) end

---@param name string
---@return any
function Module:require(name) end

---@param modulePath string
---@return fun(name: string): any
---@return luvit.require.Module
local function create(modulePath) end

return create
