---@meta

love.touch = {}

---@param id userdata
---@return number,number
function love.touch.getPosition(id) end

---@param id userdata
---@return number
function love.touch.getPressure(id) end

---@return userdata[]
function love.touch.getTouches() end

return love.touch
