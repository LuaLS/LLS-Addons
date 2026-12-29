---@meta

---@class Entity
local Entity = {}
---@return boolean
function Entity:IsValid() end
---@return boolean
function Entity:IsPlayer() end
---@return boolean
function Entity:IsNPC() end
---@return boolean
function Entity:IsNextBot() end
---@return boolean
function Entity:IsVehicle() end
---@return boolean
function Entity:IsWeapon() end
---@return boolean
function Entity:IsWorld() end
---@return boolean
function Entity:IsRagdoll() end
---@return boolean
function Entity:IsDormant() end
---@return boolean
function Entity:IsOnGround() end
---@return boolean
function Entity:OnGround() end
---@return boolean
function Entity:IsSolid() end
---@return boolean
function Entity:IsMarkedForDeletion() end
---@return boolean
function Entity:CreatedByMap() end
---@return number
function Entity:MapCreationID() end
---@return number
function Entity:EntIndex() end
---@return number
function Entity:GetCreationID() end
---@return number
function Entity:GetCreationTime() end
---@return string
function Entity:GetClass() end
---@return string
function Entity:GetName() end

---@param name string
function Entity:SetName(name) end
---@return string
function Entity:GetModel() end

---@param model string
function Entity:SetModel(model) end
---@return number
function Entity:GetModelScale() end

---@param scale number
---@param duration? number
function Entity:SetModelScale(scale, duration) end

---@return Vector
---@return Vector
function Entity:GetModelBounds() end
---@return Vector
function Entity:GetPos() end

---@param position Vector
function Entity:SetPos(position) end
---@return Angle
function Entity:GetAngles() end

---@param angles Angle
function Entity:SetAngles(angles) end
---@return Vector
function Entity:GetLocalPos() end

---@param position Vector
function Entity:SetLocalPos(position) end
---@return Angle
function Entity:GetLocalAngles() end

---@param angles Angle
function Entity:SetLocalAngles(angles) end
---@return Vector
function Entity:GetForward() end
---@return Vector
function Entity:GetRight() end
---@return Vector
function Entity:GetUp() end
---@return Vector
function Entity:GetVelocity() end

---@param velocity Vector
function Entity:SetVelocity(velocity) end

---@param velocity Vector
function Entity:SetLocalVelocity(velocity) end
---@return Vector
function Entity:GetLocalVelocity() end
---@return number
function Entity:GetMoveType() end

---@param moveType number
function Entity:SetMoveType(moveType) end
---@return number
function Entity:GetMoveCollide() end

---@param mode number
function Entity:SetMoveCollide(mode) end
---@return number
function Entity:GetGravity() end

---@param gravity number
function Entity:SetGravity(gravity) end
---@return number
function Entity:GetFriction() end

---@param friction number
function Entity:SetFriction(friction) end
---@return Entity
function Entity:GetGroundEntity() end

---@param ground Entity
function Entity:SetGroundEntity(ground) end
---@return Vector
function Entity:WorldSpaceCenter() end

---@return Vector
---@return Vector
function Entity:WorldSpaceAABB() end

---@param position Vector
---@return Vector
function Entity:LocalToWorld(position) end

---@param position Vector
---@return Vector
function Entity:WorldToLocal(position) end

---@param angles Angle
---@return Angle
function Entity:LocalToWorldAngles(angles) end

---@param angles Angle
---@return Angle
function Entity:WorldToLocalAngles(angles) end
---@return Vector
function Entity:OBBCenter() end
---@return Vector
function Entity:OBBMins() end
---@return Vector
function Entity:OBBMaxs() end
---@return number
function Entity:BoundingRadius() end

---@param worldPosition Vector
---@return Vector
function Entity:NearestPoint(worldPosition) end
---@return Angle
function Entity:EyeAngles() end
---@return Vector
function Entity:EyePos() end
---@return number
function Entity:WaterLevel() end

---@param target Entity
---@return boolean
function Entity:Visible(target) end

---@param position Vector
---@return boolean
function Entity:VisibleVec(position) end
---@return Entity
function Entity:GetOwner() end

---@param owner? Entity
function Entity:SetOwner(owner) end
---@return Player
function Entity:GetCreator() end

---@param creator? Player
function Entity:SetCreator(creator) end
---@return Entity
function Entity:GetParent() end

---@param parent? Entity
---@param attachment? number
function Entity:SetParent(parent, attachment) end
---@return Entity[]
function Entity:GetChildren() end

---@param parent Entity
---@param bone number
function Entity:FollowBone(parent, bone) end

---@param child Entity
function Entity:DeleteOnRemove(child) end

---@param child Entity
function Entity:DontDeleteOnRemove(child) end

---@return Vector
---@return Vector
function Entity:GetCollisionBounds() end

---@param mins Vector
---@param maxs Vector
function Entity:SetCollisionBounds(mins, maxs) end

---@param mins Vector
---@param maxs Vector
function Entity:SetCollisionBoundsWS(mins, maxs) end
---@return number
function Entity:GetCollisionGroup() end

---@param group number
function Entity:SetCollisionGroup(group) end

---@param enabled boolean
function Entity:SetCustomCollisionCheck(enabled) end
---@return boolean
function Entity:GetCustomCollisionCheck() end

function Entity:CollisionRulesChanged() end
---@return number
function Entity:GetSolid() end

---@param solid number
function Entity:SetSolid(solid) end

---@param enabled boolean
function Entity:SetNotSolid(enabled) end

---@param enabled boolean
function Entity:SetTrigger(enabled) end

---@param useType number
function Entity:SetUseType(useType) end
---@return number
function Entity:GetSolidFlags() end

---@param flags number
function Entity:AddSolidFlags(flags) end

---@param flags number
function Entity:RemoveSolidFlags(flags) end

---@param flags number
---@return boolean
function Entity:IsSolidFlagSet(flags) end
---@return PhysObj
function Entity:GetPhysicsObject() end
---@return number
function Entity:GetPhysicsObjectCount() end

---@param index number
---@return PhysObj
function Entity:GetPhysicsObjectNum(index) end

---@param bone number
---@return number
function Entity:TranslateBoneToPhysBone(bone) end

---@param bone number
---@return number
function Entity:TranslatePhysBoneToBone(bone) end

---@param solid number
---@param massCenter? Vector
---@return boolean
function Entity:PhysicsInit(solid, massCenter) end

---@param mins Vector
---@param maxs Vector
function Entity:PhysicsInitBox(mins, maxs) end

---@param radius number
---@param material? string
function Entity:PhysicsInitSphere(radius, material) end

---@param vertices Vector[]
---@return boolean
function Entity:PhysicsInitConvex(vertices) end

---@param hulls Vector[][]
---@return boolean
function Entity:PhysicsInitMultiConvex(hulls) end

---@param allowPhysicsMovement? boolean
---@param allowPhysicsRotation? boolean
function Entity:PhysicsInitShadow(allowPhysicsMovement, allowPhysicsRotation) end

function Entity:PhysicsDestroy() end

---@param enabled boolean
function Entity:EnableCustomCollisions(enabled) end

function Entity:StartMotionController() end

function Entity:StopMotionController() end

---@param physics PhysObj
function Entity:AddToMotionController(physics) end

---@param physics PhysObj
function Entity:RemoveFromMotionController(physics) end
---@return Color
function Entity:GetColor() end

---@param color Color
function Entity:SetColor(color) end
---@return string
function Entity:GetMaterial() end

---@param material string
function Entity:SetMaterial(material) end
---@return string[]
function Entity:GetMaterials() end

---@param index number
---@return string
function Entity:GetSubMaterial(index) end

---@param index? number
---@param material? string
function Entity:SetSubMaterial(index, material) end
---@return number
function Entity:GetSkin() end

---@param skin number
function Entity:SetSkin(skin) end
---@return number
function Entity:SkinCount() end

---@param id number
---@return number
function Entity:GetBodygroup(id) end

---@param id number
---@param value number
function Entity:SetBodygroup(id, value) end
---@return table[]
function Entity:GetBodyGroups() end

---@param id number
---@return string
function Entity:GetBodygroupName(id) end

---@param id number
---@return number
function Entity:GetBodygroupCount(id) end
---@return number
function Entity:GetNumBodyGroups() end

---@param groups string
function Entity:SetBodyGroups(groups) end

---@param name string
---@return number
function Entity:FindBodygroupByName(name) end
---@return boolean
function Entity:GetNoDraw() end

---@param hidden boolean
function Entity:SetNoDraw(hidden) end

---@param flags? number
function Entity:DrawModel(flags) end

---@param enabled boolean
function Entity:DrawShadow(enabled) end

function Entity:DestroyShadow() end

function Entity:CreateShadow() end
---@return number
function Entity:GetRenderMode() end

---@param mode number
function Entity:SetRenderMode(mode) end
---@return number
function Entity:GetRenderFX() end

---@param effect number
function Entity:SetRenderFX(effect) end

---@return Vector
---@return Vector
function Entity:GetRenderBounds() end

---@param mins Vector
---@param maxs Vector
---@param padding? Vector
function Entity:SetRenderBounds(mins, maxs, padding) end

---@param mins Vector
---@param maxs Vector
---@param padding? Vector
function Entity:SetRenderBoundsWS(mins, maxs, padding) end

---@param position? Vector
function Entity:SetRenderOrigin(position) end

---@param angles? Angle
function Entity:SetRenderAngles(angles) end
---@return Vector?
function Entity:GetRenderOrigin() end
---@return Angle?
function Entity:GetRenderAngles() end
---@return number
function Entity:GetModelRadius() end

---@param level number
function Entity:SetLOD(level) end
---@return number
function Entity:GetEffects() end

---@param effects number
function Entity:AddEffects(effects) end

---@param effects number
function Entity:RemoveEffects(effects) end

---@param effects number
function Entity:SetEffects(effects) end

---@param effect number
---@return boolean
function Entity:IsEffectActive(effect) end

---@param name string
---@param matrix VMatrix
function Entity:EnableMatrix(name, matrix) end

---@param name string
function Entity:DisableMatrix(name) end

---@param bone number
---@return VMatrix?
function Entity:GetBoneMatrix(bone) end

---@param bone number
---@param matrix VMatrix
function Entity:SetBoneMatrix(bone, matrix) end
---@return number
function Entity:GetBoneCount() end
---@return number
function Entity:GetBloodColor() end

---@param color number
function Entity:SetBloodColor(color) end

---@param name string
---@return number?
function Entity:LookupBone(name) end

---@param bone number
---@return string
function Entity:GetBoneName(bone) end

---@param bone number
---@return number
function Entity:GetBoneParent(bone) end

---@param bone number
---@return number[]
function Entity:GetChildBones(bone) end

---@param bone number
---@return Vector
---@return Angle
function Entity:GetBonePosition(bone) end

function Entity:SetupBones() end

function Entity:InvalidateBoneCache() end

---@param bone number
---@param offset Vector
function Entity:ManipulateBonePosition(bone, offset) end

---@param bone number
---@param angles Angle
function Entity:ManipulateBoneAngles(bone, angles) end

---@param bone number
---@param scale Vector
function Entity:ManipulateBoneScale(bone, scale) end

---@param bone number
---@return Vector
function Entity:GetManipulateBonePosition(bone) end

---@param bone number
---@return Angle
function Entity:GetManipulateBoneAngles(bone) end

---@param bone number
---@return Vector
function Entity:GetManipulateBoneScale(bone) end

---@param name string
---@return number
function Entity:LookupAttachment(name) end

---@param id number
---@return table?
function Entity:GetAttachment(id) end
---@return table[]?
function Entity:GetAttachments() end

---@param set number
---@return number?
function Entity:GetHitBoxCount(set) end

---@param hitbox number
---@param set number
---@return number?
function Entity:GetHitBoxBone(hitbox, set) end

---@param hitbox number
---@param set number
---@return number?
function Entity:GetHitBoxHitGroup(hitbox, set) end

---@param hitbox number
---@param set number
---@return ...([Vector,Vector]|[nil,nil])
function Entity:GetHitBoxBounds(hitbox, set) end
---@return number
function Entity:GetSequence() end

---@param sequence number|string
function Entity:SetSequence(sequence) end

---@param sequence number|string
function Entity:ResetSequence(sequence) end

function Entity:ResetSequenceInfo() end

---@param name string
---@return number
---@return number
function Entity:LookupSequence(name) end

---@param id number
---@return string
function Entity:GetSequenceName(id) end
---@return string[]
function Entity:GetSequenceList() end

---@param id number
---@return table
function Entity:GetSequenceInfo(id) end

---@param id number
---@return number
function Entity:GetSequenceActivity(id) end

---@param id number
---@return string
function Entity:GetSequenceActivityName(id) end

---@param id? number
---@return number
function Entity:SequenceDuration(id) end

---@param activity number
---@return number
function Entity:SelectWeightedSequence(activity) end
---@return number
function Entity:GetPlaybackRate() end

---@param rate number
function Entity:SetPlaybackRate(rate) end
---@return number
function Entity:GetCycle() end

---@param cycle number
function Entity:SetCycle(cycle) end

---@param interval? number
function Entity:FrameAdvance(interval) end
---@return number
function Entity:GetFlexNum() end

---@param id number
---@return string
function Entity:GetFlexName(id) end

---@param id number
---@return number
function Entity:GetFlexWeight(id) end

---@param id number
---@param weight number
function Entity:SetFlexWeight(id, weight) end

---@param name string
---@return number
function Entity:GetFlexIDByName(name) end

---@param scale number
function Entity:SetFlexScale(scale) end
---@return number
function Entity:GetFlexScale() end

---@param name string
---@return number
function Entity:GetPoseParameter(name) end

---@param name string
---@param value number
---@return number
function Entity:SetPoseParameter(name, value) end

---@param index number
---@return string
function Entity:GetPoseParameterName(index) end

---@param index number
---@return number
---@return number
function Entity:GetPoseParameterRange(index) end
---@return number
function Entity:GetNumPoseParameters() end

---@param name string
---@return number
function Entity:LookupPoseParameter(name) end

function Entity:ClearPoseParameters() end

---@param position Vector
function Entity:SetEyeTarget(position) end

---@return number
function Entity:Health() end

---@param health number
function Entity:SetHealth(health) end
---@return number
function Entity:GetMaxHealth() end

---@param health number
function Entity:SetMaxHealth(health) end

---@param damage number
---@param attacker? Entity
---@param inflictor? Entity
function Entity:TakeDamage(damage, attacker, inflictor) end

---@param damage DamageInfo
function Entity:TakeDamageInfo(damage) end

---@param damage DamageInfo
---@param trace table
---@param direction? Vector
function Entity:DispatchTraceAttack(damage, trace, direction) end

---@param bullet table
---@param suppressHostEvents? boolean
function Entity:FireBullets(bullet, suppressHostEvents) end

---@param duration number
---@param radius? number
function Entity:Ignite(duration, radius) end

function Entity:Extinguish() end
---@return boolean
function Entity:IsOnFire() end

---@param sound string
---@param level? number
---@param pitch? number
---@param volume? number
---@param channel? number
---@param flags? number
---@param dsp? number
---@param filter? CRecipientFilter
function Entity:EmitSound(sound, level, pitch, volume, channel, flags, dsp, filter) end

---@param sound string
function Entity:StopSound(sound) end

---@param sound string
---@return number
function Entity:StartLoopingSound(sound) end

---@param id number
function Entity:StopLoopingSound(id) end

function Entity:Spawn() end

function Entity:Activate() end

function Entity:Remove() end

---@param input string
---@param value? string|number
---@param delay? number
---@param activator? Entity
---@param caller? Entity
function Entity:Fire(input, value, delay, activator, caller) end

---@param input string
---@param activator? Entity
---@param caller? Entity
---@param value? string
---@return boolean
function Entity:Input(input, activator, caller, value) end

---@param key string
---@param value string|number|boolean
function Entity:SetKeyValue(key, value) end
---@return table
function Entity:GetKeyValues() end

---@param name string
---@return any
function Entity:GetInternalVariable(name) end

---@param showAll? boolean
---@return table
function Entity:GetSaveTable(showAll) end

---@param key string
---@param value any
---@return boolean
function Entity:SetSaveValue(key, value) end
---@return table
function Entity:GetTable() end

---@param name string
---@param default? any
---@return any
function Entity:GetVar(name, default) end

---@param name string
---@param value any
function Entity:SetVar(name, value) end

---@param name string
---@param callback function
---@param ... any
function Entity:CallOnRemove(name, callback, ...) end

---@param name string
function Entity:RemoveCallOnRemove(name) end

---@param event string
---@param callback function
---@return number
function Entity:AddCallback(event, callback) end

---@param event string
---@param id number
function Entity:RemoveCallback(event, id) end

---@param event string
---@return table?
function Entity:GetCallbacks(event) end
---@return number
function Entity:GetFlags() end

---@param flags number
function Entity:AddFlags(flags) end

---@param flags number
function Entity:RemoveFlags(flags) end

---@param flags number
---@return boolean
function Entity:IsFlagSet(flags) end
---@return number
function Entity:GetEFlags() end

---@param flags number
function Entity:AddEFlags(flags) end

---@param flags number
function Entity:RemoveEFlags(flags) end

---@param flags number
---@return boolean
function Entity:IsEFlagSet(flags) end
---@return number
function Entity:GetSpawnFlags() end

---@param flags number
---@return boolean
function Entity:HasSpawnFlags(flags) end

---@param time number
function Entity:NextThink(time) end

---@param time number
function Entity:SetNextClientThink(time) end

---@param player Player
---@param enabled boolean
function Entity:SetPreventTransmit(player, enabled) end

---@param kind string
---@param slot number
---@param name string
---@param metadata? table
function Entity:NetworkVar(kind, slot, name, metadata) end

---@param name string
---@param callback function
function Entity:NetworkVarNotify(name, callback) end
---@return table
function Entity:GetNetworkVars() end
---@return table
function Entity:GetNWVarTable() end

---@param key string
---@param callback function|nil
function Entity:SetNWVarProxy(key, callback) end

---@param key string
---@param callback function|nil
function Entity:SetNW2VarProxy(key, callback) end

---@param key string
---@return function?
function Entity:GetNWVarProxy(key) end

---@param key string
---@return function?
function Entity:GetNW2VarProxy(key) end
---@param key string
---@param default? boolean
---@return boolean
function Entity:GetNWBool(key, default) end
---@param key string
---@param value boolean
function Entity:SetNWBool(key, value) end
---@param key string
---@param default? number
---@return number
function Entity:GetNWInt(key, default) end
---@param key string
---@param value number
function Entity:SetNWInt(key, value) end
---@param key string
---@param default? number
---@return number
function Entity:GetNWFloat(key, default) end
---@param key string
---@param value number
function Entity:SetNWFloat(key, value) end
---@param key string
---@param default? string
---@return string
function Entity:GetNWString(key, default) end
---@param key string
---@param value string
function Entity:SetNWString(key, value) end
---@param key string
---@param default? Entity
---@return Entity
function Entity:GetNWEntity(key, default) end
---@param key string
---@param value Entity
function Entity:SetNWEntity(key, value) end
---@param key string
---@param default? Angle
---@return Angle
function Entity:GetNWAngle(key, default) end
---@param key string
---@param value Angle
function Entity:SetNWAngle(key, value) end
---@param key string
---@param default? Vector
---@return Vector
function Entity:GetNWVector(key, default) end
---@param key string
---@param value Vector
function Entity:SetNWVector(key, value) end
---@param key string
---@param default? any
---@return any
function Entity:GetNWVar(key, default) end
---@param key string
---@param value any
function Entity:SetNWVar(key, value) end
---@param key string
---@param default? boolean
---@return boolean
function Entity:GetNW2Bool(key, default) end
---@param key string
---@param value boolean
function Entity:SetNW2Bool(key, value) end
---@param key string
---@param default? number
---@return number
function Entity:GetNW2Int(key, default) end
---@param key string
---@param value number
function Entity:SetNW2Int(key, value) end
---@param key string
---@param default? number
---@return number
function Entity:GetNW2Float(key, default) end
---@param key string
---@param value number
function Entity:SetNW2Float(key, value) end
---@param key string
---@param default? string
---@return string
function Entity:GetNW2String(key, default) end
---@param key string
---@param value string
function Entity:SetNW2String(key, value) end
---@param key string
---@param default? Entity
---@return Entity
function Entity:GetNW2Entity(key, default) end
---@param key string
---@param value Entity
function Entity:SetNW2Entity(key, value) end
---@param key string
---@param default? Angle
---@return Angle
function Entity:GetNW2Angle(key, default) end
---@param key string
---@param value Angle
function Entity:SetNW2Angle(key, value) end
---@param key string
---@param default? Vector
---@return Vector
function Entity:GetNW2Vector(key, default) end
---@param key string
---@param value Vector
function Entity:SetNW2Vector(key, value) end
---@param key string
---@param default? any
---@return any
function Entity:GetNW2Var(key, default) end
---@param key string
---@param value any
function Entity:SetNW2Var(key, value) end
---@param key string
---@param default? boolean
---@return boolean
function Entity:GetNetworkedBool(key, default) end
---@param key string
---@param value boolean
function Entity:SetNetworkedBool(key, value) end
---@param key string
---@param default? number
---@return number
function Entity:GetNetworkedInt(key, default) end
---@param key string
---@param value number
function Entity:SetNetworkedInt(key, value) end
---@param key string
---@param default? number
---@return number
function Entity:GetNetworkedFloat(key, default) end
---@param key string
---@param value number
function Entity:SetNetworkedFloat(key, value) end
---@param key string
---@param default? string
---@return string
function Entity:GetNetworkedString(key, default) end
---@param key string
---@param value string
function Entity:SetNetworkedString(key, value) end
---@param key string
---@param default? Entity
---@return Entity
function Entity:GetNetworkedEntity(key, default) end
---@param key string
---@param value Entity
function Entity:SetNetworkedEntity(key, value) end
---@param key string
---@param default? Angle
---@return Angle
function Entity:GetNetworkedAngle(key, default) end
---@param key string
---@param value Angle
function Entity:SetNetworkedAngle(key, value) end
---@param key string
---@param default? Vector
---@return Vector
function Entity:GetNetworkedVector(key, default) end
---@param key string
---@param value Vector
function Entity:SetNetworkedVector(key, value) end
---@param key string
---@param default? any
---@return any
function Entity:GetNetworkedVar(key, default) end
---@param key string
---@param value any
function Entity:SetNetworkedVar(key, value) end
