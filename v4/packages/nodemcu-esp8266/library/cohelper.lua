---@meta

--=== cohelper ===

---@class cohelper
local cohelper = {}

---Execute a function which is wrapped by a coroutine handler.
---@param func fun(yield: fun(count?: integer): integer, ...: any): ...any @Lua function to be executed as a coroutine.
---@param ... any @"list of 0 or more parameters used to initialise func.  \n the number and types must be matched to the funct declaration"
---@return boolean success
---@return ... any
function cohelper.exec(func, ...) end

return cohelper
