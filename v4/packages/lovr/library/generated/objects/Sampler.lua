---@meta

---@class Sampler: Object
local Methods = {}

---@return number
function Methods:getAnisotropy() end

---@return CompareMode
function Methods:getCompareMode() end

---@return FilterMode, FilterMode, FilterMode
function Methods:getFilter() end

---@return number, number
function Methods:getMipmapRange() end

---@return WrapMode, WrapMode, WrapMode
function Methods:getWrap() end
