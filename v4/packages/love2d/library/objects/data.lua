---@meta

---@class love.ByteData: love.Data
local ByteData = {}

---@return love.ByteData
function ByteData:clone() end

---@class love.CompressedData: love.Data
local CompressedData = {}

---@return love.CompressedData
function CompressedData:clone() end

---@return love.CompressedDataFormat
function CompressedData:getFormat() end

---@class love.Data: love.Object
local Data = {}

---@return any
function Data:getFFIPointer() end

---@return lightuserdata
function Data:getPointer() end

---@return number
function Data:getSize() end

---@return string
function Data:getString() end

---@class love.DataView: love.Data
local DataView = {}

---@return love.DataView
function DataView:clone() end
