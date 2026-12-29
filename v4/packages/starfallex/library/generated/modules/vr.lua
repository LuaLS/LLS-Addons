---@meta

vr = {}

---@return Vector
function vr.getEyePos() end

---@param target Player
---@return Angle
function vr.getHMDAng(target) end

---@return Vector
function vr.getHMDAngularVelocity() end

---@param target Player
---@return Vector
function vr.getHMDPos(target) end

---@param target Player
---@return Vector, Angle
function vr.getHMDPose(target) end

---@return Vector, Vector
function vr.getHMDVelocities() end

---@return Vector
function vr.getHMDVelocity() end

---@param actionname string
---@return boolean|Vector|number
function vr.getInput(actionname) end

---@return Vector
function vr.getLeftEyePos() end

---@param target Player
---@return Angle
function vr.getLeftHandAng(target) end

---@return Vector
function vr.getLeftHandAngularVelocity() end

---@param target Player
---@return Vector
function vr.getLeftHandPos(target) end

---@param target Player
---@return Vector, Angle
function vr.getLeftHandPose(target) end

---@return Vector, Vector
function vr.getLeftHandVelocities() end

---@return Vector
function vr.getLeftHandVelocity() end

---@return Vector, Angle
function vr.getOrigin() end

---@return Angle
function vr.getOriginAng() end

---@return Vector
function vr.getOriginPos() end

---@return Vector
function vr.getRightEyePos() end

---@param target Player
---@return Angle
function vr.getRightHandAng(target) end

---@return Vector
function vr.getRightHandAngularVelocity() end

---@param target Player
---@return Vector
function vr.getRightHandPos(target) end

---@param target Player
---@return Vector, Angle
function vr.getRightHandPose(target) end

---@return Vector, Vector
function vr.getRightHandVelocities() end

---@return Vector
function vr.getRightHandVelocity() end

---@param target Player
---@return boolean
function vr.isPlayerInVR(target) end

---@param target Player
---@return boolean
function vr.usingEmptyHands(target) end
