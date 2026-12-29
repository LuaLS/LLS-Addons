---@meta

---@class luvit.url.Parsed
---@field href string
---@field protocol? string
---@field host? string
---@field hostname? string
---@field port? string
---@field path? string
---@field pathname? string
---@field search? string
---@field query? string|table
---@field auth? string
---@field hash? string
local Parsed = {}

local url = {}

---@param source string
---@param parseQueryString? boolean
---@return luvit.url.Parsed
function url.parse(source, parseQueryString) end

---@param parsed table
---@return string
function url.format(parsed) end

---@param source string
---@param relative string
---@return string
function url.resolve(source, relative) end

---@param source string
---@param relative string
---@return luvit.url.Parsed
function url.resolveObject(source, relative) end

return url
