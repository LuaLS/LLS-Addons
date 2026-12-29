---@meta

---@alias luvit.repl { start: function, evaluateLine: function }

---@param stdin userdata
---@param stdout userdata
---@param greeting? string
---@return luvit.repl
local function create(stdin, stdout, greeting) end

return create
