---@meta

joystick = {}

---@param enum number
---@param axis number
---@return number
function joystick.getAxis(enum, axis) end

---@param enum number
---@param button number
---@return number
function joystick.getButton(enum, button) end

---@param enum number
---@return string
function joystick.getName(enum) end

---@param enum number
---@param pov number
---@return number
function joystick.getPov(enum, pov) end

---@param enum number
---@return number
function joystick.numAxes(enum) end

---@param enum number
---@return number
function joystick.numButtons(enum) end

---@return number
function joystick.numJoysticks() end

---@param enum number
---@return number
function joystick.numPovs(enum) end
