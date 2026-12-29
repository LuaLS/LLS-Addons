---@meta

---@alias ccTweaked.Side 'left'|'right'|'top'|'bottom'|'front'|'back'

redstone = {}

---@return ccTweaked.Side[]
function redstone.getSides() end

---@param side ccTweaked.Side
---@param value boolean
function redstone.setOutput(side, value) end

---@param side ccTweaked.Side
---@return boolean
function redstone.getOutput(side) end

---@param side ccTweaked.Side
---@return boolean
function redstone.getInput(side) end

---@param side ccTweaked.Side
---@param colors integer
function redstone.setBundledOutput(side, colors) end

---@param side ccTweaked.Side
---@return ccTweaked.colors.colorSet
function redstone.getBundledOutput(side) end

---@param side ccTweaked.Side
---@return ccTweaked.colors.colorSet
function redstone.getBundledInput(side) end

---@param side ccTweaked.Side
---@param colors integer
---@return boolean
function redstone.testBundledInput(side, colors) end

---@param side ccTweaked.Side
---@param strength integer
function redstone.setAnalogOutput(side, strength) end

---@param side ccTweaked.Side
---@return integer
function redstone.getAnalogOutput(side) end

---@param side ccTweaked.Side
---@return integer
function redstone.getAnalogInput(side) end

---@param side ccTweaked.Side
---@param strength integer
function redstone.setAnalogueOutput(side, strength) end

---@param side ccTweaked.Side
---@return integer
function redstone.getAnalogueOutput(side) end

---@param side ccTweaked.Side
---@return integer
function redstone.getAnalogueInput(side) end

rs = redstone
