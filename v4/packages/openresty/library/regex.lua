---@meta _

---@alias ngx.re.context { pos?: integer }
---@alias ngx.re.captures { [string | integer]: string | false | string[] }
---@alias ngx.re.iterator fun(): (ngx.re.captures?, string?)
---@alias ngx.re.replacement string | fun(captures: ngx.re.captures): string
---@alias ngx.re.substitution [string, integer] | [nil, nil, string]

---@class ngx.re
local re = {}

---Index zero holds the complete match. A missing match returns nil without an error.
---@param subject string
---@param regex string
---@param options? string
---@param ctx? ngx.re.context
---@param res_table? table
---@return ngx.re.captures?
---@return string?
function re.match(subject, regex, options, ctx, res_table) end

---Return inclusive byte positions or two nil values and an error on failure.
---@param subject string
---@param regex string
---@param options? string
---@param ctx? ngx.re.context
---@param nth? integer
---@return integer?
---@return integer?
---@return string?
function re.find(subject, regex, options, ctx, nth) end

---@param subject string
---@param regex string
---@param options? string
---@return ...ngx.result<ngx.re.iterator>
function re.gmatch(subject, regex, options) end

---@param subject string
---@param regex string
---@param replace ngx.re.replacement
---@param options? string
---@return ...ngx.re.substitution
function re.sub(subject, regex, replace, options) end

---@param subject string
---@param regex string
---@param replace ngx.re.replacement
---@param options? string
---@return ...ngx.re.substitution
function re.gsub(subject, regex, replace, options) end
