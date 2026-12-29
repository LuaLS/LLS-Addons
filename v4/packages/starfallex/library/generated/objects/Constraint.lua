---@meta

---@class Constraint
local Methods = {}

---@param allowDupe? boolean
function Methods:doNotDuplicate(allowDupe) end

---@return boolean
function Methods:isConstraint() end

---@return boolean
function Methods:isValid() end

function Methods:remove() end
