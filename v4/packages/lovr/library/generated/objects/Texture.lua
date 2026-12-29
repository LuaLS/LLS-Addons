---@meta

---@class Texture: Object
local Methods = {}

---@overload fun(hex: number, layer?: number, layerCount?: number, mipmap?: number, mipmapCount?: number)
---@overload fun(r: number, g: number, b: number, a: number, layer?: number, layerCount?: number, mipmap?: number, mipmapCount?: number)
---@overload fun(t: number[], layer?: number, layerCount?: number, mipmap?: number, mipmapCount?: number)
---@overload fun(v: vector, layer?: number, layerCount?: number, mipmap?: number, mipmapCount?: number)
function Methods:clear() end

---@param base? number
---@param count? number
function Methods:generateMipmaps(base, count) end

---@return number, number, number
function Methods:getDimensions() end

---@return TextureFormat, boolean
function Methods:getFormat() end

---@return number
function Methods:getHeight() end

---@return string
function Methods:getLabel() end

---@return number
function Methods:getLayerCount() end

---@return number
function Methods:getMipmapCount() end

---@param x? number
---@param y? number
---@param layer? number
---@param mipmap? number
---@param width? number
---@param height? number
---@return Image
function Methods:getPixels(x, y, layer, mipmap, width, height) end

---@return number
function Methods:getSampleCount() end

---@return Sampler
function Methods:getSampler() end

---@return TextureType
function Methods:getType() end

---@return number
function Methods:getWidth() end

---@param ... TextureUsage
---@return boolean
function Methods:hasUsage(...) end

---@param x? number
---@param y? number
---@param layer? number
---@param mipmap? number
---@param width? number
---@param height? number
---@return Readback
function Methods:newReadback(x, y, layer, mipmap, width, height) end

---@overload fun(texture: Texture, dstx?: number, dsty?: number, dstlayer?: number, dstmipmap?: number, srcx?: number, srcy?: number, srclayer?: number, srcmipmap?: number, width?: number, height?: number, layers?: number, srcwidth?: number, srcheight?: number, srcdepth?: number, filter?: FilterMode)
---@param image Image
---@param dstx? number
---@param dsty? number
---@param dstlayer? number
---@param dstmipmap? number
---@param srcx? number
---@param srcy? number
---@param srclayer? number
---@param srcmipmap? number
---@param width? number
---@param height? number
---@param layers? number
function Methods:setPixels(image, dstx, dsty, dstlayer, dstmipmap, srcx, srcy, srclayer, srcmipmap, width, height, layers) end

---@overload fun(sampler: Sampler)
---@overload fun()
---@param mode FilterMode
function Methods:setSampler(mode) end
