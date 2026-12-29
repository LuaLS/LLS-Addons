---@meta

---@class CUserCmd
local CUserCmd = {}

---@return number
function CUserCmd:CommandNumber() end

---@return number
function CUserCmd:TickCount() end

---@return boolean
function CUserCmd:IsForced() end

---@param key number
---@return boolean
function CUserCmd:KeyDown(key) end

function CUserCmd:ClearButtons() end

function CUserCmd:ClearMovement() end

---@return number
function CUserCmd:GetButtons() end

---@param buttons number
function CUserCmd:SetButtons(buttons) end

---@param key number
function CUserCmd:AddKey(key) end

---@param key number
function CUserCmd:RemoveKey(key) end

---@return number
function CUserCmd:GetImpulse() end

---@param impulse number
function CUserCmd:SetImpulse(impulse) end

---@return number
function CUserCmd:GetMouseX() end

---@param amount number
function CUserCmd:SetMouseX(amount) end

---@return number
function CUserCmd:GetMouseY() end

---@param amount number
function CUserCmd:SetMouseY(amount) end

---@return number
function CUserCmd:GetMouseWheel() end

---@param amount number
function CUserCmd:SetMouseWheel(amount) end

---@return Angle
function CUserCmd:GetViewAngles() end

---@param angles Angle
function CUserCmd:SetViewAngles(angles) end

---@return number
function CUserCmd:GetForwardMove() end

---@param speed number
function CUserCmd:SetForwardMove(speed) end

---@return number
function CUserCmd:GetSideMove() end

---@param speed number
function CUserCmd:SetSideMove(speed) end

---@return number
function CUserCmd:GetUpMove() end

---@param speed number
function CUserCmd:SetUpMove(speed) end

---@param weapon Weapon
function CUserCmd:SelectWeapon(weapon) end

---@class MoveData
local MoveData = {}
---@alias CMoveData MoveData

---@param key number
---@return boolean
function MoveData:KeyDown(key) end

---@param key number
---@return boolean
function MoveData:KeyPressed(key) end

---@param key number
---@return boolean
function MoveData:KeyReleased(key) end

---@param key number
---@return boolean
function MoveData:KeyWasDown(key) end

---@return number
function MoveData:GetButtons() end

---@param buttons number
function MoveData:SetButtons(buttons) end

---@return number
function MoveData:GetOldButtons() end

---@param buttons number
function MoveData:SetOldButtons(buttons) end

---@return number
function MoveData:GetImpulseCommand() end

---@param impulse number
function MoveData:SetImpulseCommand(impulse) end

---@return Angle
function MoveData:GetAngles() end

---@param angles Angle
function MoveData:SetAngles(angles) end

---@return Angle
function MoveData:GetMoveAngles() end

---@param angles Angle
function MoveData:SetMoveAngles(angles) end

---@return Vector
function MoveData:GetVelocity() end

---@param velocity Vector
function MoveData:SetVelocity(velocity) end

---@return Vector
function MoveData:GetOrigin() end

---@param origin Vector
function MoveData:SetOrigin(origin) end

---@return number
function MoveData:GetMaxSpeed() end

---@param speed number
function MoveData:SetMaxSpeed(speed) end

---@return number
function MoveData:GetMaxClientSpeed() end

---@param speed number
function MoveData:SetMaxClientSpeed(speed) end

---@return number
function MoveData:GetForwardSpeed() end

---@param speed number
function MoveData:SetForwardSpeed(speed) end

---@return number
function MoveData:GetSideSpeed() end

---@param speed number
function MoveData:SetSideSpeed(speed) end

---@return number
function MoveData:GetUpSpeed() end

---@param speed number
function MoveData:SetUpSpeed(speed) end

---@return Vector
function MoveData:GetConstraintCenter() end

---@param center Vector
function MoveData:SetConstraintCenter(center) end

---@return number
function MoveData:GetConstraintRadius() end

---@param radius number
function MoveData:SetConstraintRadius(radius) end

---@return number
function MoveData:GetConstraintSpeedScale() end

---@param scale number
function MoveData:SetConstraintSpeedScale(scale) end

---@return number
function MoveData:GetConstraintWidth() end

---@param width number
function MoveData:SetConstraintWidth(width) end

---@return Vector
function MoveData:GetFinalIdealVelocity() end

---@param velocity Vector
function MoveData:SetFinalIdealVelocity(velocity) end

---@return Vector
function MoveData:GetFinalJumpVelocity() end

---@param velocity Vector
function MoveData:SetFinalJumpVelocity(velocity) end

---@return number
function MoveData:GetFinalStepHeight() end

---@param height number
function MoveData:SetFinalStepHeight(height) end

---@return Angle
function MoveData:GetOldAngles() end

---@param angles Angle
function MoveData:SetOldAngles(angles) end
