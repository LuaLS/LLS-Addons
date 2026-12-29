---@meta

lovr.event = {}

function lovr.event.clear() end

---@return function
function lovr.event.poll() end

---@param name string
---@param ... any
function lovr.event.push(name, ...) end

---@param code? number
function lovr.event.quit(code) end

function lovr.event.restart() end
