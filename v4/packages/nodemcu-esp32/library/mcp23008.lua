---@meta mcp23008

---@class mcp23008
---@field INPUT integer
---@field OUTPUT integer
---@field HIGH integer
---@field LOW integer
---@field ENABLE integer
---@field DISABLE integer
mcp23008 = {}

---@param address integer
---@param pinSDA integer
---@param pinSCL integer
---@param speed integer
function mcp23008.begin(address, pinSDA, pinSCL, speed) end

---@param dataByte integer
function mcp23008.writeGPIO(dataByte) end

---@param dataByte integer
function mcp23008.writeIODIR(dataByte) end

---@param dataByte integer
function mcp23008.writeGPPU(dataByte) end

---@return integer
function mcp23008.readGPIO() end

---@return integer
function mcp23008.readIODIR() end

---@return integer
function mcp23008.readGPPU() end

return mcp23008
