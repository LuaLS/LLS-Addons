---@meta

local codec = {}

---@param emitter luvit.core.Emitter
---@return function
---@return function
function codec.wrapEmitter(emitter) end

---@param socket luvit.stream.Duplex
---@return function
---@return function
function codec.wrapStream(socket) end

---@param ... function
---@return function
function codec.chain(...) end

return codec
