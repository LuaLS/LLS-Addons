---@meta

love.event = {}

function love.event.clear() end

---@return fun():(string?,...any)
function love.event.poll() end

function love.event.pump() end

---@param name string
---@param ... any
---@return boolean
function love.event.push(name, ...) end

---@param code? number|'restart'
---@return boolean
function love.event.quit(code) end

---@return string,...any
function love.event.wait() end

return love.event
