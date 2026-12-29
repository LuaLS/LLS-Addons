---@meta

convar = {}

---@param name string
---@return boolean
function convar.exists(name) end

---@param name string
---@return boolean
function convar.getBool(name) end

---@param name string
---@return string
function convar.getDefault(name) end

---@param name string
---@return number
function convar.getFlags(name) end

---@param name string
---@return number
function convar.getFloat(name) end

---@param name string
---@return number
function convar.getInt(name) end

---@param name string
---@return number?
function convar.getMax(name) end

---@param name string
---@return number?
function convar.getMin(name) end

---@param name string
---@return string
function convar.getString(name) end

---@param name string
---@return string
function convar.getUserInfo(name) end

---@param name string
---@param flag number
---@return boolean
function convar.hasFlag(name, flag) end
