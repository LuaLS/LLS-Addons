---@meta

local codec = {}

---@return fun(item:table|string):string
function codec.encoder() end

---@return fun(data:string):(table|string|nil,string?)
function codec.decoder() end

return codec
