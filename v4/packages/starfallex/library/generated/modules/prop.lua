---@meta

prop = {}

---@return boolean
function prop.canManipulateBones() end

---@return boolean
function prop.canSpawn() end

---@param pos Vector
---@param ang Angle
---@param model string
---@param frozen? boolean
---@return Entity
function prop.create(pos, ang, model, frozen) end

---@param pos Vector
---@param ang Angle
---@param class string
---@param model string
---@param frozen? boolean
---@return Entity
function prop.createComponent(pos, ang, class, model, frozen) end

---@param pos Vector
---@param ang Angle
---@param meshConvexes table
---@param frozen? boolean
---@return Entity
function prop.createCustom(pos, ang, meshConvexes, frozen) end

---@param model string
---@param frozen? boolean
---@return Entity
function prop.createRagdoll(model, frozen) end

---@param pos Vector
---@param ang Angle
---@param model string
---@param frozen? boolean
---@return Entity
function prop.createSeat(pos, ang, model, frozen) end

---@param pos Vector
---@param ang Angle
---@param class string
---@param frozen? boolean
---@param data? table
---@return Entity
function prop.createSent(pos, ang, class, frozen, data) end

---@return boolean
function prop.getPropClean() end

---@return boolean
function prop.getPropUndo() end

---@param categorized? boolean
---@return table
function prop.getSpawnableSents(categorized) end

---@return number
function prop.manipulateBonesLeft() end

---@return number
function prop.manipulateBonesRate() end

---@return number
function prop.propsLeft() end

---@param on boolean
function prop.setPropClean(on) end

---@param on boolean
function prop.setPropUndo(on) end

---@return number
function prop.spawnRate() end
