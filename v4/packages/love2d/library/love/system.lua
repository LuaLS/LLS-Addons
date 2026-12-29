---@meta

love.system = {}

---@return string
function love.system.getClipboardText() end

---@return love.OperatingSystem
function love.system.getOS() end

---@return love.PowerState,number?,number?
function love.system.getPowerInfo() end

---@return number
function love.system.getProcessorCount() end

---@return boolean
function love.system.hasBackgroundMusic() end

---@param url string
---@return boolean
function love.system.openURL(url) end

---@param text string
function love.system.setClipboardText(text) end

---@param seconds? number
function love.system.vibrate(seconds) end

return love.system
