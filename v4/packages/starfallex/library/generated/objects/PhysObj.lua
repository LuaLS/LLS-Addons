---@meta

---@class PhysObj
local Methods = {}

---@param angvel Vector
function Methods:addAngleVelocity(angvel) end

---@param flags number
function Methods:addGameFlags(flags) end

---@param vel Vector
function Methods:addVelocity(vel) end

---@param force Vector
function Methods:applyForceCenter(force) end

---@param force Vector
---@param position Vector
function Methods:applyForceOffset(force, position) end

---@param torque Vector
function Methods:applyTorque(torque) end

---@param impulse Vector
---@param position Vector
---@return Vector, Vector
function Methods:calculateForceOffset(impulse, position) end

---@param impulse Vector
---@param position Vector
---@return Vector, Vector
function Methods:calculateVelocityOffset(impulse, position) end

---@param flags number
function Methods:clearGameFlags(flags) end

---@param drag boolean
function Methods:enableDrag(drag) end

---@param grav boolean
function Methods:enableGravity(grav) end

---@param move boolean
function Methods:enableMotion(move) end

---@return Vector, Vector
function Methods:getAABB() end

---@return Vector
function Methods:getAngleVelocity() end

---@return Angle
function Methods:getAngles() end

---@return number, number
function Methods:getDamping() end

---@return Entity
function Methods:getEntity() end

---@return table
function Methods:getFrictionSnapshot() end

---@return Vector
function Methods:getInertia() end

---@return Vector
function Methods:getLocalVelocity() end

---@return number
function Methods:getMass() end

---@return Vector
function Methods:getMassCenter() end

---@return string
function Methods:getMaterial() end

---@return VMatrix
function Methods:getMatrix() end

---@return table
function Methods:getMesh() end

---@return table
function Methods:getMeshConvexes() end

---@return Vector
function Methods:getPos() end

---@return number, number
function Methods:getStress() end

---@return number?
function Methods:getSurfaceArea() end

---@return Vector
function Methods:getVelocity() end

---@param vec Vector
---@return Vector
function Methods:getVelocityAtPoint(vec) end

---@return number?
function Methods:getVolume() end

---@param flags number
---@return boolean
function Methods:hasGameFlags(flags) end

---@return boolean
function Methods:isAsleep() end

---@return boolean
function Methods:isDragEnabled() end

---@return boolean
function Methods:isGravityEnabled() end

---@return boolean
function Methods:isMoveable() end

---@return boolean
function Methods:isValid() end

---@param vec Vector
---@return Vector
function Methods:localToWorld(vec) end

---@param vec Vector
---@return Vector
function Methods:localToWorldVector(vec) end

---@param coeff number
function Methods:setAngleDragCoefficient(coeff) end

---@param angvel Vector
function Methods:setAngleVelocity(angvel) end

---@param vel Vector
function Methods:setAngleVelocityInstantaneous(vel) end

---@param ang Angle
function Methods:setAngles(ang) end

---@param ratio number
function Methods:setBuoyancyRatio(ratio) end

---@param contents number
function Methods:setContents(contents) end

---@param linear number
---@param angular number
function Methods:setDamping(linear, angular) end

---@param coeff number
function Methods:setDragCoefficient(coeff) end

---@param inertia Vector
function Methods:setInertia(inertia) end

---@param mass number
function Methods:setMass(mass) end

---@param material string
function Methods:setMaterial(material) end

---@param pos Vector
function Methods:setPos(pos) end

---@param vel Vector
function Methods:setVelocity(vel) end

---@param vel Vector
function Methods:setVelocityInstantaneous(vel) end

function Methods:sleep() end

function Methods:wake() end

---@param vec Vector
---@return Vector
function Methods:worldToLocal(vec) end

---@param vec Vector
---@return Vector
function Methods:worldToLocalVector(vec) end
