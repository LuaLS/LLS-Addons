---@meta

---@class Markup
local Methods = {}

---@param x number
---@param y number
---@param xAlign? number
---@param yAlign? number
---@param alpha? number
---@param contentAlign? number
function Methods:draw(x, y, xAlign, yAlign, alpha, contentAlign) end

---@return number
function Methods:getHeight() end

---@return number, number
function Methods:getSize() end

---@return number
function Methods:getWidth() end
