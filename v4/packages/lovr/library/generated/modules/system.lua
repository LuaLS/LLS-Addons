---@meta

lovr.system = {}

---@return string|nil
function lovr.system.getClipboardText() end

---@return number
function lovr.system.getCoreCount() end

---@return MouseMode
function lovr.system.getMouseMode() end

---@return number, number
function lovr.system.getMousePosition() end

---@return number
function lovr.system.getMouseX() end

---@return number
function lovr.system.getMouseY() end

---@return string
function lovr.system.getOS() end

---@return number
function lovr.system.getWindowDensity() end

---@return number, number
function lovr.system.getWindowDimensions() end

---@return number
function lovr.system.getWindowHeight() end

---@return number
function lovr.system.getWindowWidth() end

---@return boolean
function lovr.system.hasKeyRepeat() end

---@param ... KeyCode
---@return boolean
function lovr.system.isKeyDown(...) end

---@param button number
---@return boolean
function lovr.system.isMouseDown(button) end

---@return boolean
function lovr.system.isWindowFocused() end

---@return boolean
function lovr.system.isWindowFullscreen() end

---@return boolean
function lovr.system.isWindowOpen() end

---@return boolean
function lovr.system.isWindowVisible() end

function lovr.system.openConsole() end

---@param options Lovr.System.OpenWindow.Options
function lovr.system.openWindow(options) end

---@param timeout? number
function lovr.system.pollEvents(timeout) end

---@param permission Permission
function lovr.system.requestPermission(permission) end

---@param text string
function lovr.system.setClipboardText(text) end

---@param enable boolean
function lovr.system.setKeyRepeat(enable) end

---@param mode MouseMode
function lovr.system.setMouseMode(mode) end

---@param fullscreen boolean
function lovr.system.setWindowFullscreen(fullscreen) end

---@param ... KeyCode
---@return boolean
function lovr.system.wasKeyPressed(...) end

---@param ... KeyCode
---@return boolean
function lovr.system.wasKeyReleased(...) end

---@param button number
---@return boolean
function lovr.system.wasMousePressed(button) end

---@param button number
---@return boolean
function lovr.system.wasMouseReleased(button) end
