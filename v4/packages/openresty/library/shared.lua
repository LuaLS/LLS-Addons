---@meta _

---@alias ngx.shared.DICT.value string | number | boolean
---@alias ngx.shared.DICT.flags integer
---@alias ngx.shared.DICT.error 'exists' | 'not found' | 'no memory' | 'nil key' | 'empty key' | 'key too long' | 'bad value type' | 'attempt to add or replace nil values' | 'unsupported value type'
---@alias ngx.shared.DICT.key string | number

---A shared memory zone. Use nonempty keys of up to 65535 bytes.
---Store results assume valid keys and types. Invalid inputs may return nil and a message before storage.
---@class ngx.shared.DICT
local dict = {}

---Read a live entry. The second value holds flags or an error message.
---@param key ngx.shared.DICT.key
---@return ngx.shared.DICT.value?
---@return ngx.shared.DICT.flags | string | nil
function dict:get(key) end

---Also return expired entries and mark them stale.
---@param key ngx.shared.DICT.key
---@return ngx.shared.DICT.value?
---@return ngx.shared.DICT.flags | string | nil
---@return boolean?
function dict:get_stale(key) end

---Store a value or delete the key with nil.
---@param key ngx.shared.DICT.key
---@param value ngx.shared.DICT.value | nil
---@param exptime? number
---@param flags? ngx.shared.DICT.flags
---@return boolean success
---@return ngx.shared.DICT.error | nil err
---@return boolean forcible
function dict:set(key, value, exptime, flags) end

---Store without evicting live entries.
---@param key ngx.shared.DICT.key
---@param value ngx.shared.DICT.value | nil
---@param exptime? number
---@param flags? ngx.shared.DICT.flags
---@return boolean success
---@return ngx.shared.DICT.error | nil err
---@return boolean forcible
function dict:safe_set(key, value, exptime, flags) end

---Create a missing entry.
---@param key ngx.shared.DICT.key
---@param value ngx.shared.DICT.value
---@param exptime? number
---@param flags? ngx.shared.DICT.flags
---@return boolean success
---@return ngx.shared.DICT.error | nil err
---@return boolean forcible
function dict:add(key, value, exptime, flags) end

---Create without evicting live entries.
---@param key ngx.shared.DICT.key
---@param value ngx.shared.DICT.value
---@param exptime? number
---@param flags? ngx.shared.DICT.flags
---@return boolean success
---@return ngx.shared.DICT.error | nil err
---@return boolean forcible
function dict:safe_add(key, value, exptime, flags) end

---Update an existing entry.
---@param key ngx.shared.DICT.key
---@param value ngx.shared.DICT.value
---@param exptime? number
---@param flags? ngx.shared.DICT.flags
---@return boolean success
---@return ngx.shared.DICT.error | nil err
---@return boolean forcible
function dict:replace(key, value, exptime, flags) end

---@param key ngx.shared.DICT.key
---@return boolean success
---@return ngx.shared.DICT.error | nil err
---@return boolean forcible
function dict:delete(key) end

---Atomically add a number. Optional initialization also enables eviction reporting.
---@param key ngx.shared.DICT.key
---@param delta number
---@param init? number
---@param init_ttl? number
---@return number?
---@return string?
---@return boolean?
function dict:incr(key, delta, init, init_ttl) end

---@param key ngx.shared.DICT.key
---@param value string | number
---@return ...ngx.result<integer>
function dict:lpush(key, value) end

---@param key ngx.shared.DICT.key
---@param value string | number
---@return ...ngx.result<integer>
function dict:rpush(key, value) end

---@param key ngx.shared.DICT.key
---@return string | number | nil
---@return string?
function dict:lpop(key) end

---@param key ngx.shared.DICT.key
---@return string | number | nil
---@return string?
function dict:rpop(key) end

---@param key ngx.shared.DICT.key
---@return ...ngx.result<integer>
function dict:llen(key) end

---Read the remaining lifetime in seconds. Zero indicates no expiration.
---@param key ngx.shared.DICT.key
---@return ...ngx.result<number>
function dict:ttl(key) end

---@param key ngx.shared.DICT.key
---@param exptime number
---@return ...ngx.result<true>
function dict:expire(key, exptime) end

function dict:flush_all() end

---@param max_count? integer
---@return integer
function dict:flush_expired(max_count) end

---@param max_count? integer
---@return string[]
function dict:get_keys(max_count) end

---@return integer
function dict:capacity() end

---@return integer
function dict:free_space() end
