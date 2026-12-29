---@meta

---@class Channel: Object
local Methods = {}

function Methods:clear() end

---@return number
function Methods:getCount() end

---@param id number
---@return boolean
function Methods:hasRead(id) end

---@return any, boolean
function Methods:peek() end

---@param wait? number|boolean
---@return any
function Methods:pop(wait) end

---@param message any
---@param wait? number|boolean
---@return number, boolean
function Methods:push(message, wait) end
