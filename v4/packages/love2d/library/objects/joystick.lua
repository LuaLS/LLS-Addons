---@meta

---@class love.Joystick: love.Object
local Joystick = {}

---@return number ...
function Joystick:getAxes() end

---@param axis number
---@return number
function Joystick:getAxis(axis) end

---@return number
function Joystick:getAxisCount() end

---@return number
function Joystick:getButtonCount() end

---@return number?
function Joystick:getConnectedIndex() end

---@return number,number,number
function Joystick:getDeviceInfo() end

---@return string
function Joystick:getGUID() end

---@param axis love.GamepadAxis
---@return number
function Joystick:getGamepadAxis(axis) end

---@param input love.GamepadAxis|love.GamepadButton
---@return love.JoystickInputType?,number?,love.JoystickHat?
function Joystick:getGamepadMapping(input) end

---@return string?
function Joystick:getGamepadMappingString() end

---@param hat number
---@return love.JoystickHat
function Joystick:getHat(hat) end

---@return number
function Joystick:getHatCount() end

---@return number,number?
function Joystick:getID() end

---@return string
function Joystick:getName() end

---@return number,number
function Joystick:getVibration() end

---@return boolean
function Joystick:isConnected() end

---@overload fun(self: love.Joystick, buttons: number[]): boolean
---@param button number
---@param ... number
---@return boolean
function Joystick:isDown(button, ...) end

---@return boolean
function Joystick:isGamepad() end

---@overload fun(self: love.Joystick, buttons: love.GamepadButton[]): boolean
---@param button love.GamepadButton
---@param ... love.GamepadButton
---@return boolean
function Joystick:isGamepadDown(button, ...) end

---@return boolean
function Joystick:isVibrationSupported() end

---@param left? number
---@param right? number
---@param duration? number
---@return boolean
function Joystick:setVibration(left, right, duration) end
