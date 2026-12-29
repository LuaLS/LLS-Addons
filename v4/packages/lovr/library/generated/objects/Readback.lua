---@meta

---@class Readback: Object
local Methods = {}

---@return Blob?
function Methods:getBlob() end

---@return table?
function Methods:getData() end

---@return Image?
function Methods:getImage() end

---@return boolean
function Methods:isComplete() end

function Methods:wait() end
