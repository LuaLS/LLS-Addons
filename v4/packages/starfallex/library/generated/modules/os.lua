---@meta

os = {}

---@return number
function os.clock() end

---@overload fun(format:'*t'|'!*t', time?:number): table
---@param format? string
---@param time? number
---@return string
function os.date(format, time) end

---@param timeA number
---@param timeB number
---@return number
function os.difftime(timeA, timeB) end

---@return boolean
function os.isLinux() end

---@return boolean
function os.isOSX() end

---@return boolean
function os.isWindows() end

---@param dateData? table
---@return number
function os.time(dateData) end
