---@meta

---@class love.CompressedImageData: love.Data
local CompressedImageData = {}

---@return love.CompressedImageData
function CompressedImageData:clone() end

---@param mipmap? number
---@return number,number
function CompressedImageData:getDimensions(mipmap) end

---@return love.PixelFormat
function CompressedImageData:getFormat() end

---@param mipmap? number
---@return number
function CompressedImageData:getHeight(mipmap) end

---@return number
function CompressedImageData:getMipmapCount() end

---@param mipmap? number
---@return number
function CompressedImageData:getWidth(mipmap) end

---@class love.ImageData: love.Data
local ImageData = {}

---@return love.ImageData
function ImageData:clone() end

---@param format love.ImageFormat
---@param filename? string
---@return love.FileData
function ImageData:encode(format, filename) end

---@return number,number
function ImageData:getDimensions() end

---@return love.PixelFormat
function ImageData:getFormat() end

---@return number
function ImageData:getHeight() end

---@param x number
---@param y number
---@return number,number,number,number
function ImageData:getPixel(x, y) end

---@return number
function ImageData:getWidth() end

---@param callback love.PixelMapper
---@param x? number
---@param y? number
---@param width? number
---@param height? number
function ImageData:mapPixel(callback, x, y, width, height) end

---@param source love.ImageData
---@param destX number
---@param destY number
---@param sourceX? number
---@param sourceY? number
---@param width? number
---@param height? number
function ImageData:paste(source, destX, destY, sourceX, sourceY, width, height) end

---@return boolean
function ImageData:release() end

---@overload fun(self: love.ImageData, x: number, y: number, color: number[])
---@overload fun(self: love.ImageData, x: number, y: number, red: number)
---@overload fun(self: love.ImageData, x: number, y: number, red: number, green: number)
---@param x number
---@param y number
---@param red number
---@param green number
---@param blue number
---@param alpha? number
function ImageData:setPixel(x, y, red, green, blue, alpha) end
