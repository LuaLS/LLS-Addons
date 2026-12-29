---@meta

---@class love
---@field conf fun(config: love.Configuration)
---@field load fun(args: string[], unfiltered: string[])
---@field update fun(dt: number)
---@field draw fun()
---@field run fun(): fun(): (number|string)?
---@field quit fun(): boolean?
---@field errorhandler fun(message: string): function?
---@field lowmemory fun()
---@field threaderror fun(thread: love.Thread, message: string)
---@field focus fun(focused: boolean)
---@field visible fun(visible: boolean)
---@field resize fun(width: number, height: number)
---@field displayrotated fun(display: number, orientation: love.DisplayOrientation)
---@field directorydropped fun(path: string)
---@field filedropped fun(file: love.DroppedFile)
---@field keypressed fun(key: love.KeyConstant, scancode: love.Scancode, isrepeat: boolean)
---@field keyreleased fun(key: love.KeyConstant, scancode: love.Scancode)
---@field textedited fun(text: string, start: number, length: number)
---@field textinput fun(text: string)
---@field mousefocus fun(focused: boolean)
---@field mousemoved fun(x: number, y: number, dx: number, dy: number, istouch: boolean)
---@field mousepressed fun(x: number, y: number, button: number, istouch: boolean, presses: number)
---@field mousereleased fun(x: number, y: number, button: number, istouch: boolean, presses: number)
---@field wheelmoved fun(x: number, y: number)
---@field touchpressed fun(id: userdata, x: number, y: number, dx: number, dy: number, pressure: number)
---@field touchmoved fun(id: userdata, x: number, y: number, dx: number, dy: number, pressure: number)
---@field touchreleased fun(id: userdata, x: number, y: number, dx: number, dy: number, pressure: number)
---@field joystickadded fun(joystick: love.Joystick)
---@field joystickremoved fun(joystick: love.Joystick)
---@field joystickaxis fun(joystick: love.Joystick, axis: number, value: number)
---@field joystickhat fun(joystick: love.Joystick, hat: number, direction: love.JoystickHat)
---@field joystickpressed fun(joystick: love.Joystick, button: number)
---@field joystickreleased fun(joystick: love.Joystick, button: number)
---@field gamepadaxis fun(joystick: love.Joystick, axis: love.GamepadAxis, value: number)
---@field gamepadpressed fun(joystick: love.Joystick, button: love.GamepadButton)
---@field gamepadreleased fun(joystick: love.Joystick, button: love.GamepadButton)
---@field handlers { [string]: function }
love = {}

---@return number,number,number,string
function love.getVersion() end

---@return boolean
function love.hasDeprecationOutput() end

---@overload fun(major: number, minor: number, revision: number): boolean
---@param version string
---@return boolean
function love.isVersionCompatible(version) end

---@param enabled boolean
function love.setDeprecationOutput(enabled) end

return love
