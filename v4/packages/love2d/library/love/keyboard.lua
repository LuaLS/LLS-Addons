---@meta

love.keyboard = {}

---@param scancode love.Scancode
---@return love.KeyConstant
function love.keyboard.getKeyFromScancode(scancode) end

---@param key love.KeyConstant
---@return love.Scancode
function love.keyboard.getScancodeFromKey(key) end

---@return boolean
function love.keyboard.hasKeyRepeat() end

---@return boolean
function love.keyboard.hasScreenKeyboard() end

---@return boolean
function love.keyboard.hasTextInput() end

---@overload fun(keys: love.KeyConstant[]): boolean
---@param key love.KeyConstant
---@param ... love.KeyConstant
---@return boolean
function love.keyboard.isDown(key, ...) end

---@overload fun(scancodes: love.Scancode[]): boolean
---@param key love.Scancode
---@param ... love.Scancode
---@return boolean
function love.keyboard.isScancodeDown(key, ...) end

---@param enabled boolean
function love.keyboard.setKeyRepeat(enabled) end

---@overload fun(enabled: boolean, x: number, y: number, width: number, height: number)
---@param enabled boolean
function love.keyboard.setTextInput(enabled) end

return love.keyboard
