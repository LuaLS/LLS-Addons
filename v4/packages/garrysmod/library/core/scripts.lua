---@meta

---@class ScriptedEntity: Entity
---@field Base string
---@field Type string
---@field Author string
---@field Category string
---@field PrintName string
---@field Purpose string
---@field Instructions string
---@field Spawnable boolean
---@field AdminOnly boolean
---@field AutomaticFrameAdvance boolean
---@field RenderGroup number
---@field Initialize fun(self: ScriptedEntity)
---@field SetupDataTables fun(self: ScriptedEntity)
---@field Think fun(self: ScriptedEntity): boolean?
---@field Draw fun(self: ScriptedEntity, flags: number)
---@field DrawTranslucent fun(self: ScriptedEntity, flags: number)
---@field Use fun(self: ScriptedEntity, activator: Entity, caller: Entity, useType: number, value: number)
---@field OnTakeDamage fun(self: ScriptedEntity, damage: DamageInfo)
---@field OnRemove fun(self: ScriptedEntity, fullUpdate?: boolean)
---@field Touch fun(self: ScriptedEntity, other: Entity)
---@field StartTouch fun(self: ScriptedEntity, other: Entity)
---@field EndTouch fun(self: ScriptedEntity, other: Entity)
ENT = {}

---@class SWEPAttack
---@field ClipSize number
---@field DefaultClip number
---@field Automatic boolean
---@field Ammo string
---@field [string] any

---@class ScriptedWeapon: Weapon
---@field Base string
---@field PrintName string
---@field Author string
---@field Category string
---@field Purpose string
---@field Instructions string
---@field Spawnable boolean
---@field AdminOnly boolean
---@field UseHands boolean
---@field Slot number
---@field SlotPos number
---@field HoldType string
---@field ViewModel string
---@field ViewModelFOV number
---@field ViewModelFlip boolean
---@field WorldModel string
---@field Weight number
---@field DrawAmmo boolean
---@field DrawCrosshair boolean
---@field AutoSwitchTo boolean
---@field AutoSwitchFrom boolean
---@field Primary SWEPAttack
---@field Secondary SWEPAttack
---@field Initialize fun(self: ScriptedWeapon)
---@field SetupDataTables fun(self: ScriptedWeapon)
---@field Deploy fun(self: ScriptedWeapon): boolean?
---@field Holster fun(self: ScriptedWeapon, nextWeapon: Weapon): boolean?
---@field PrimaryAttack fun(self: ScriptedWeapon)
---@field SecondaryAttack fun(self: ScriptedWeapon)
---@field Reload fun(self: ScriptedWeapon)
---@field Think fun(self: ScriptedWeapon)
---@field DrawHUD fun(self: ScriptedWeapon)
---@field OnRemove fun(self: ScriptedWeapon)
SWEP = {}

---@class ScriptedEffect: Entity
---@field Init fun(self: ScriptedEffect, data: EffectData)
---@field Think fun(self: ScriptedEffect): boolean
---@field Render fun(self: ScriptedEffect)
EFFECT = {}

---@class Tool
---@field Category string
---@field Name string
---@field Mode string
---@field ClientConVar table<string, string|number>
---@field LeftClick fun(self: Tool, trace: TraceResult): boolean
---@field RightClick fun(self: Tool, trace: TraceResult): boolean
---@field Reload fun(self: Tool, trace: TraceResult): boolean
---@field BuildCPanel fun(panel: Panel)
TOOL = {}

---@return Player
function TOOL:GetOwner() end

---@return Weapon
function TOOL:GetWeapon() end

---@param name string
---@return string
function TOOL:GetClientInfo(name) end

---@param name string
---@param default? number
---@return number
function TOOL:GetClientNumber(name, default) end

---@param name string
---@return string
function TOOL:GetServerInfo(name) end

---@return number
function TOOL:GetStage() end

---@param stage number
function TOOL:SetStage(stage) end

---@return number
function TOOL:NumObjects() end

function TOOL:ClearObjects() end

---@param index number
---@return Entity
function TOOL:GetEnt(index) end

---@param index number
---@return Vector
function TOOL:GetPos(index) end

---@param index number
---@return Vector
function TOOL:GetLocalPos(index) end

---@param index number
---@return PhysObj
function TOOL:GetPhys(index) end

---@param index number
---@return number
function TOOL:GetBone(index) end

---@param index number
---@return Vector
function TOOL:GetNormal(index) end

---@param index number
---@param entity Entity
---@param position Vector
---@param physics PhysObj
---@param bone number
---@param normal Vector
function TOOL:SetObject(index, entity, position, physics, bone, normal) end

---@param model string
---@param position Vector
---@param angles Angle
function TOOL:StartGhostEntity(model, position, angles) end

function TOOL:ReleaseGhostEntity() end

function TOOL:UpdateGhostEntity() end
