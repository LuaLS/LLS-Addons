---@meta

---@class Entity
local Methods = {}

---@param angvel Vector
function Methods:addAngleVelocity(angvel) end

---@param func function
---@param name? string
function Methods:addCollisionListener(func, name) end

---@param vel Vector
function Methods:addVelocity(vel) end

---@param ang Angle
function Methods:applyAngForce(ang) end

---@param amt number
---@param attacker? Entity
---@param inflictor? Entity
---@param dmgtype? number
---@param pos? Vector
function Methods:applyDamage(amt, attacker, inflictor, dmgtype, pos) end

---@param vec Vector
function Methods:applyForceCenter(vec) end

---@param force Vector
---@param position Vector
function Methods:applyForceOffset(force, position) end

---@param torque Vector
function Methods:applyTorque(torque) end

function Methods:breakEnt() end

---@return boolean
function Methods:canDraw() end

---@param disabled? boolean
function Methods:disablePhysgun(disabled) end

---@param allowDupe? boolean
function Methods:doNotDuplicate(allowDupe) end

function Methods:draw() end

---@param snd string
---@param soundLevel? number
---@param pitchPercent? number
---@param volume? number
---@param channel? number
---@param dsp? number
---@param nofilter? boolean
function Methods:emitSound(snd, soundLevel, pitchPercent, volume, channel, dsp, nofilter) end

---@param drag boolean
function Methods:enableDrag(drag) end

---@param grav boolean
function Methods:enableGravity(grav) end

---@param move boolean
function Methods:enableMotion(move) end

---@param enabled boolean
---@param radius? number
function Methods:enableSphere(enabled, radius) end

---@return number
function Methods:entIndex() end

---@return Entity
function Methods:entOwner() end

function Methods:extinguish() end

---@param filter? table
---@return table
function Methods:getAllConstrained(filter) end

---@return Vector
function Methods:getAngleVelocity() end

---@return Angle
function Methods:getAngleVelocityAngle() end

---@return Angle
function Methods:getAngles() end

---@param index number
---@return Vector?, Angle?
function Methods:getAttachment(index) end

---@return number
function Methods:getAttachmentParent() end

---@return table?
function Methods:getAttachments() end

---@param id number
---@return number
function Methods:getBodygroup(id) end

---@param id number
---@return number
function Methods:getBodygroupCount(id) end

---@param id number
---@return string
function Methods:getBodygroupName(id) end

---@return table
function Methods:getBodygroups() end

---@return number
function Methods:getBoneCount() end

---@param bone? number
---@return VMatrix
function Methods:getBoneMatrix(bone) end

---@param bone? number
---@return string
function Methods:getBoneName(bone) end

---@param bone? number
---@return number
function Methods:getBoneParent(bone) end

---@param bone? number
---@return Vector, Angle
function Methods:getBonePosition(bone) end

---@return number
function Methods:getBoundingRadius() end

---@param id number
---@return Vector, Vector, number
function Methods:getBrushPlane(id) end

---@return number
function Methods:getBrushPlaneCount() end

---@return table
function Methods:getBrushSurfaces() end

---@param bone number
---@return table
function Methods:getChildBones(bone) end

---@return Entity[]
function Methods:getChildren() end

---@return string
function Methods:getChipAuthor() end

---@return string
function Methods:getChipName() end

---@return string
function Methods:getClass() end

---@return table
function Methods:getClipping() end

---@return Vector, Vector
function Methods:getCollisionBounds() end

---@return number
function Methods:getCollisionGroup() end

---@return Color
function Methods:getColor() end

---@return number, number, number, number
function Methods:getColor4Part() end

---@return number
function Methods:getCreationID() end

---@return number
function Methods:getCreationTime() end

---@param key number
---@return Angle?
function Methods:getDTAngle(key) end

---@param key number
---@return boolean?
function Methods:getDTBool(key) end

---@param key number
---@return Entity?
function Methods:getDTEntity(key) end

---@param key number
---@return number?
function Methods:getDTFloat(key) end

---@param key number
---@return number?
function Methods:getDTInt(key) end

---@param key number
---@return string?
function Methods:getDTString(key) end

---@param key number
---@return Vector?
function Methods:getDTVector(key) end

---@return string
function Methods:getEffectModel() end

---@return number
function Methods:getElasticity() end

---@return table
function Methods:getErroredPlayers() end

---@return Angle
function Methods:getEyeAngles() end

---@return Vector, Vector?
function Methods:getEyePos() end

---@param flexid number
---@return number, number
function Methods:getFlexBounds(flexid) end

---@param name string
---@return number
function Methods:getFlexByName(name) end

---@param id number
---@return string
function Methods:getFlexName(id) end

---@return number
function Methods:getFlexScale() end

---@param flexid number
---@return number
function Methods:getFlexWeight(flexid) end

---@return table
function Methods:getFlexes() end

---@return Vector
function Methods:getForward() end

---@return number
function Methods:getFriction() end

---@return number
function Methods:getGravity() end

---@return Entity
function Methods:getGroundEntity() end

---@return number
function Methods:getHealth() end

---@param hitbox number
---@param group number
---@return number
function Methods:getHitBoxBone(hitbox, group) end

---@param hitbox number
---@param group number
---@return Vector, Vector
function Methods:getHitBoxBounds(hitbox, group) end

---@param group number
---@return number
function Methods:getHitBoxCount(group) end

---@param hitbox number
---@param hitboxset number
---@return number
function Methods:getHitBoxHitGroup(hitbox, hitboxset) end

---@return number?, string?
function Methods:getHitBoxSet() end

---@return number
function Methods:getHitBoxSetCount() end

---@return Vector
function Methods:getInertia() end

---@param variableName string
---@return any
function Methods:getInternalVariable(variableName) end

---@return table
function Methods:getLinkedComponents() end

---@return Angle
function Methods:getLocalAngles() end

---@return Vector
function Methods:getLocalPos() end

---@return Vector
function Methods:getLocalVelocity() end

---@param bone number
---@return Angle
function Methods:getManipulateBoneAngles(bone) end

---@param bone? number
---@return number
function Methods:getManipulateBoneJiggle(bone) end

---@param bone number
---@return Vector
function Methods:getManipulateBonePosition(bone) end

---@param bone number
---@return Vector
function Methods:getManipulateBoneScale(bone) end

---@return number
function Methods:getMass() end

---@return Vector
function Methods:getMassCenter() end

---@return Vector
function Methods:getMassCenterW() end

---@return string
function Methods:getMaterial() end

---@return table
function Methods:getMaterials() end

---@return VMatrix
function Methods:getMatrix() end

---@return number
function Methods:getMaxHealth() end

---@return string
function Methods:getModel() end

---@return Vector, Vector
function Methods:getModelBounds() end

---@return number
function Methods:getModelContents() end

---@return number
function Methods:getModelRadius() end

---@return Vector, Vector
function Methods:getModelRenderBounds() end

---@return number
function Methods:getModelScale() end

---@return number
function Methods:getMoveType() end

---@param key string
---@return any
function Methods:getNWVar(key) end

---@return table
function Methods:getNWVarTable() end

---@param The Vector
---@return Vector
function Methods:getNearestPoint(The) end

---@return table?
function Methods:getNetworkVars() end

---@return boolean
function Methods:getNoDraw() end

---@return Entity?
function Methods:getOwner() end

---@return Entity
function Methods:getParent() end

---@return boolean
function Methods:getPersistent() end

---@return string
function Methods:getPhysMaterial() end

---@return PhysObj
function Methods:getPhysicsObject() end

---@return number
function Methods:getPhysicsObjectCount() end

---@param id number
---@return PhysObj
function Methods:getPhysicsObjectNum(id) end

---@return Vector
function Methods:getPos() end

---@param pose string
---@return number
function Methods:getPose(pose) end

---@return number
function Methods:getPoseCount() end

---@param pose string
---@return number
function Methods:getPoseIndex(pose) end

---@param id number
---@return string
function Methods:getPoseName(id) end

---@param id number
---@return number?, number?
function Methods:getPoseRange(id) end

---@return Quaternion
function Methods:getQuaternion() end

---@return number
function Methods:getQuotaAverage() end

---@return number
function Methods:getQuotaMax() end

---@return number
function Methods:getQuotaUsed() end

---@return Vector, Vector
function Methods:getRenderBounds() end

---@return number
function Methods:getRenderFX() end

---@return number
function Methods:getRenderGroup() end

---@return number
function Methods:getRenderMode() end

---@return Vector
function Methods:getRight() end

---@param min Vector
---@param max Vector
---@return Vector, Vector
function Methods:getRotatedAABB(min, max) end

---@param showAll boolean
---@return table
function Methods:getSaveTable(showAll) end

---@return number
function Methods:getSequence() end

---@return number
function Methods:getSequenceCount() end

---@param id number
---@return table
function Methods:getSequenceInfo(id) end

---@return table
function Methods:getSequenceList() end

---@param id number
---@return string
function Methods:getSequenceName(id) end

---@return number
function Methods:getSkin() end

---@return number
function Methods:getSkinCount() end

---@return number
function Methods:getSolid() end

---@return number
function Methods:getSolidFlags() end

---@param index number
---@return string
function Methods:getSubMaterial(index) end

---@return table
function Methods:getTable() end

---@return boolean
function Methods:getUnFreezable() end

---@return Vector
function Methods:getUp() end

---@param key string
---@return any
function Methods:getVar(key) end

---@return Vector
function Methods:getVelocity() end

---@return number
function Methods:getWaterLevel() end

---@return Wirelink
function Methods:getWirelink() end

---@return boolean
function Methods:hasFlexManipulations() end

---@return boolean
function Methods:hasInstance() end

---@param length number
---@param radius? number
function Methods:ignite(length, radius) end

---@return boolean
function Methods:isAlive() end

---@return boolean
function Methods:isConstraint() end

---@return boolean
function Methods:isDormant() end

---@param effect number
---@return boolean
function Methods:isEffectActive(effect) end

---@return boolean
function Methods:isFrozen() end

---@return boolean
function Methods:isNPC() end

---@return boolean
function Methods:isNextBot() end

---@return boolean
function Methods:isOnFire() end

---@return boolean
function Methods:isOnGround() end

---@return boolean
function Methods:isPlayer() end

---@return boolean
function Methods:isPlayerHolding() end

---@return boolean
function Methods:isSequenceFinished() end

---@return boolean
function Methods:isSolid() end

---@return boolean
function Methods:isValid() end

---@return boolean
function Methods:isValidPhys() end

---@return boolean
function Methods:isVehicle() end

---@return boolean
function Methods:isWeapon() end

---@return Entity
function Methods:isWeldedTo() end

---@param e? Entity
function Methods:linkComponent(e) end

---@param data Vector
---@return Vector
function Methods:localToWorld(data) end

---@param data Angle
---@return Angle
function Methods:localToWorldAngles(data) end

---@param data Vector
---@return Vector
function Methods:localToWorldVector(data) end

---@param name string
---@return number
function Methods:lookupAttachment(name) end

---@param name string
---@return number
function Methods:lookupBodygroup(name) end

---@param name string
---@return number
function Methods:lookupBone(name) end

---@param animation string
---@return number
function Methods:lookupSequence(animation) end

---@param bone number
---@param ang Angle
function Methods:manipulateBoneAngles(bone, ang) end

---@param bone number
---@param state boolean
function Methods:manipulateBoneJiggle(bone, state) end

---@param bone number
---@param vec Vector
function Methods:manipulateBonePosition(bone, vec) end

---@param bone number
---@param vec Vector
function Methods:manipulateBoneScale(bone, vec) end

---@return number
function Methods:mapCreationID() end

---@return Vector
function Methods:obbCenter() end

---@return Vector
function Methods:obbCenterW() end

---@return Vector
function Methods:obbMaxs() end

---@return Vector
function Methods:obbMins() end

---@return Vector
function Methods:obbSize() end

function Methods:remove() end

---@param name? string
function Methods:removeCollisionListener(name) end

---@param num? number
function Methods:removeInternalConstraint(num) end

function Methods:removeTrails() end

---@param id? number
---@return number
function Methods:sequenceDuration(id) end

---@param angvel Vector
function Methods:setAngleVelocity(angvel) end

---@param ang Angle
function Methods:setAngles(ang) end

---@param bodygroup number
---@param value number
function Methods:setBodygroup(bodygroup, value) end

---@param bone number
---@param matrix VMatrix
function Methods:setBoneMatrix(bone, matrix) end

---@param group number
function Methods:setCollisionGroup(group) end

---@param clr Color
function Methods:setColor(clr) end

---@param r number
---@param g number
---@param b number
---@param a number
function Methods:setColor4Part(r, g, b, a) end

---@param enable boolean
function Methods:setComponentLocksControls(enable) end

---@param contents number
function Methods:setContents(contents) end

---@param ang Vector
---@param lin Vector
---@param mode number
function Methods:setCustomPropForces(ang, lin, mode) end

---@param data table|boolean
function Methods:setCustomPropShadowForce(data) end

---@param func? function
function Methods:setDamageListener(func) end

---@param draw boolean
function Methods:setDrawShadow(draw) end

---@param elasticity number
function Methods:setElasticity(elasticity) end

---@param pos Vector
function Methods:setEyeTarget(pos) end

---@param scale number
function Methods:setFlexScale(scale) end

---@param flexid number
---@param weight number
function Methods:setFlexWeight(flexid, weight) end

---@param friction number
function Methods:setFriction(friction) end

---@param freeze boolean
function Methods:setFrozen(freeze) end

---@param val number
function Methods:setHealth(val) end

---@param enabled boolean
function Methods:setIK(enabled) end

---@param vec Vector
function Methods:setInertia(vec) end

---@param num number
function Methods:setLOD(num) end

---@param lightOrigin? Entity
function Methods:setLightingOriginEntity(lightOrigin) end

---@param ang Angle
function Methods:setLocalAngles(ang) end

---@param vec Vector
function Methods:setLocalPos(vec) end

---@param mass number
function Methods:setMass(mass) end

---@param material string
function Methods:setMaterial(material) end

---@param val number
function Methods:setMaxHealth(val) end

---@param mesh? Mesh
function Methods:setMesh(mesh) end

---@param material? Material
function Methods:setMeshMaterial(material) end

---@param draw boolean
function Methods:setNoDraw(draw) end

---@param nocollide boolean
function Methods:setNocollideAll(nocollide) end

---@param parent? Entity
---@param attachment? number|string
---@param bone? number|string
function Methods:setParent(parent, attachment, bone) end

---@param persist boolean
function Methods:setPersistent(persist) end

---@param mat string
function Methods:setPhysMaterial(mat) end

---@param func? function
function Methods:setPhysicsUpdateListener(func) end

---@param vec Vector
function Methods:setPos(vec) end

---@param pose string
---@param value number
function Methods:setPose(pose, value) end

---@param target Player|table
---@param prevent boolean
function Methods:setPreventTransmit(target, prevent) end

---@param pos? Vector
---@param ang? Angle
---@param bone? number
function Methods:setRagdollPos(pos, ang, bone) end

---@param mins Vector
---@param maxs Vector
function Methods:setRenderBounds(mins, maxs) end

---@param renderfx number
function Methods:setRenderFX(renderfx) end

---@param rendermode number
function Methods:setRenderMode(rendermode) end

---@param clr Color|Vector
function Methods:setSheetColor(clr) end

---@param skinIndex number
function Methods:setSkin(skinIndex) end

---@param solid boolean
function Methods:setSolid(solid) end

---@param index number
---@param material string
function Methods:setSubMaterial(index, material) end

---@param startSize number
---@param endSize number
---@param length number
---@param material string
---@param color Color
---@param attachmentID? number
---@param additive? boolean
function Methods:setTrails(startSize, endSize, length, material, color, attachmentID, additive) end

---@param startTouchCB? function
---@param endTouchCB? function
function Methods:setTriggerListener(startTouchCB, endTouchCB) end

---@param freezable boolean
function Methods:setUnFreezable(freezable) end

---@param on boolean
function Methods:setUnbreakable(on) end

---@param vel Vector
function Methods:setVelocity(vel) end

function Methods:setupBones() end

---@param snd string
function Methods:stopSound(snd) end

---@param other Entity|Vector
---@return boolean
function Methods:testPVS(other) end

---@return Hologram
function Methods:toHologram() end

---@param boneid number
---@return number
function Methods:translateBoneToPhysBone(boneid) end

---@param boneid number
---@return number
function Methods:translatePhysBoneToBone(boneid) end

---@param usetype? number
---@param value? number
function Methods:use(usetype, value) end

---@return Vector, Vector
function Methods:worldSpaceAABB() end

---@param data Vector
---@return Vector
function Methods:worldToLocal(data) end

---@param data Angle
---@return Angle
function Methods:worldToLocalAngles(data) end

---@param data Vector
---@return Vector
function Methods:worldToLocalVector(data) end
