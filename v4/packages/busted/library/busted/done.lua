---@meta busted.done

---@class(local) Completion
---@overload fun(token?: string)
---@field wait fun(self: Completion, ...: string)
---@field wait_ordered fun(self: Completion, ...: string)
---@field wait_unordered fun(self: Completion, ...: string)
---@field done fun(self: Completion, token?: string)
---@field tokenlist fun(self: Completion): string
---@field tokens string[]
---@field tokens_done string[]
---@field ordered boolean
---@field done_cb fun()

local done = {}

---@param callback fun()
---@return Completion
function done.new(callback) end

return done
