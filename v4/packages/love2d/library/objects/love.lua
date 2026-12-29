---@meta

---@class love.Object
local Object = {}

---@return boolean
function Object:release() end

---@return string
function Object:type() end

---@param name string
---@return boolean
function Object:typeOf(name) end

---@class love.Stream: love.Object
local Stream = {}
