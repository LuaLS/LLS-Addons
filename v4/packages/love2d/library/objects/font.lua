---@meta

---@class love.GlyphData: love.Data
local GlyphData = {}

---@return love.GlyphData
function GlyphData:clone() end

---@return number
function GlyphData:getAdvance() end

---@return number,number
function GlyphData:getBearing() end

---@return number,number,number,number
function GlyphData:getBoundingBox() end

---@return number,number
function GlyphData:getDimensions() end

---@return love.PixelFormat
function GlyphData:getFormat() end

---@return number
function GlyphData:getGlyph() end

---@return string
function GlyphData:getGlyphString() end

---@return number
function GlyphData:getHeight() end

---@return number
function GlyphData:getWidth() end

---@class love.Rasterizer: love.Object
local Rasterizer = {}

---@return number
function Rasterizer:getAdvance() end

---@return number
function Rasterizer:getAscent() end

---@return number
function Rasterizer:getDescent() end

---@return number
function Rasterizer:getGlyphCount() end

---@param glyph string|number
---@return love.GlyphData
function Rasterizer:getGlyphData(glyph) end

---@return number
function Rasterizer:getHeight() end

---@return number
function Rasterizer:getLineHeight() end

---@param glyph string|number
---@param ... string|number
---@return boolean
function Rasterizer:hasGlyphs(glyph, ...) end
