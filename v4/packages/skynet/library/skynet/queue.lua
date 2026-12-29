---@meta skynet.queue

---@alias(local) CriticalSection fun<...P, ...R>(f: fun(...P): (...R), ...P): (...R)

---@return CriticalSection
local function queue() end

return queue
