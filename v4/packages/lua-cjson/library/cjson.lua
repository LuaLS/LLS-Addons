---@meta cjson

---@alias cjson.switch boolean | 'on' | 'off'
---@alias cjson.value boolean | number | string | table | lightuserdata

---Configuration functions return the current settings. Omit an argument or pass nil to leave it unchanged.
---@class cjson.options
---@field _NAME string
---@field _VERSION string
---@field null lightuserdata JSON null, including a null at the root of a document.
---@field empty_array lightuserdata A value that encodes as an empty JSON array.
---@field array_mt table Metatable that forces array encoding using the table length.
---@field empty_array_mt table Use this metatable to preserve an empty array when encoding an empty table.
local options = {}

---Control conversion of excessively sparse arrays to objects. A ratio of zero disables the sparsity check.
---@param convert? cjson.switch
---@param ratio? integer
---@param safe? integer Maximum index exempt from the check.
---@return boolean convert
---@return integer ratio
---@return integer safe
function options.encode_sparse_array(convert, ratio, safe) end

---Limit the nesting depth of tables during encoding.
---@param depth? integer Minimum 1.
---@return integer
function options.encode_max_depth(depth) end

---Limit the nesting depth of arrays and objects during decoding.
---@param depth? integer Minimum 1.
---@return integer
function options.decode_max_depth(depth) end

---Set the number of significant digits used for floating-point output.
---@param digits? integer From 1 through 16.
---@return integer
function options.encode_number_precision(digits) end

---Keep the output buffer between calls to encode.
---@param enabled? cjson.switch
---@return boolean
function options.encode_keep_buffer(enabled) end

---Choose whether to reject non-finite numbers, emit them directly or replace them with JSON null.
---@param mode? cjson.switch | 'null'
---@return boolean | 'null'
function options.encode_invalid_numbers(mode) end

---Allow nonstandard number formats when parsing JSON.
---@param enabled? cjson.switch
---@return boolean
function options.decode_invalid_numbers(enabled) end

---Encode unmarked empty tables as objects when enabled and arrays otherwise.
---@param enabled? cjson.switch
---@return boolean
function options.encode_empty_table_as_object(enabled) end

---Give decoded arrays the array_mt metatable.
---@param enabled? cjson.switch
---@return boolean
function options.decode_array_with_array_mt(enabled) end

---Accept line and block comments wherever JSON permits whitespace.
---@param enabled? cjson.switch
---@return boolean
function options.decode_allow_comment(enabled) end

---Escape forward slashes in JSON strings.
---@param enabled? cjson.switch
---@return boolean
function options.encode_escape_forward_slash(enabled) end

---Skip values of unsupported types during encoding.
---@param enabled? cjson.switch
---@return boolean
function options.encode_skip_unsupported_value_types(enabled) end

---Set the indentation per level. An empty string selects compact output.
---@param indent? string
---@return string
function options.encode_indent(indent) end

---Sort object keys before writing them.
---@param enabled? cjson.switch
---@return boolean
function options.encode_sort_keys(enabled) end

---@class cjson: cjson.options
local cjson = {}

---Create an independent codec with default settings.
---@return cjson
function cjson.new() end

---Serialize a Lua value. Conversion errors raise an exception.
---@param value any
---@return string
function cjson.encode(value) end

---Parse one JSON value. Invalid input raises an exception.
---@param text string | number
---@return cjson.value
function cjson.decode(text) end

return cjson
