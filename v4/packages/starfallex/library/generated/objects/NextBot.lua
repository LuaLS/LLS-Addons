---@meta

---@class NextBot: Entity
local Methods = {}

---@param id string
---@param func function
function Methods:addContactCallback(id, func) end

---@param id string
---@param func function
function Methods:addDeathCallback(id, func) end

---@param id string
---@param func function
function Methods:addIgniteCallback(id, func) end

---@param id string
---@param func function
function Methods:addInjuredCallback(id, func) end

---@param id string
---@param func function
function Methods:addLandCallback(id, func) end

---@param id string
---@param func function
function Methods:addLeaveGroundCallback(id, func) end

---@param id string
---@param func function
function Methods:addNavChangeCallback(id, func) end

---@param id string
---@param func function
function Methods:addRagdollCreationCallback(id, func) end

---@param id string
---@param func function
function Methods:addReachCallback(id, func) end

---@param pos Vector
function Methods:faceTowards(pos) end

---@return number
function Methods:getAcceleration() end

---@return Vector?
function Methods:getApproachPos() end

---@return boolean
function Methods:getAvoidAllowed() end

---@return boolean
function Methods:getClimbAllowed() end

---@return number
function Methods:getDeathDropHeight() end

---@return number
function Methods:getDeceleration() end

---@return Vector?
function Methods:getGotoPos() end

---@return number
function Methods:getGravity() end

---@return Vector
function Methods:getGroundMotionVector() end

---@return number
function Methods:getIdleAct() end

---@return boolean
function Methods:getJumpGapsAllowed() end

---@return number
function Methods:getJumpHeight() end

---@return number
function Methods:getMaxYawRate() end

---@return number
function Methods:getMoveSpeed() end

---@return number
function Methods:getRunAct() end

---@return number
function Methods:getStepHeight() end

---@return Vector
function Methods:getVelocity() end

---@param nav NavArea
---@return boolean
function Methods:isAreaTraversable(nav) end

---@return boolean
function Methods:isOnGround() end

---@param act? number
function Methods:jump(act) end

---@param landGoal Vector
---@param landForward Vector
function Methods:jumpAcrossGap(landGoal, landForward) end

---@param seq string
function Methods:playSequence(seq) end

---@param bool boolean
function Methods:ragdollOnDeath(bool) end

function Methods:remove() end

function Methods:removeApproachPos() end

---@param id string
function Methods:removeContactCallback(id) end

---@param id string
function Methods:removeDeathCallback(id) end

function Methods:removeGotoPos() end

---@param id string
function Methods:removeIgniteCallback(id) end

---@param id string
function Methods:removeInjuredCallback(id) end

---@param id string
function Methods:removeLandCallback(id) end

---@param id string
function Methods:removeLeaveGroundCallback(id) end

---@param id string
function Methods:removeNavChangeCallback(id) end

---@param id string
function Methods:removeRagdollCreationCallback(id) end

---@param id string
function Methods:removeReachCallback(id) end

---@param val number
function Methods:setAcceleration(val) end

---@param pos Vector
function Methods:setApproachPos(pos) end

---@param val boolean
function Methods:setAvoidAllowed(val) end

---@param val boolean
function Methods:setClimbAllowed(val) end

---@param val number
function Methods:setDeathDropHeight(val) end

---@param val number
function Methods:setDeceleration(val) end

---@param pos Vector
function Methods:setGotoPos(pos) end

---@param val number
function Methods:setGravity(val) end

---@param act number
function Methods:setIdleAct(act) end

---@param val boolean
function Methods:setJumpGapsAllowed(val) end

---@param val number
function Methods:setJumpHeight(val) end

---@param val number
function Methods:setMaxYawRate(val) end

---@param val number
function Methods:setMoveSpeed(val) end

---@param act number
function Methods:setRunAct(act) end

---@param val number
function Methods:setStepHeight(val) end

---@param vel Vector
function Methods:setVelocity(vel) end

---@param act number
function Methods:startActivity(act) end
