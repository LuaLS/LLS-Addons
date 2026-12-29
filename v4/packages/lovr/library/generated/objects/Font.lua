---@meta

---@class Font: Object
local Methods = {}

---@return number
function Methods:getAscent() end

---@return number
function Methods:getDescent() end

---@return number
function Methods:getHeight() end

---@param first string|number
---@param second string|number
---@return number
function Methods:getKerning(first, second) end

---@return number
function Methods:getLineSpacing() end

---@overload fun(strings: table, wrap: number): string[]
---@param string string
---@param wrap number
---@return string[]
function Methods:getLines(string, wrap) end

---@return number
function Methods:getPixelDensity() end

---@return Rasterizer
function Methods:getRasterizer() end

---@overload fun(strings: table, wrap?: number, halign: HorizontalAlign, valign: VerticalAlign): (number[], Material)
---@param string string
---@param wrap? number
---@param halign HorizontalAlign
---@param valign VerticalAlign
---@return number[], Material
function Methods:getVertices(string, wrap, halign, valign) end

---@overload fun(strings: table): number
---@param string string
---@return number
function Methods:getWidth(string) end

---@param spacing number
function Methods:setLineSpacing(spacing) end

---@overload fun()
---@param density number
function Methods:setPixelDensity(density) end
