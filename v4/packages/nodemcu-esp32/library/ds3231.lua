---@meta ds3231

---@class ds3231
---@field EVERYSECOND integer
---@field EVERYMINUTE integer
---@field SECOND integer
---@field MINUTE integer
---@field HOUR integer
---@field DAY integer
---@field DATE integer
---@field DISABLE integer
ds3231 = {}

---@param sda integer
---@param scl integer
function ds3231.init(sda, scl) end

---@return integer second
---@return integer minute
---@return integer hour
---@return integer day
---@return integer date
---@return integer month
---@return integer year
function ds3231.getTime() end

---@param second integer
---@param minute integer
---@param hour integer
---@param day integer
---@param date integer
---@param month integer
---@param year integer
---@param disableOscillator? integer
function ds3231.setTime(second, minute, hour, day, date, month, year, disableOscillator) end

---@param alarmId integer
---@param alarmType integer
---@param second integer
---@param minute integer
---@param hour integer
---@param date integer
function ds3231.setAlarm(alarmId, alarmType, second, minute, hour, date) end

function ds3231.reloadAlarms() end

---@param alarmId integer
function ds3231.enableAlarm(alarmId) end

---@param alarmId integer
function ds3231.disableAlarm(alarmId) end

---@return integer control
---@return integer status
function ds3231.getBytes() end

function ds3231.resetStopFlag() end

return ds3231
