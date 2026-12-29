---@meta

love.font = {}

---@param source string|love.File|love.FileData
---@param images? love.FontImageSource|love.FontImageSource[]
---@param dpiScale? number
---@return love.Rasterizer
function love.font.newBMFontRasterizer(source, images, dpiScale) end

---@param rasterizer love.Rasterizer
---@param glyph string|number
---@return love.GlyphData
function love.font.newGlyphData(rasterizer, glyph) end

---@param source love.FontImageSource
---@param glyphs string
---@param extraSpacing? number
---@param dpiScale? number
---@return love.Rasterizer
function love.font.newImageRasterizer(source, glyphs, extraSpacing, dpiScale) end

---@overload fun(source: string|love.File|love.Data, size: number, hinting?: love.HintingMode, dpiScale?: number): love.Rasterizer
---@overload fun(source: string|love.File|love.FileData): love.Rasterizer
---@overload fun(source: string|love.File|love.FileData, images: love.FontImageSource|love.FontImageSource[], dpiScale?: number): love.Rasterizer
---@param size? number
---@param hinting? love.HintingMode
---@param dpiScale? number
---@return love.Rasterizer
function love.font.newRasterizer(size, hinting, dpiScale) end

---@overload fun(source: string|love.File|love.Data, size?: number, hinting?: love.HintingMode, dpiScale?: number): love.Rasterizer
---@param size? number
---@param hinting? love.HintingMode
---@param dpiScale? number
---@return love.Rasterizer
function love.font.newTrueTypeRasterizer(size, hinting, dpiScale) end

return love.font
