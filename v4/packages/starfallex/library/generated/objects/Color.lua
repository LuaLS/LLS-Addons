---@meta

---@class Color
---@field r number
---@field g number
---@field b number
---@field a number
---@field [integer] number
---@operator add(Color): Color
---@operator sub(Color): Color
---@operator mul(Color): Color
---@operator mul(number): Color
---@operator div(Color): Color
---@operator div(number): Color
local Methods = {}

---@return Color
function Methods:clone() end

---@return Color
function Methods:hsvToRGB() end

---@return Color
function Methods:rgbToHSV() end

---@param idp? number
function Methods:round(idp) end

---@param b Color
function Methods:set(b) end

---@param a number
---@return Color
function Methods:setA(a) end

---@param b number
---@return Color
function Methods:setB(b) end

---@param g number
---@return Color
function Methods:setG(g) end

---@param r number
---@return Color
function Methods:setR(r) end

---@param alpha? boolean
---@return string
function Methods:toHex(alpha) end
