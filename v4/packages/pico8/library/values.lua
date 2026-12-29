---@meta

---@param x number
---@param y number
---@return number
function max(x, y) end

---@param x number
---@param y number
---@return number
function min(x, y) end

---@param x number
---@param y number
---@param z number
---@return number
function mid(x, y, z) end

---@param x number
---@return number
function flr(x) end

---@param x number
---@return number
function ceil(x) end

---@param turns number
---@return number
function sin(turns) end

---@param turns number
---@return number
function cos(turns) end

---@param dx number
---@param dy number
---@return number
function atan2(dx, dy) end

---@param x number
---@return number
function sqrt(x) end

---@param x number
---@return number
function abs(x) end

---@param x number
---@return number
function sgn(x) end

---@overload fun<T>(choices: T[]): T?
---@param limit? number
---@return number
function rnd(limit) end

---@param seed number
function srand(seed) end

---@param x number
---@param y number
---@return number
function band(x, y) end

---@param x number
---@param y number
---@return number
function bor(x, y) end

---@param x number
---@param y number
---@return number
function bxor(x, y) end

---@param x number
---@return number
function bnot(x) end

---@param value number
---@param bits number
---@return number
function shl(value, bits) end

---@param value number
---@param bits number
---@return number
function shr(value, bits) end

---@param value number
---@param bits number
---@return number
function lshr(value, bits) end

---@param value number
---@param bits number
---@return number
function rotl(value, bits) end

---@param value number
---@param bits number
---@return number
function rotr(value, bits) end

---@param value? any
---@param flags? number|boolean
---@return string
function tostr(value, flags) end

---@param value string|number|boolean
---@param flags? number|boolean
---@return number?
function tonum(value, flags) end

---@param ... number
---@return string
function chr(...) end

---@param text string
---@param index? number
---@param count? number
---@return number ...
function ord(text, index, count) end

---@param text string
---@param first number
---@param last? number|true
---@return string
function sub(text, first, last) end

---@overload fun(text: string, delimiter: string|number|nil, convert: false): string[]
---@param text string
---@param delimiter? string|number
---@param convert? boolean
---@return (string|number)[]
function split(text, delimiter, convert) end
