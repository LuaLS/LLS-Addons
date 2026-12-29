---@meta

---@class Weapon: Entity
local Weapon = {}

---@return number
function Weapon:Clip1() end

---@return number
function Weapon:Clip2() end

---@param amount number
function Weapon:SetClip1(amount) end

---@param amount number
function Weapon:SetClip2(amount) end

---@return number
function Weapon:GetMaxClip1() end

---@return number
function Weapon:GetMaxClip2() end

---@return number
function Weapon:GetPrimaryAmmoType() end

---@return number
function Weapon:GetSecondaryAmmoType() end

---@return number
function Weapon:Ammo1() end

---@return number
function Weapon:Ammo2() end

---@param amount number
function Weapon:TakePrimaryAmmo(amount) end

---@param amount number
function Weapon:TakeSecondaryAmmo(amount) end

---@return boolean
function Weapon:CanPrimaryAttack() end

---@return boolean
function Weapon:CanSecondaryAttack() end

---@return number
function Weapon:GetNextPrimaryFire() end

---@return number
function Weapon:GetNextSecondaryFire() end

---@param time number
function Weapon:SetNextPrimaryFire(time) end

---@param time number
function Weapon:SetNextSecondaryFire(time) end

---@return number
function Weapon:GetLastShootTime() end

---@param time? number
function Weapon:SetLastShootTime(time) end

---@return string
function Weapon:GetPrintName() end

---@return number
function Weapon:GetSlot() end

---@return number
function Weapon:GetSlotPos() end

---@return number
function Weapon:GetWeight() end

---@return string
function Weapon:GetHoldType() end

---@param kind string
function Weapon:SetHoldType(kind) end

---@param kind string
function Weapon:SetWeaponHoldType(kind) end

---@return string
function Weapon:GetWeaponViewModel() end

---@return string
function Weapon:GetWeaponWorldModel() end

---@return number
function Weapon:GetActivity() end

---@param activity number
---@return boolean
function Weapon:SendWeaponAnim(activity) end

---@param activity number
---@return boolean
function Weapon:DefaultReload(activity) end

---@return boolean
function Weapon:IsScripted() end

---@return boolean
function Weapon:IsCarriedByLocalPlayer() end

---@return number
function Weapon:GetDeploySpeed() end

---@param multiplier number
function Weapon:SetDeploySpeed(multiplier) end

---@return number
---@return number
---@return number
function Weapon:GetNPCBurstSettings() end

---@return number
---@return number
function Weapon:GetNPCRestTimes() end

---@param proficiency number
---@return number
function Weapon:GetNPCBulletSpread(proficiency) end

---@return boolean
function Weapon:AllowsAutoSwitchTo() end

---@return boolean
function Weapon:AllowsAutoSwitchFrom() end

---@class Vehicle: Entity
local Vehicle = {}

---@return Player
function Vehicle:GetDriver() end

---@param seat number
---@return Player
function Vehicle:GetPassenger(seat) end

---@return string
function Vehicle:GetVehicleClass() end

---@return table
function Vehicle:GetVehicleParams() end

---@return number
function Vehicle:GetSpeed() end

---@return number
function Vehicle:GetRPM() end

---@return number
function Vehicle:GetMaxSpeed() end

---@return number
function Vehicle:GetWheelCount() end

---@param index number
---@return PhysObj
function Vehicle:GetWheel(index) end

---@param index number
---@param friction number
function Vehicle:SetWheelFriction(index, friction) end

---@param index number
---@param length number
function Vehicle:SetSpringLength(index, length) end

---@return number
function Vehicle:GetSteering() end

---@param steering number
---@param time? number
function Vehicle:SetSteering(steering, time) end

---@param throttle number
function Vehicle:SetThrottle(throttle) end

---@param enabled boolean
function Vehicle:SetHandbrake(enabled) end

---@return boolean
function Vehicle:IsEngineStarted() end

---@param enabled boolean
function Vehicle:StartEngine(enabled) end

---@return boolean
function Vehicle:IsVehicleBodyInWater() end

---@return boolean
function Vehicle:IsCar() end

---@return boolean
function Vehicle:IsValidVehicle() end

---@return boolean
function Vehicle:GetThirdPersonMode() end

---@param enabled boolean
function Vehicle:SetThirdPersonMode(enabled) end

---@return number
function Vehicle:GetCameraDistance() end

---@param distance number
function Vehicle:SetCameraDistance(distance) end

weapons = {}

---@param className string
---@return table?
function weapons.Get(className) end

---@param className string
---@return table?
function weapons.GetStored(className) end

---@return table[]
function weapons.GetList() end

---@param definition table
---@param className string
function weapons.Register(definition, className) end

---@param className string
---@param baseClass string
---@return boolean
function weapons.IsBasedOn(className, baseClass) end

function weapons.OnLoaded() end

scripted_ents = {}

---@param className string
---@return table?
function scripted_ents.Get(className) end

---@param className string
---@return table?
function scripted_ents.GetStored(className) end

---@return table
function scripted_ents.GetList() end

---@return table[]
function scripted_ents.GetSpawnable() end

---@param className string
---@return string?
function scripted_ents.GetType(className) end

---@param className string
---@param member string
---@return any
function scripted_ents.GetMember(className, member) end

---@param definition table
---@param className string
function scripted_ents.Register(definition, className) end

---@param className string
---@param baseClass string
---@return boolean
function scripted_ents.IsBasedOn(className, baseClass) end

---@param alias string
---@param className string
function scripted_ents.Alias(alias, className) end

function scripted_ents.OnLoaded() end
