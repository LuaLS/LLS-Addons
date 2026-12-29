---@meta

---@class Shader: Object
local Methods = {}

---@param flags table
---@return Shader
function Methods:clone(flags) end

---@param name string
---@return table?, number
function Methods:getBufferFormat(name) end

---@return string
function Methods:getLabel() end

---@return ShaderType
function Methods:getType() end

---@return number, number, number
function Methods:getWorkgroupSize() end

---@overload fun(location: number): boolean
---@param name string
---@return boolean
function Methods:hasAttribute(name) end

---@param stage ShaderStage
---@return boolean
function Methods:hasStage(stage) end

---@param name string
---@return boolean
function Methods:hasVariable(name) end
