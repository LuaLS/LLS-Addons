---@meta

---@param value string
---@param pattern string
---@param plain? boolean
---@return integer?
function string.lastof(value, pattern, plain) end

---@param value string
---@param delimiter string
---@param options? table
---@return string[]
function string.split(value, delimiter, options) end

---@param value string
---@param characters? string
---@return string
function string.trim(value, characters) end

---@param value string
---@param characters? string
---@return string
function string.ltrim(value, characters) end

---@param value string
---@param characters? string
---@return string
function string.rtrim(value, characters) end

---@param value string
---@param old string
---@param new string
---@param options? table
---@return string
---@return integer
function string.replace(value, old, new, options) end

---@param template string
---@param ... any
---@return string
function string.tryformat(template, ...) end

---@param template string
---@param ... any
---@return string
function string.vformat(template, ...) end

---@param pattern string
---@param brackets? boolean
---@return string
function string.ipattern(pattern, brackets) end

---@param value any
---@param options? table
---@return string?
---@return string?
function string.serialize(value, options) end

---@param value string
---@return any
---@return string?
function string.deserialize(value) end

---@param value string
---@param other string
---@param options? table
---@return integer
function string.levenshtein(value, other, options) end

---@param value string
---@return string
function string.encode(value) end

---@param value string
---@return string
function string.decode(value) end

---@param value string
---@param index? integer
---@return integer
function string.wcwidth(value, index) end

---@param value string
---@param index? integer
---@return integer
function string.wcswidth(value, index) end

---@param ... any
---@return table
function table.join(...) end

---@param ... any
---@return table
function table.shallow_join(...) end

---@param ... any
---@return table
function table.inherit(...) end

---@param value table
---@param ... any
---@return table
function table.join2(value, ...) end

---@param value table
---@param ... any
---@return table
function table.shallow_join2(value, ...) end

---@param value table
---@param ... any
---@return table
function table.inherit2(value, ...) end

---@param value table
---@param ... any
---@return table
function table.append(value, ...) end

---@param value table
---@param first integer
---@param second integer
function table.swap(value, first, second) end

---@param value table
---@param depth? integer
---@return table
function table.clone(value, depth) end

---@param value table
---@return table
function table.copy(value) end

---@param target table
---@param source table
function table.copy2(target, source) end

---@param value table
---@param first? integer
---@param last? integer
---@param step? integer
---@return table
function table.slice(value, first, last, step) end

---@param value any
---@return boolean
function table.is_array(value) end

---@param value any
---@return boolean
function table.is_dictionary(value) end

---@param value any
---@return boolean
function table.empty(value) end

---@param value table
---@param ... any
---@return boolean
function table.contains(value, ...) end

---@param iterator function
---@param state? any
---@param index? any
---@return table
---@return integer
function table.to_array(iterator, state, index) end

---@param value any
---@return table
function table.wrap(value) end

---@param value any
---@return any
function table.unwrap(value) end

---@param value any
---@return any
function table.wrap_lock(value) end

---@param value any
---@return any
function table.wrap_unlock(value) end

---@param value table
---@param barrier? function
---@return table
function table.unique(value, barrier) end

---@param value table
---@param barrier? function
---@return table
function table.reverse_unique(value, barrier) end

---@param value table
---@return table
---@return integer
function table.keys(value) end

---@param value table
---@return table
---@return integer
function table.values(value) end

---@param value table
---@param callback? function
---@return table
function table.orderkeys(value, callback) end

---@param value table
---@param callback? function
---@return function
---@return table
function table.orderpairs(value, callback) end

---@param value table
---@param mapper function
---@return table
function table.map(value, mapper) end

---@param value table
---@param mapper function
---@return table
function table.imap(value, mapper) end

---@param value table
---@return table
function table.reverse(value) end

---@param value table
---@param predicate function
---@return table
function table.remove_if(value, predicate) end

---@param value table
---@param item any
---@return table
function table.find(value, item) end

---@param value table
---@param predicate function
---@return table
function table.find_if(value, predicate) end

---@param value table
---@param item any
---@return any
function table.find_first(value, item) end

---@param value table
---@param predicate function
---@return any
function table.find_first_if(value, predicate) end

hash = {}

---@param key? string
---@return string
function hash.uuid(key) end

---@return string
function hash.uuid4() end

---@param fileOrData string|table
---@return string
function hash.sha1(fileOrData) end

---@param fileOrData string|table
---@return string
function hash.sha256(fileOrData) end

---@param fileOrData string|table
---@return string
function hash.md5(fileOrData) end

---@param fileOrData string|table
---@return string
function hash.xxhash32(fileOrData) end

---@param fileOrData string|table
---@return string
function hash.xxhash64(fileOrData) end

---@param fileOrData string|table
---@return string
function hash.xxhash128(fileOrData) end

---@param text string
---@return string
function hash.strhash32(text) end

---@param text string
---@return string
function hash.strhash64(text) end

---@param text string
---@return string
function hash.strhash128(text) end
