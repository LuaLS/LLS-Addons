---@meta

---@param path string
---@return boolean
function core.path_exists(path) end

---@param path string
---@return boolean
function core.mkdir(path) end

---@param path string
---@param recursive? boolean
---@return boolean
function core.rmdir(path, recursive) end

---@param source string
---@param destination string
---@return boolean
function core.cpdir(source, destination) end

---@param source string
---@param destination string
---@return boolean
function core.mvdir(source, destination) end

---@param path string
---@param directories? boolean
---@return string[]
function core.get_dir_list(path, directories) end

---@param path string
---@param content string
---@return boolean
function core.safe_file_write(path, content) end

---@param text string
---@param null? any
---@param returnError? boolean
---@return any,string?
function core.parse_json(text, null, returnError) end

---@param data any
---@param styled? boolean
---@return ...([string]|[nil,string])
function core.write_json(data, styled) end

---@param value any
---@return string
function core.serialize(value) end

---@param text string
---@param safe? boolean
---@return any,string?
function core.deserialize(text, safe) end

---@param data string
---@param method? 'deflate'|'zstd'
---@param ... any
---@return string
function core.compress(data, method, ...) end

---@param data string
---@param method? 'deflate'|'zstd'
---@param ... any
---@return string
function core.decompress(data, method, ...) end

---@param str string
---@return string
function core.encode_base64(str) end

---@param str string
---@return string?
function core.decode_base64(str) end

---@param width number
---@param height number
---@param data string|core.Color[]
---@param compression? number
---@return string
function core.encode_png(width, height, data, compression) end

---@param text string
---@return string
function core.urlencode(text) end

---@param data string
---@param raw? boolean
---@return string
function core.sha1(data, raw) end

---@param data string
---@param raw? boolean
---@return string
function core.sha256(data, raw) end
