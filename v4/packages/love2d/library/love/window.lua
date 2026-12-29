---@meta

love.window = {}

function love.window.close() end

---@overload fun(x: number, y: number): (number,number)
---@param value number
---@return number
function love.window.fromPixels(value) end

---@return number
function love.window.getDPIScale() end

---@param display? number
---@return number,number
function love.window.getDesktopDimensions(display) end

---@return number
function love.window.getDisplayCount() end

---@param display? number
---@return string
function love.window.getDisplayName(display) end

---@param display? number
---@return love.DisplayOrientation
function love.window.getDisplayOrientation(display) end

---@return boolean,love.FullscreenType
function love.window.getFullscreen() end

---@param display? number
---@return love.ScreenSize[]
function love.window.getFullscreenModes(display) end

---@return love.ImageData?
function love.window.getIcon() end

---@return number,number,love.WindowSettings
function love.window.getMode() end

---@return number
function love.window.getNativeDPIScale() end

---@return number,number,number
function love.window.getPosition() end

---@return number,number,number,number
function love.window.getSafeArea() end

---@return string
function love.window.getTitle() end

---@return number
function love.window.getVSync() end

---@return boolean
function love.window.hasFocus() end

---@return boolean
function love.window.hasMouseFocus() end

---@return boolean
function love.window.isDisplaySleepEnabled() end

---@return boolean
function love.window.isMaximized() end

---@return boolean
function love.window.isMinimized() end

---@return boolean
function love.window.isOpen() end

---@return boolean
function love.window.isVisible() end

function love.window.maximize() end

function love.window.minimize() end

---@param continuous? boolean
function love.window.requestAttention(continuous) end

function love.window.restore() end

---@param enabled boolean
function love.window.setDisplaySleepEnabled(enabled) end

---@param fullscreen boolean
---@param mode? love.FullscreenType
---@return boolean
function love.window.setFullscreen(fullscreen, mode) end

---@param icon love.ImageData
---@return boolean
function love.window.setIcon(icon) end

---@param width number
---@param height number
---@param flags? love.WindowSettings
---@return boolean
function love.window.setMode(width, height, flags) end

---@param x number
---@param y number
---@param display? number
function love.window.setPosition(x, y, display) end

---@param title string
function love.window.setTitle(title) end

---@param interval number|boolean
function love.window.setVSync(interval) end

---@overload fun(title: string, message: string, buttons: table, kind?: love.MessageBoxType, attach?: boolean): number
---@param title string
---@param message string
---@param kind? love.MessageBoxType
---@param attach? boolean
---@return boolean
function love.window.showMessageBox(title, message, kind, attach) end

---@overload fun(x: number, y: number): (number,number)
---@param value number
---@return number
function love.window.toPixels(value) end

---@param width number
---@param height number
---@param flags? love.WindowSettings
---@return boolean
function love.window.updateMode(width, height, flags) end

return love.window
