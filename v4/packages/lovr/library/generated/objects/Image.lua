---@meta

---@class Image: Object
local Methods = {}

---@return Blob
function Methods:encode() end

---@return Blob
function Methods:getBlob() end

---@return number, number
function Methods:getDimensions() end

---@return TextureFormat
function Methods:getFormat() end

---@return number
function Methods:getHeight() end

---@param x number
---@param y number
---@return number, number, number, number
function Methods:getPixel(x, y) end

---@param level? number
---@param layer? number
---@return userdata
function Methods:getPointer(level, layer) end

---@return number
function Methods:getWidth() end

---@param callback function
---@param x? number
---@param y? number
---@param w? number
---@param h? number
function Methods:mapPixel(callback, x, y, w, h) end

---@param source Image
---@param x? number
---@param y? number
---@param fromX? number
---@param fromY? number
---@param width? number
---@param height? number
function Methods:paste(source, x, y, fromX, fromY, width, height) end

---@param x number
---@param y number
---@param r number
---@param g number
---@param b number
---@param a? number
function Methods:setPixel(x, y, r, g, b, a) end
