---@meta

---@class Wirelink
---@field [string] any
---@field [number] any
local Methods = {}

---@return Entity
function Methods:entity() end

---@param name string
---@return Entity?
function Methods:getWiredTo(name) end

---@param name string
---@return string?
function Methods:getWiredToName(name) end

---@param name string
---@return string?
function Methods:inputType(name) end

---@param name string
---@return any
function Methods:inputValue(name) end

---@return table
function Methods:inputs() end

---@return boolean
function Methods:isValid() end

---@param name string
---@return boolean
function Methods:isWired(name) end

---@param name string
---@return string?
function Methods:outputType(name) end

---@return table
function Methods:outputs() end
