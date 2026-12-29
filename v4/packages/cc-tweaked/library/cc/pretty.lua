---@meta

---@class ccTweaked.pretty.Doc
---@operator concat(ccTweaked.pretty.Doc): ccTweaked.pretty.Doc
local Doc = {}

---@class ccTweaked.pretty.Options
---@field function_source? boolean
---@field function_args? boolean

local M = {}

---@type ccTweaked.pretty.Doc
M.empty = nil

---@type ccTweaked.pretty.Doc
M.space = nil

---@type ccTweaked.pretty.Doc
M.line = nil

---@type ccTweaked.pretty.Doc
M.space_line = nil

---@param value string
---@param color? integer
---@return ccTweaked.pretty.Doc
function M.text(value, color) end

---@param ... ccTweaked.pretty.Doc|string
---@return ccTweaked.pretty.Doc
function M.concat(...) end

---@param depth integer
---@param doc ccTweaked.pretty.Doc
---@return ccTweaked.pretty.Doc
function M.nest(depth, doc) end

---@param doc ccTweaked.pretty.Doc
---@return ccTweaked.pretty.Doc
function M.group(doc) end

---@param doc ccTweaked.pretty.Doc
---@param ribbon? number
function M.write(doc, ribbon) end

---@param doc ccTweaked.pretty.Doc
---@param ribbon? number
function M.print(doc, ribbon) end

---@param doc ccTweaked.pretty.Doc
---@param width? integer
---@param ribbon? number
---@return string
function M.render(doc, width, ribbon) end

---@param value any
---@param options? ccTweaked.pretty.Options
---@return ccTweaked.pretty.Doc
function M.pretty(value, options) end

---@param value any
---@param options? ccTweaked.pretty.Options
---@param ribbon? number
function M.pretty_print(value, options, ribbon) end

return M
