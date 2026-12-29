---@meta

love.image = {}

---@param source love.ImageSource
---@return boolean
function love.image.isCompressed(source) end

---@param source love.ImageSource
---@return love.CompressedImageData
function love.image.newCompressedData(source) end

---@param image love.ImageData
---@return love.ImageData,love.ImageData,love.ImageData,love.ImageData,love.ImageData,love.ImageData
function love.image.newCubeFaces(image) end

---@overload fun(source: love.ImageSource): love.ImageData
---@param width number
---@param height number
---@param format? love.PixelFormat
---@param data? string|love.Data
---@return love.ImageData
function love.image.newImageData(width, height, format, data) end

return love.image
