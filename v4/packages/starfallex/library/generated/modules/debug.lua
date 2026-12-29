---@meta

debug = {}

---@param funcOrStackLevel function|number
---@param fields? string
---@return table
function debug.getinfo(funcOrStackLevel, fields) end

---@param funcOrStackLevel function|number
---@param index number
---@return string
function debug.getlocal(funcOrStackLevel, index) end

---@param A? thread
---@param message? string
---@param stacklevel? number
---@return string
function debug.traceback(A, message, stacklevel) end
