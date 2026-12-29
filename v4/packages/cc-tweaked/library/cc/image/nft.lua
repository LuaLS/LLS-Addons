---@meta

---@class ccTweaked.nft.Row
---@field text string
---@field foreground string
---@field background string

local M = {}

---@param text string
---@return ccTweaked.nft.Row[]
function M.parse(text) end

---@param path string
---@return ...([ccTweaked.nft.Row[]]|[nil,string])
function M.load(path) end

---@param image ccTweaked.nft.Row[]
---@param x integer
---@param y integer
---@param target? ccTweaked.term.Redirect
function M.draw(image, x, y, target) end

return M
