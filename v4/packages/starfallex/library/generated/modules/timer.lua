---@meta

timer = {}

---@param name string
---@param delay number
---@param reps? number
---@param func? function
---@return boolean
function timer.adjust(name, delay, reps, func) end

---@param name string
---@param delay number
---@param reps number
---@param func fun()
function timer.create(name, delay, reps, func) end

---@return number
function timer.curtime() end

---@param name string
---@return boolean
function timer.exists(name) end

---@return number
function timer.frametime() end

---@return number
function timer.getTimersLeft() end

---@param name string
---@return boolean
function timer.pause(name) end

---@return number
function timer.realtime() end

---@param name string
function timer.remove(name) end

---@param name string
---@return number?
function timer.repsleft(name) end

---@param delay number
---@param func fun()
function timer.simple(delay, func) end

---@param name string
---@return boolean
function timer.start(name) end

---@param name string
---@return boolean
function timer.stop(name) end

---@return number
function timer.systime() end

---@param name string
---@return number?
function timer.timeleft(name) end

---@param name string
---@return boolean
function timer.toggle(name) end

---@param name string
---@return boolean
function timer.unpause(name) end
