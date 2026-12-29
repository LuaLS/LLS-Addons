---@meta

---@class Collider: Object
local Methods = {}

---@param shape Shape
function Methods:addShape(shape) end

---@overload fun(impulse: vector)
---@param x number
---@param y number
---@param z number
function Methods:applyAngularImpulse(x, y, z) end

---@overload fun(x: number, y: number, z: number, px: number, py: number, pz: number)
---@overload fun(force: vector)
---@overload fun(force: vector, position: vector)
---@param x number
---@param y number
---@param z number
function Methods:applyForce(x, y, z) end

---@overload fun(x: number, y: number, z: number, px: number, py: number, pz: number)
---@overload fun(impulse: vector)
---@overload fun(impulse: vector, position: vector)
---@param x number
---@param y number
---@param z number
function Methods:applyLinearImpulse(x, y, z) end

---@overload fun(torque: vector)
---@param x number
---@param y number
---@param z number
function Methods:applyTorque(x, y, z) end

function Methods:destroy() end

---@return number, number, number, number, number, number
function Methods:getAABB() end

---@return number
function Methods:getAngularDamping() end

---@return number, number, number
function Methods:getAngularVelocity() end

---@return boolean
function Methods:getAutomaticMass() end

---@return number, number, number
function Methods:getCenterOfMass() end

---@return string, string
function Methods:getDegreesOfFreedom() end

---@return number
function Methods:getFriction() end

---@return number
function Methods:getGravityScale() end

---@return number, number, number, number, number, number, number
function Methods:getInertia() end

---@return table
function Methods:getJoints() end

---@return number
function Methods:getLinearDamping() end

---@return number, number, number
function Methods:getLinearVelocity() end

---@overload fun(point: vector): (number, number, number)
---@param x number
---@param y number
---@param z number
---@return number, number, number
function Methods:getLinearVelocityFromLocalPoint(x, y, z) end

---@overload fun(point: vector): (number, number, number)
---@param x number
---@param y number
---@param z number
---@return number, number, number
function Methods:getLinearVelocityFromWorldPoint(x, y, z) end

---@overload fun(point: vector): (number, number, number)
---@param wx number
---@param wy number
---@param wz number
---@return number, number, number
function Methods:getLocalPoint(wx, wy, wz) end

---@overload fun(vector: vector): (number, number, number)
---@param wx number
---@param wy number
---@param wz number
---@return number, number, number
function Methods:getLocalVector(wx, wy, wz) end

---@return number
function Methods:getMass() end

---@return number, number, number, number
function Methods:getOrientation() end

---@return number, number, number, number, number, number, number
function Methods:getPose() end

---@return number, number, number
function Methods:getPosition() end

---@return number
function Methods:getRestitution() end

---@return Shape|nil
function Methods:getShape() end

---@return table
function Methods:getShapes() end

---@return string|nil
function Methods:getTag() end

---@return any
function Methods:getUserData() end

---@return World
function Methods:getWorld() end

---@overload fun(point: vector): (number, number, number)
---@param x number
---@param y number
---@param z number
---@return number, number, number
function Methods:getWorldPoint(x, y, z) end

---@overload fun(vector: vector): (number, number, number)
---@param x number
---@param y number
---@param z number
---@return number, number, number
function Methods:getWorldVector(x, y, z) end

---@return boolean
function Methods:isAwake() end

---@return boolean
function Methods:isContinuous() end

---@return boolean
function Methods:isDestroyed() end

---@return boolean
function Methods:isEnabled() end

---@deprecated
---@return boolean
function Methods:isGravityIgnored() end

---@return boolean
function Methods:isKinematic() end

---@return boolean
function Methods:isSensor() end

---@return boolean
function Methods:isSleepingAllowed() end

---@overload fun(position: vector, orientation: quaternion, dt: number)
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@param dt number
function Methods:moveKinematic(x, y, z, angle, ax, ay, az, dt) end

---@param shape Shape
function Methods:removeShape(shape) end

function Methods:resetMassData() end

---@param damping number
function Methods:setAngularDamping(damping) end

---@overload fun(velocity: vector)
---@param vx number
---@param vy number
---@param vz number
function Methods:setAngularVelocity(vx, vy, vz) end

---@param enable boolean
function Methods:setAutomaticMass(enable) end

---@param awake boolean
function Methods:setAwake(awake) end

---@overload fun(center: vector)
---@param x number
---@param y number
---@param z number
function Methods:setCenterOfMass(x, y, z) end

---@param continuous boolean
function Methods:setContinuous(continuous) end

---@param translation? string
---@param rotation? string
function Methods:setDegreesOfFreedom(translation, rotation) end

---@param enable boolean
function Methods:setEnabled(enable) end

---@param friction number
function Methods:setFriction(friction) end

---@deprecated
---@param ignored boolean
function Methods:setGravityIgnored(ignored) end

---@param scale number
function Methods:setGravityScale(scale) end

---@overload fun(diagonal: vector, rotation: quaternion)
---@param dx number
---@param dy number
---@param dz number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setInertia(dx, dy, dz, angle, ax, ay, az) end

---@param kinematic boolean
function Methods:setKinematic(kinematic) end

---@param damping number
function Methods:setLinearDamping(damping) end

---@overload fun(velocity: vector)
---@param vx number
---@param vy number
---@param vz number
function Methods:setLinearVelocity(vx, vy, vz) end

---@param mass number
function Methods:setMass(mass) end

---@overload fun(orientation: quaternion)
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setOrientation(angle, ax, ay, az) end

---@overload fun(position: vector, orientation: quaternion)
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setPose(x, y, z, angle, ax, ay, az) end

---@overload fun(position: vector)
---@param x number
---@param y number
---@param z number
function Methods:setPosition(x, y, z) end

---@param restitution number
function Methods:setRestitution(restitution) end

---@param sensor boolean
function Methods:setSensor(sensor) end

---@param sleepy boolean
function Methods:setSleepingAllowed(sleepy) end

---@overload fun()
---@param tag string
function Methods:setTag(tag) end

---@param data any
function Methods:setUserData(data) end
