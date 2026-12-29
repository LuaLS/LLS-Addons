---@meta

love.mouse = {}

---@return love.Cursor?
function love.mouse.getCursor() end

---@return number,number
function love.mouse.getPosition() end

---@return boolean
function love.mouse.getRelativeMode() end

---@param kind love.CursorType
---@return love.Cursor
function love.mouse.getSystemCursor(kind) end

---@return number
function love.mouse.getX() end

---@return number
function love.mouse.getY() end

---@return boolean
function love.mouse.isCursorSupported() end

---@overload fun(buttons: number[]): boolean
---@param button number
---@param ... number
---@return boolean
function love.mouse.isDown(button, ...) end

---@return boolean
function love.mouse.isGrabbed() end

---@return boolean
function love.mouse.isVisible() end

---@param image string|love.FileData|love.ImageData
---@param hotx? number
---@param hoty? number
---@return love.Cursor
function love.mouse.newCursor(image, hotx, hoty) end

---@param cursor? love.Cursor
function love.mouse.setCursor(cursor) end

---@param grabbed boolean
function love.mouse.setGrabbed(grabbed) end

---@param x number
---@param y number
function love.mouse.setPosition(x, y) end

---@param enabled boolean
---@return boolean
function love.mouse.setRelativeMode(enabled) end

---@param visible boolean
function love.mouse.setVisible(visible) end

---@param x number
function love.mouse.setX(x) end

---@param y number
function love.mouse.setY(y) end

return love.mouse
