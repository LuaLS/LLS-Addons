---@meta

xinput = {}

---@param id number
---@return number|boolean, string?
function xinput.getBatteryLevel(id) end

---@param id number
---@param button number
---@return boolean
function xinput.getButton(id, button) end

---@return table
function xinput.getControllers() end

---@param id number
---@return table
function xinput.getState(id) end

---@param id number
---@param stick number
---@return number, number
function xinput.getStick(id, stick) end

---@param id number
---@param trigger number
---@return number
function xinput.getTrigger(id, trigger) end

---@param id number
---@param softPercent number
---@param hardPercent number
function xinput.setRumble(id, softPercent, hardPercent) end
