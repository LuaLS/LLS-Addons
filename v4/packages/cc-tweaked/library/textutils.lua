---@meta

---@class ccTweaked.SerializeOptions
---@field compact? boolean
---@field allow_repetitions? boolean

---@class ccTweaked.JsonOptions
---@field nbt_style? boolean
---@field unicode_strings? boolean
---@field allow_repetitions? boolean

---@class ccTweaked.JsonReadOptions
---@field nbt_style? boolean
---@field parse_null? boolean
---@field parse_empty_array? boolean

textutils = {}

---@param text string|number
---@param rate? number
function textutils.slowWrite(text, rate) end

---@param text string|number
---@param rate? number
function textutils.slowPrint(text, rate) end

---@param time number
---@param twentyFourHour? boolean
---@return string
function textutils.formatTime(time, twentyFourHour) end

---@param text? string|number
---@param freeLines? integer
---@return integer
function textutils.pagedPrint(text, freeLines) end

---@param ... integer|table
function textutils.tabulate(...) end

---@param ... integer|table
function textutils.pagedTabulate(...) end

---@param text string
---@return string
function textutils.urlEncode(text) end

---@param prefix string
---@param environment? table
---@return string[]
function textutils.complete(prefix, environment) end

---@param value any
---@param options? ccTweaked.SerializeOptions
---@return string
function textutils.serialize(value, options) end

---@param text string
---@return any
function textutils.unserialize(text) end

---@param value any
---@param options? ccTweaked.JsonOptions|boolean
---@return string
function textutils.serializeJSON(value, options) end

---@param text string
---@param options? ccTweaked.JsonReadOptions
---@return any,string?
function textutils.unserializeJSON(text, options) end

---@param value any
---@param options? ccTweaked.SerializeOptions
---@return string
function textutils.serialise(value, options) end

---@param text string
---@return any
function textutils.unserialise(text) end

---@param value any
---@param options? ccTweaked.JsonOptions|boolean
---@return string
function textutils.serialiseJSON(value, options) end

---@param text string
---@param options? ccTweaked.JsonReadOptions
---@return any,string?
function textutils.unserialiseJSON(text, options) end

textutils.empty_json_array = {}
textutils.json_null = {}
