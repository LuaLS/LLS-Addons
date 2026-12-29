---@meta

input = {}

---@return boolean
function input.canLockControls() end

---@param enabled boolean
function input.enableCursor(enabled) end

---@param axis number
---@return number
function input.getAnalogValue(axis) end

---@return number, number
function input.getCursorPos() end

---@return boolean
function input.getCursorVisible() end

---@param key number
---@return string
function input.getKeyName(key) end

---@return boolean
function input.isControlDown() end

---@return boolean
function input.isControlLocked() end

---@return boolean
function input.isGameUIVisible() end

---@param key number
---@return boolean
function input.isKeyDown(key) end

---@param key number
---@return boolean
function input.isMouseDown(key) end

---@return boolean
function input.isShiftDown() end

---@param enabled boolean
function input.lockControls(enabled) end

---@param binding string
---@return number, string
function input.lookupBinding(binding) end

---@param key number
---@return string
function input.lookupKeyBinding(key) end

---@param x number
---@param y number
---@return Vector
function input.screenToVector(x, y) end

---@param weapon Weapon
function input.selectWeapon(weapon) end

---@param x number
---@param y number
function input.setCursorPos(x, y) end
