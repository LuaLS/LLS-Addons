---@meta

---@class luvit.core.Object
---@field meta table
local Object = {}

---@return self
function Object:create() end

---@param ... any
---@return self
function Object:new(...) end

---@return self
function Object:extend() end

---@class luvit.core.Emitter: luvit.core.Object
local Emitter = {}

---@param name string
---@param callback function
---@return self
function Emitter:on(name, callback) end

---@param name string
---@param callback function
---@return self
function Emitter:once(name, callback) end

---@param name string
---@return integer
function Emitter:listenerCount(name) end

---@param name string
---@param ... any
---@return self?
function Emitter:emit(name, ...) end

---@param name string
---@param callback function
---@return integer?
function Emitter:removeListener(name, callback) end

---@param name? string
function Emitter:removeAllListeners(name) end

---@param name string
---@return function[]
function Emitter:listeners(name) end

---@param name string
function Emitter:wrap(name) end

---@param eventName string
---@param target luvit.core.Emitter
---@return luvit.core.Emitter
function Emitter:propagate(eventName, target) end

---@class luvit.core.Error: luvit.core.Object
---@field message string
---@field code number?
local Error = {}

---@param message string
---@return luvit.core.Error
function Error:new(message) end

local core = { Object = Object, Emitter = Emitter, Error = Error }

---@param object any
---@param class table
---@return boolean
function core.instanceof(object, class) end

return core
