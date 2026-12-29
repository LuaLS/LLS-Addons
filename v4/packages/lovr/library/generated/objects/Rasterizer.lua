---@meta

---@class Rasterizer: Object
local Methods = {}

---@param glyph string|number
---@return number
function Methods:getAdvance(glyph) end

---@return number
function Methods:getAscent() end

---@param glyph string|number
---@return number
function Methods:getBearing(glyph) end

---@overload fun(): (number, number, number, number)
---@param glyph string|number
---@return number, number, number, number
function Methods:getBoundingBox(glyph) end

---@param glyph string|number
---@param three boolean
---@return table
function Methods:getCurves(glyph, three) end

---@return number
function Methods:getDescent() end

---@overload fun(): (number, number)
---@param glyph string
---@return number, number
function Methods:getDimensions(glyph) end

---@return number
function Methods:getFontSize() end

---@return number
function Methods:getGlyphCount() end

---@overload fun(): number
---@param glyph string|number
---@return number
function Methods:getHeight(glyph) end

---@param first string|number
---@param second string|number
---@return number
function Methods:getKerning(first, second) end

---@return number
function Methods:getLeading() end

---@overload fun(): number
---@param glyph string|number
---@return number
function Methods:getWidth(glyph) end

---@param ... string|number
---@return boolean
function Methods:hasGlyphs(...) end

---@param glyph string|number
---@param spread? number
---@param padding? number
---@return Image
function Methods:newImage(glyph, spread, padding) end
