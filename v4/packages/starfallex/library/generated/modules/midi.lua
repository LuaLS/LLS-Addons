---@meta

midi = {}

function midi.closeAllPorts() end

---@param port number
---@return string
function midi.closePort(port) end

---@param command number
---@return number
function midi.getChannel(command) end

---@param command number
---@return number
function midi.getCode(command) end

---@param command number
---@return string
function midi.getName(command) end

---@return table
function midi.getPorts() end

---@param port number
---@return boolean
function midi.isPortOpen(port) end

---@param port number
---@return string
function midi.openPort(port) end
