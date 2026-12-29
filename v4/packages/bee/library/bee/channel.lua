---@meta

---@class bee.channel.box
local box = {}

---@param ... any
function box:push(...) end
---@return boolean ok
---@return ... any
function box:pop() end

---@return lightuserdata
function box:fd() end

local m = {}

---@param name string
---@return bee.channel.box
function m.create(name) end
---@param name string
function m.destroy(name) end
---@param name string
---@return ...([bee.channel.box] | [nil, string])
function m.query(name) end

return m
