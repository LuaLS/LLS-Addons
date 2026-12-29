---@meta

---@class NPC: Entity
local NPC = {}

---@return NPC?
function NPC:GetEnemy() end

---@return Entity?
function NPC:GetTarget() end

---@param enemy Entity|nil
---@param newEnemy? boolean
function NPC:SetEnemy(enemy, newEnemy) end

---@param target Entity|nil
function NPC:SetTarget(target) end

---@param enemy? Entity
---@return Vector
function NPC:GetEnemyLastKnownPos(enemy) end

---@param enemy? Entity
---@return Vector
function NPC:GetEnemyLastSeenPos(enemy) end

---@param enemy Entity
---@param position Vector
function NPC:UpdateEnemyMemory(enemy, position) end

---@param enemy? Entity
function NPC:ClearEnemyMemory(enemy) end

---@return number
function NPC:GetNPCState() end

---@param state number
function NPC:SetNPCState(state) end

---@return number
function NPC:GetCurrentSchedule() end

---@param schedule number
function NPC:SetSchedule(schedule) end

function NPC:ClearSchedule() end

---@param schedule number
---@return boolean
function NPC:IsCurrentSchedule(schedule) end

---@param condition number
---@return boolean
function NPC:HasCondition(condition) end

---@param condition number
function NPC:SetCondition(condition) end

---@param condition number
function NPC:ClearCondition(condition) end

---@param position Vector
function NPC:SetLastPosition(position) end

---@return number
function NPC:GetMovementActivity() end

---@param activity number
function NPC:SetMovementActivity(activity) end

---@return number
function NPC:GetActivity() end

---@param activity number
function NPC:SetActivity(activity) end

---@return number
function NPC:GetHullType() end

---@param hull number
function NPC:SetHullType(hull) end

function NPC:SetHullSizeNormal() end

---@param flags number
function NPC:CapabilitiesAdd(flags) end

---@param flags number
function NPC:CapabilitiesRemove(flags) end

function NPC:CapabilitiesClear() end

---@return number
function NPC:CapabilitiesGet() end

---@return string
function NPC:GetSquad() end

---@param name string
function NPC:SetSquad(name) end

---@param relationship string
function NPC:AddRelationship(relationship) end

---@param target Entity
---@param disposition number
---@param priority number
function NPC:AddEntityRelationship(target, disposition, priority) end

---@param target Entity
---@return number
function NPC:Disposition(target) end

---@param className string
---@return Weapon
function NPC:Give(className) end

---@return Weapon
function NPC:GetActiveWeapon() end

---@param weapon? Weapon
function NPC:DropWeapon(weapon) end

---@return Vector
function NPC:GetShootPos() end

---@return Vector
function NPC:GetAimVector() end

---@return number
function NPC:GetCurrentWeaponProficiency() end

---@param proficiency number
function NPC:SetCurrentWeaponProficiency(proficiency) end

---@return boolean
function NPC:IsMoving() end

---@return boolean
function NPC:IsScripted() end

function NPC:StopMoving() end

---@param direction Vector|Angle
function NPC:SetArrivalDirection(direction) end

---@return number
function NPC:GetNavType() end

---@class NextBot: Entity
---@field loco CLuaLocomotion
local NextBot = {}

---@return number
function NextBot:GetActivity() end

---@param activity number
function NextBot:StartActivity(activity) end

function NextBot:BodyMoveXY() end

---@param target Entity|Vector
---@return number
function NextBot:GetRangeTo(target) end

---@param target Entity|Vector
---@return number
function NextBot:GetRangeSquaredTo(target) end

---@param target Entity
---@param fieldOfView? number
---@return boolean
function NextBot:IsAbleToSee(target, fieldOfView) end

---@return number
function NextBot:GetFOV() end

---@param degrees number
function NextBot:SetFOV(degrees) end

---@return number
function NextBot:GetMaxVisionRange() end

---@param range number
function NextBot:SetMaxVisionRange(range) end

---@return CNavArea
function NextBot:GetLastKnownArea() end

---@param position Vector
---@param options? table
---@return string
function NextBot:MoveToPos(position, options) end

---@param sequence string
---@param speed? number
---@return number
function NextBot:PlaySequenceAndWait(sequence, speed) end

---@param scene string
---@param delay? number
---@return number
function NextBot:PlayScene(scene, delay) end

---@param damage DamageInfo
function NextBot:BecomeRagdoll(damage) end

function NextBot:HandleStuck() end

---@class CLuaLocomotion
local CLuaLocomotion = {}

---@param position Vector
---@param weight number
function CLuaLocomotion:Approach(position, weight) end

---@param position Vector
function CLuaLocomotion:FaceTowards(position) end

---@return number
function CLuaLocomotion:GetAcceleration() end

---@param acceleration number
function CLuaLocomotion:SetAcceleration(acceleration) end

---@return number
function CLuaLocomotion:GetDeceleration() end

---@param deceleration number
function CLuaLocomotion:SetDeceleration(deceleration) end

---@return number
function CLuaLocomotion:GetDesiredSpeed() end

---@param speed number
function CLuaLocomotion:SetDesiredSpeed(speed) end

---@return number
function CLuaLocomotion:GetJumpHeight() end

---@param height number
function CLuaLocomotion:SetJumpHeight(height) end

---@return number
function CLuaLocomotion:GetStepHeight() end

---@param height number
function CLuaLocomotion:SetStepHeight(height) end

---@return number
function CLuaLocomotion:GetDeathDropHeight() end

---@param height number
function CLuaLocomotion:SetDeathDropHeight(height) end

---@return number
function CLuaLocomotion:GetMaxYawRate() end

---@param rate number
function CLuaLocomotion:SetMaxYawRate(rate) end

---@return number
function CLuaLocomotion:GetGravity() end

---@param gravity number
function CLuaLocomotion:SetGravity(gravity) end

---@return Vector
function CLuaLocomotion:GetVelocity() end

---@param velocity Vector
function CLuaLocomotion:SetVelocity(velocity) end

---@return Vector
function CLuaLocomotion:GetGroundNormal() end

---@return boolean
function CLuaLocomotion:IsOnGround() end

---@return boolean
function CLuaLocomotion:IsClimbingOrJumping() end

---@return boolean
function CLuaLocomotion:IsClimbingUpToLedge() end

---@param area CNavArea
---@return boolean
function CLuaLocomotion:IsAreaTraversable(area) end

---@return boolean
function CLuaLocomotion:IsStuck() end

function CLuaLocomotion:ClearStuck() end

function CLuaLocomotion:Jump() end

---@param landing Vector
---@param forward Vector
function CLuaLocomotion:JumpAcrossGap(landing, forward) end

---@class PathFollower
local PathFollower = {}

---@return boolean
function PathFollower:IsValid() end

function PathFollower:Invalidate() end

---@param bot NextBot
---@param target Vector
---@param costGenerator? function
---@return boolean
function PathFollower:Compute(bot, target, costGenerator) end

---@param bot NextBot
---@param target Entity
---@param costGenerator? function
function PathFollower:Chase(bot, target, costGenerator) end

---@param bot NextBot
function PathFollower:Update(bot) end

function PathFollower:Draw() end

---@return table?
function PathFollower:GetCurrentGoal() end

---@return table[]
function PathFollower:GetAllSegments() end

---@return number
function PathFollower:GetAge() end

---@return number
function PathFollower:GetLength() end

---@return Vector
function PathFollower:GetStart() end

---@return Vector
function PathFollower:GetEnd() end

---@param distance number
---@return Vector
function PathFollower:GetPositionOnPath(distance) end

---@param position Vector
---@return Vector
function PathFollower:GetClosestPosition(position) end

---@return number
function PathFollower:GetCursorPosition() end

---@return table
function PathFollower:GetCursorData() end

---@param distance number
function PathFollower:MoveCursor(distance) end

---@param distance number
function PathFollower:MoveCursorTo(distance) end

---@param position Vector
---@param seekType? number
---@param distance? number
function PathFollower:MoveCursorToClosestPosition(position, seekType, distance) end

---@param distance number
function PathFollower:SetGoalTolerance(distance) end

---@return number
function PathFollower:GetGoalTolerance() end

---@param distance number
function PathFollower:SetMinLookAheadDistance(distance) end

---@param kind string
---@return PathFollower
function Path(kind) end

ai = {}

---@param name string
---@return number
function ai.GetScheduleID(name) end

---@param name string
---@return number
function ai.GetTaskID(name) end

---@param squad string
---@return number
function ai.GetSquadMemberCount(squad) end

---@param squad string
---@return NPC[]
function ai.GetSquadMembers(squad) end

---@return boolean
function ai.Disabled() end

---@return boolean
function ai.IgnorePlayers() end
