---@meta

---@class EffectData
local Effect = {}

---@alias CEffectData EffectData

---@return Angle
function Effect:GetAngles() end

---@param value Angle
function Effect:SetAngles(value) end

---@return number
function Effect:GetAttachment() end

---@param value number
function Effect:SetAttachment(value) end

---@return number
function Effect:GetColor() end

---@param value number
function Effect:SetColor(value) end

---@return number
function Effect:GetDamageType() end

---@param value number
function Effect:SetDamageType(value) end

---@return Entity
function Effect:GetEntity() end

---@param value Entity
function Effect:SetEntity(value) end

---@return number
function Effect:GetFlags() end

---@param value number
function Effect:SetFlags(value) end

---@return number
function Effect:GetHitBox() end

---@param value number
function Effect:SetHitBox(value) end

---@return number
function Effect:GetMagnitude() end

---@param value number
function Effect:SetMagnitude(value) end

---@return number
function Effect:GetMaterialIndex() end

---@param value number
function Effect:SetMaterialIndex(value) end

---@return Vector
function Effect:GetNormal() end

---@param value Vector
function Effect:SetNormal(value) end

---@return Vector
function Effect:GetOrigin() end

---@param value Vector
function Effect:SetOrigin(value) end

---@return number
function Effect:GetRadius() end

---@param value number
function Effect:SetRadius(value) end

---@return number
function Effect:GetScale() end

---@param value number
function Effect:SetScale(value) end

---@return Vector
function Effect:GetStart() end

---@param value Vector
function Effect:SetStart(value) end

---@return number
function Effect:GetSurfaceProp() end

---@param value number
function Effect:SetSurfaceProp(value) end

---@return EffectData
function EffectData() end

effects = {}

---@param name string
---@return table?
function effects.Get(name) end

---@return table
function effects.GetList() end

---@param definition table
---@param name string
function effects.Register(definition, name) end

---@param position Vector
---@param lifetime number
---@param startRadius number
---@param endRadius number
---@param width number
---@param amplitude number
---@param color Color
---@param options? table
function effects.BeamRingPoint(position, lifetime, startRadius, endRadius, width, amplitude, color, options) end

---@class CLuaEmitter
local CLuaEmitter = {}

---@return boolean
function CLuaEmitter:IsValid() end

---@param material string|IMaterial
---@param position Vector
---@return CLuaParticle?
function CLuaEmitter:Add(material, position) end

function CLuaEmitter:Finish() end

function CLuaEmitter:Draw() end

---@return number
function CLuaEmitter:GetNumActiveParticles() end

---@return Vector
function CLuaEmitter:GetPos() end

---@param position Vector
function CLuaEmitter:SetPos(position) end

---@param enabled boolean
function CLuaEmitter:SetNoDraw(enabled) end

---@param nearDistance number
---@param farDistance number
function CLuaEmitter:SetNearClip(nearDistance, farDistance) end

---@param index number
---@return CLuaParticle?
function CLuaEmitter:GetParticle(index) end

---@class CLuaParticle
local CLuaParticle = {}

---@return Vector
function CLuaParticle:GetPos() end

---@param position Vector
function CLuaParticle:SetPos(position) end

---@return Vector
function CLuaParticle:GetVelocity() end

---@param velocity Vector
function CLuaParticle:SetVelocity(velocity) end

---@return Angle
function CLuaParticle:GetAngles() end

---@param angles Angle
function CLuaParticle:SetAngles(angles) end

---@param velocity Angle
function CLuaParticle:SetAngleVelocity(velocity) end

---@return Vector
function CLuaParticle:GetGravity() end

---@param gravity Vector
function CLuaParticle:SetGravity(gravity) end

---@return number
function CLuaParticle:GetAirResistance() end

---@param resistance number
function CLuaParticle:SetAirResistance(resistance) end

---@return number
function CLuaParticle:GetBounce() end

---@param elasticity number
function CLuaParticle:SetBounce(elasticity) end

---@return number
---@return number
---@return number
function CLuaParticle:GetColor() end

---@param red number
---@param green number
---@param blue number
function CLuaParticle:SetColor(red, green, blue) end

---@return number
function CLuaParticle:GetDieTime() end

---@param duration number
function CLuaParticle:SetDieTime(duration) end

---@return number
function CLuaParticle:GetLifeTime() end

---@param elapsed number
function CLuaParticle:SetLifeTime(elapsed) end

---@return number
function CLuaParticle:GetRoll() end

---@param roll number
function CLuaParticle:SetRoll(roll) end

---@return number
function CLuaParticle:GetRollDelta() end

---@param speed number
function CLuaParticle:SetRollDelta(speed) end

---@return number
function CLuaParticle:GetStartAlpha() end

---@param alpha number
function CLuaParticle:SetStartAlpha(alpha) end

---@return number
function CLuaParticle:GetEndAlpha() end

---@param alpha number
function CLuaParticle:SetEndAlpha(alpha) end

---@return number
function CLuaParticle:GetStartSize() end

---@param size number
function CLuaParticle:SetStartSize(size) end

---@return number
function CLuaParticle:GetEndSize() end

---@param size number
function CLuaParticle:SetEndSize(size) end

---@return number
function CLuaParticle:GetStartLength() end

---@param length number
function CLuaParticle:SetStartLength(length) end

---@return number
function CLuaParticle:GetEndLength() end

---@param length number
function CLuaParticle:SetEndLength(length) end

---@return IMaterial
function CLuaParticle:GetMaterial() end

---@param material IMaterial
function CLuaParticle:SetMaterial(material) end

---@param enabled boolean
function CLuaParticle:SetCollide(enabled) end

---@param enabled boolean
function CLuaParticle:SetLighting(enabled) end

---@param time number
function CLuaParticle:SetNextThink(time) end

---@param callback fun(particle:CLuaParticle)
function CLuaParticle:SetThinkFunction(callback) end

---@param callback fun(particle:CLuaParticle,position:Vector,normal:Vector)
function CLuaParticle:SetCollideCallback(callback) end

---@class CNewParticleEffect
local CNewParticleEffect = {}

---@return boolean
function CNewParticleEffect:IsValid() end

---@return boolean
function CNewParticleEffect:IsEmitting() end

---@param index number
---@param position Vector
function CNewParticleEffect:SetControlPoint(index, position) end

---@param index number
---@param entity Entity
function CNewParticleEffect:SetControlPointEntity(index, entity) end

---@param index number
---@param direction Vector
function CNewParticleEffect:SetControlPointForwardVector(index, direction) end

---@param index number
---@param parent number
function CNewParticleEffect:SetControlPointParent(index, parent) end

---@param index number
---@return Vector
function CNewParticleEffect:GetControlPointPosition(index) end

function CNewParticleEffect:Restart() end

---@param infiniteOnly? boolean
---@param removeAll? boolean
---@param wakeOnStop? boolean
function CNewParticleEffect:StopEmission(infiniteOnly, removeAll, wakeOnStop) end

function CNewParticleEffect:StopEmissionAndDestroyImmediately() end

---@param enabled boolean
function CNewParticleEffect:SetShouldDraw(enabled) end

function CNewParticleEffect:Render() end

---@param position Vector
---@param use3D? boolean
---@return CLuaEmitter
function ParticleEmitter(position, use3D) end

---@param name string
---@param position Vector
---@param angles Angle
---@param parent? Entity
function ParticleEffect(name, position, angles, parent) end

---@param name string
---@param attachmentType number
---@param entity Entity
---@param attachmentId number
function ParticleEffectAttach(name, attachmentType, entity, attachmentId) end

---@param name string
function PrecacheParticleSystem(name) end

---@param parent Entity
---@param name string
---@param attachmentType number
---@param attachmentId? number
---@param offset? Vector
---@return CNewParticleEffect?
function CreateParticleSystem(parent, name, attachmentType, attachmentId, offset) end

---@param name string
---@param position Vector
---@param angles? Angle
---@return CNewParticleEffect?
function CreateParticleSystemNoEntity(name, position, angles) end
