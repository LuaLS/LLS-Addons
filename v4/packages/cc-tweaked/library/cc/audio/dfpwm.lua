---@meta

local M = {}

---@return fun(samples:number[]):string
function M.make_encoder() end

---@return fun(input:string):number[]
function M.make_decoder() end

---@param samples number[]
---@return string
function M.encode(samples) end

---@param input string
---@return number[]
function M.decode(input) end

return M
