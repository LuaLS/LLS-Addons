---@meta

love.joystick = {}

---@param guid string
---@return string?
function love.joystick.getGamepadMappingString(guid) end

---@return number
function love.joystick.getJoystickCount() end

---@return love.Joystick[]
function love.joystick.getJoysticks() end

---@param mappings string
function love.joystick.loadGamepadMappings(mappings) end

---@param filename? string
---@return string
function love.joystick.saveGamepadMappings(filename) end

---@param guid string
---@param input love.GamepadAxis|love.GamepadButton
---@param kind love.JoystickInputType
---@param index number
---@param direction? love.JoystickHat
---@return boolean
function love.joystick.setGamepadMapping(guid, input, kind, index, direction) end

return love.joystick
