---@meta

---@class luvit.path
---@field sep string
---@field root string
local path = {}

---@param filepath string
---@return string
function path.getRoot(filepath) end

---@return string
function path.getSep() end

---@param a string
---@param b string
---@return boolean
function path.pathsEqual(a, b) end

---@param filepath string
---@return string
function path.normalize(filepath) end

---@param filepath string
---@return string
function path.dirname(filepath) end

---@param filepath string
---@return string
function path.extname(filepath) end

---@param filepath string
---@return string
function path.normalizeSeparators(filepath) end

---@param filepath string
---@return boolean
function path.isAbsolute(filepath) end

---@param filepath string
---@return boolean
function path.isUNC(filepath) end

---@param filepath string
---@return boolean
function path.isDriveRelative(filepath) end

---@param filepath string
---@param extension? string
---@return string
function path.basename(filepath, extension) end

---@param ... string
---@return string
function path.join(...) end

---@param ... string
---@return string
function path.resolve(...) end

---@param from string
---@param to string
---@return string
function path.relative(from, to) end

return path
