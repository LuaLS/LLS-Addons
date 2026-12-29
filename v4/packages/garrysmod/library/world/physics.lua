---@meta

---@class PhysObj
local PhysObj = {}

---@return boolean
function PhysObj:IsValid() end

---@return Entity
function PhysObj:GetEntity() end

---@return number
function PhysObj:GetMass() end

---@param mass number
function PhysObj:SetMass(mass) end

---@return Vector
function PhysObj:GetMassCenter() end

---@return Vector
function PhysObj:GetInertia() end

---@param inertia Vector
function PhysObj:SetInertia(inertia) end

---@return Vector
function PhysObj:GetInvInertia() end

---@return number
function PhysObj:GetInvMass() end

---@return string
function PhysObj:GetMaterial() end

---@param material string
function PhysObj:SetMaterial(material) end

---@return number
function PhysObj:GetVolume() end

---@return number
function PhysObj:GetSurfaceArea() end

---@return number
function PhysObj:GetEnergy() end

---@return table[]?
function PhysObj:GetMesh() end

---@return table[][]?
function PhysObj:GetMeshConvexes() end

---@return Vector
---@return Vector
function PhysObj:GetAABB() end

---@return Vector
function PhysObj:GetPos() end

---@param position Vector
---@param teleport? boolean
function PhysObj:SetPos(position, teleport) end

---@return Angle
function PhysObj:GetAngles() end

---@param angles Angle
function PhysObj:SetAngles(angles) end

---@return Vector
function PhysObj:GetVelocity() end

---@param position Vector
---@return Vector
function PhysObj:GetVelocityAtPoint(position) end

---@param velocity Vector
function PhysObj:SetVelocity(velocity) end

---@param velocity Vector
function PhysObj:SetVelocityInstantaneous(velocity) end

---@param velocity Vector
function PhysObj:AddVelocity(velocity) end

---@return Vector
function PhysObj:GetAngleVelocity() end

---@param velocity Vector
function PhysObj:AddAngleVelocity(velocity) end

---@param velocity Vector
function PhysObj:SetAngleVelocity(velocity) end

---@param velocity Vector
function PhysObj:SetAngleVelocityInstantaneous(velocity) end

---@return number
---@return number
function PhysObj:GetDamping() end

---@param linear number
---@param angular number
function PhysObj:SetDamping(linear, angular) end

---@param ratio number
function PhysObj:SetBuoyancyRatio(ratio) end

---@param coefficient number
function PhysObj:SetDragCoefficient(coefficient) end

---@param coefficient number
function PhysObj:SetAngleDragCoefficient(coefficient) end

---@param enabled boolean
function PhysObj:EnableCollisions(enabled) end

---@param enabled boolean
function PhysObj:EnableDrag(enabled) end

---@param enabled boolean
function PhysObj:EnableGravity(enabled) end

---@param enabled boolean
function PhysObj:EnableMotion(enabled) end

---@return boolean
function PhysObj:IsCollisionEnabled() end

---@return boolean
function PhysObj:IsDragEnabled() end

---@return boolean
function PhysObj:IsGravityEnabled() end

---@return boolean
function PhysObj:IsMotionEnabled() end

---@return boolean
function PhysObj:IsMoveable() end

---@return boolean
function PhysObj:IsAsleep() end

---@return boolean
function PhysObj:IsPenetrating() end

---@return boolean
function PhysObj:IsStatic() end

function PhysObj:Sleep() end

function PhysObj:Wake() end

---@param force Vector
function PhysObj:ApplyForceCenter(force) end

---@param force Vector
---@param position Vector
function PhysObj:ApplyForceOffset(force, position) end

---@param torque Vector
function PhysObj:ApplyTorqueCenter(torque) end

---@param force Vector
---@param position Vector
---@return Vector
---@return Vector
function PhysObj:CalculateForceOffset(force, position) end

---@param impulse Vector
---@param position Vector
---@return Vector
---@return Vector
function PhysObj:CalculateVelocityOffset(impulse, position) end

---@param direction Vector
---@return number
function PhysObj:CalculateLinearDrag(direction) end

---@param direction Vector
---@return number
function PhysObj:CalculateAngularDrag(direction) end

---@param parameters table
function PhysObj:ComputeShadowControl(parameters) end

---@param position Vector
---@param angles Angle
---@param seconds number
function PhysObj:UpdateShadow(position, angles, seconds) end

---@param position Vector
---@return Vector
function PhysObj:LocalToWorld(position) end

---@param position Vector
---@return Vector
function PhysObj:WorldToLocal(position) end

---@param vector Vector
---@return Vector
function PhysObj:LocalToWorldVector(vector) end

---@param vector Vector
---@return Vector
function PhysObj:WorldToLocalVector(vector) end

---@return number
function PhysObj:GetGameFlags() end

---@param flag number
function PhysObj:AddGameFlag(flag) end

---@param flag number
function PhysObj:ClearGameFlag(flag) end

---@param flag number
---@return boolean
function PhysObj:HasGameFlag(flag) end

---@return table[]
function PhysObj:GetFrictionSnapshot() end

---@class PhysCollide
local PhysCollide = {}

---@return boolean
function PhysCollide:IsValid() end

function PhysCollide:Destroy() end

---@param origin Vector
---@param angles Angle
---@param startPosition Vector
---@param endPosition Vector
---@param mins Vector
---@param maxs Vector
---@return ...([Vector,Vector,number]|[nil,nil,nil])
function PhysCollide:TraceBox(origin, angles, startPosition, endPosition, mins, maxs) end

---@param mins Vector
---@param maxs Vector
---@return PhysCollide
function CreatePhysCollideBox(mins, maxs) end

---@param model string
---@return PhysCollide[]
function CreatePhysCollideProp(model) end

---@class DamageInfo
local Damage = {}
---@alias CTakeDamageInfo DamageInfo

---@return number
function Damage:GetAmmoType() end

---@param ammoType number
function Damage:SetAmmoType(ammoType) end

---@return Entity
function Damage:GetAttacker() end

---@param attacker Entity
function Damage:SetAttacker(attacker) end

---@return Entity
function Damage:GetInflictor() end

---@param inflictor Entity
function Damage:SetInflictor(inflictor) end

---@return number
function Damage:GetDamage() end

---@param damage number
function Damage:SetDamage(damage) end

---@param factor number
function Damage:ScaleDamage(factor) end

---@param amount number
function Damage:AddDamage(amount) end

---@param amount number
function Damage:SubtractDamage(amount) end

---@return number
function Damage:GetBaseDamage() end

---@param damage number
function Damage:SetBaseDamage(damage) end

---@return number
function Damage:GetMaxDamage() end

---@param damage number
function Damage:SetMaxDamage(damage) end

---@return number
function Damage:GetDamageBonus() end

---@param bonus number
function Damage:SetDamageBonus(bonus) end

---@return number
function Damage:GetDamageCustom() end

---@param custom number
function Damage:SetDamageCustom(custom) end

---@return Vector
function Damage:GetDamageForce() end

---@param force Vector
function Damage:SetDamageForce(force) end

---@return Vector
function Damage:GetDamagePosition() end

---@param position Vector
function Damage:SetDamagePosition(position) end

---@return Vector
function Damage:GetReportedPosition() end

---@param position Vector
function Damage:SetReportedPosition(position) end

---@return number
function Damage:GetDamageType() end

---@param damageType number
function Damage:SetDamageType(damageType) end

---@param damageType number
---@return boolean
function Damage:IsDamageType(damageType) end

---@return boolean
function Damage:IsBulletDamage() end

---@return boolean
function Damage:IsExplosionDamage() end

---@return boolean
function Damage:IsFallDamage() end

---@return DamageInfo
function DamageInfo() end

---@class PhysEnv
physenv = {}

---@return number
function physenv.GetAirDensity() end

---@param density number
function physenv.SetAirDensity(density) end

---@return Vector
function physenv.GetGravity() end

---@param gravity Vector
function physenv.SetGravity(gravity) end

---@return table
function physenv.GetPerformanceSettings() end

---@param settings table
function physenv.SetPerformanceSettings(settings) end

---@param data string
function physenv.AddSurfaceData(data) end
