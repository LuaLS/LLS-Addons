---@meta

---@param address number
---@param count? number
---@return number ...
function peek(address, count) end

---@param address number
---@param count? number
---@return number ...
function peek2(address, count) end

---@param address number
---@param count? number
---@return number ...
function peek4(address, count) end

---@param address number
---@param value number
---@param ... number
function poke(address, value, ...) end

---@param address number
---@param value number
---@param ... number
function poke2(address, value, ...) end

---@param address number
---@param value number
---@param ... number
function poke4(address, value, ...) end

---@param destination number
---@param source number
---@param length number
function memcpy(destination, source, length) end

---@param destination number
---@param value number
---@param length number
function memset(destination, value, length) end

---@overload fun()
---@param destination number
---@param source number
---@param length number
---@param filename? string
function reload(destination, source, length, filename) end

---@overload fun()
---@param destination number
---@param source number
---@param length number
---@param filename? string
function cstore(destination, source, length, filename) end
