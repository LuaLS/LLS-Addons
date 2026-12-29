---@meta

---@class love.DroppedFile: love.File
local DroppedFile = {}

---@class love.File: love.Object
local File = {}

---@return boolean
function File:close() end

---@return ...([true]|[nil,string])
function File:flush() end

---@return love.BufferMode,number
function File:getBuffer() end

---@return string
function File:getExtension() end

---@return string
function File:getFilename() end

---@return love.FileMode
function File:getMode() end

---@return number
function File:getSize() end

---@return boolean
function File:isEOF() end

---@return boolean
function File:isOpen() end

---@return fun():string?
function File:lines() end

---@param mode love.FileMode
---@return ...([true]|[nil,string])
function File:open(mode) end

---@overload fun(self: love.File, container: 'data', bytes?: number): (...([love.FileData,number]|[nil,string]))
---@overload fun(self: love.File, container: 'string', bytes?: number): (...([string,number]|[nil,string]))
---@param bytes? number
---@return ...([string,number]|[nil,string])
function File:read(bytes) end

---@param position number
---@return boolean
function File:seek(position) end

---@param mode love.BufferMode
---@param size? number
---@return ...([true]|[nil,string])
function File:setBuffer(mode, size) end

---@return number
function File:tell() end

---@param data string|love.Data
---@param size? number
---@return ...([true]|[nil,string])
function File:write(data, size) end

---@class love.FileData: love.Data
local FileData = {}

---@return love.FileData
function FileData:clone() end

---@return string
function FileData:getExtension() end

---@return string
function FileData:getFilename() end
