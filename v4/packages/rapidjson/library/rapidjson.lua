---@meta

---@class rapidjson.Format
---@field pretty? boolean

---@class rapidjson.EncodeOptions: rapidjson.Format
---@field sort_keys? boolean
---@field max_depth? integer
---@field empty_table_as_array? boolean

---@class rapidjson.Document
local Document = {}

---@param text string
---@return ...([true]|[nil,string])
function Document:parse(text) end

---@param path string
---@return ...([true]|[nil,string])
function Document:parseFile(path) end

---@param pointer string
---@param default? any
---@return any
function Document:get(pointer, default) end

---@param pointer string
---@param value any
function Document:set(pointer, value) end

---@param options? rapidjson.Format
---@return string
function Document:stringify(options) end

---@param path string
---@param options? rapidjson.Format
function Document:save(path, options) end

---@class rapidjson.SchemaDocument

---@class rapidjson.SchemaValidator
local SchemaValidator = {}

---@param document rapidjson.Document
---@return ...([true]|[false,string])
function SchemaValidator:validate(document) end

---@class rapidjson
---@field _NAME 'rapidjson'
---@field _VERSION string
---@field null lightuserdata
local json = {}

---@param value? table
---@return table
function json.object(value) end

---@param value? table
---@return table
function json.array(value) end

---@overload fun(pointer: lightuserdata, length: integer): (any, string?)
---@param text string
---@return any,string?
function json.decode(text) end

---@param path string
---@return any,string?
function json.load(path) end

---@param value any
---@param options? rapidjson.EncodeOptions
---@return string
function json.encode(value, options) end

---@param value any
---@param path string
---@param options? rapidjson.EncodeOptions
function json.dump(value, path, options) end

---@overload fun(): rapidjson.Document
---@param source string|table
---@return rapidjson.Document
function json.Document(source) end

---@overload fun(): rapidjson.SchemaDocument
---@param source string|table|rapidjson.Document
---@return rapidjson.SchemaDocument
function json.SchemaDocument(source) end

---@param schema rapidjson.SchemaDocument
---@return rapidjson.SchemaValidator
function json.SchemaValidator(schema) end

return json
