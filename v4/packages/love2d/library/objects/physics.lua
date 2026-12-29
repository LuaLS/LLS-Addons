---@meta

---@class love.Body: love.Object
local Body = {}

---@param impulse number
---@param awake? boolean
function Body:applyAngularImpulse(impulse, awake) end

---@overload fun(self: love.Body, fx: number, fy: number, x: number, y: number, awake?: boolean)
---@param fx number
---@param fy number
---@param awake? boolean
function Body:applyForce(fx, fy, awake) end

---@overload fun(self: love.Body, jx: number, jy: number, x: number, y: number, awake?: boolean)
---@param jx number
---@param jy number
---@param awake? boolean
function Body:applyLinearImpulse(jx, jy, awake) end

---@param torque number
---@param awake? boolean
function Body:applyTorque(torque, awake) end

function Body:destroy() end

---@return number
function Body:getAngle() end

---@return number
function Body:getAngularDamping() end

---@return number
function Body:getAngularVelocity() end

---@return love.Contact[]
function Body:getContactList() end

---@return love.Contact[]
function Body:getContacts() end

---@return love.Fixture[]
function Body:getFixtureList() end

---@return love.Fixture[]
function Body:getFixtures() end

---@return number
function Body:getGravityScale() end

---@return number
function Body:getInertia() end

---@return love.Joint[]
function Body:getJointList() end

---@return love.Joint[]
function Body:getJoints() end

---@return number
function Body:getLinearDamping() end

---@return number,number
function Body:getLinearVelocity() end

---@param x number
---@param y number
---@return number,number
function Body:getLinearVelocityFromLocalPoint(x, y) end

---@param x number
---@param y number
---@return number,number
function Body:getLinearVelocityFromWorldPoint(x, y) end

---@return number,number
function Body:getLocalCenter() end

---@param x number
---@param y number
---@return number,number
function Body:getLocalPoint(x, y) end

---@param x number
---@param y number
---@param ... number
---@return ...number
function Body:getLocalPoints(x, y, ...) end

---@param x number
---@param y number
---@return number,number
function Body:getLocalVector(x, y) end

---@return number
function Body:getMass() end

---@return number,number,number,number
function Body:getMassData() end

---@return number,number
function Body:getPosition() end

---@return number,number,number
function Body:getTransform() end

---@return love.BodyType
function Body:getType() end

---@return any
function Body:getUserData() end

---@return love.World
function Body:getWorld() end

---@return number,number
function Body:getWorldCenter() end

---@param x number
---@param y number
---@return number,number
function Body:getWorldPoint(x, y) end

---@param x number
---@param y number
---@param ... number
---@return ...number
function Body:getWorldPoints(x, y, ...) end

---@param x number
---@param y number
---@return number,number
function Body:getWorldVector(x, y) end

---@return number
function Body:getX() end

---@return number
function Body:getY() end

---@return boolean
function Body:isActive() end

---@return boolean
function Body:isAwake() end

---@return boolean
function Body:isBullet() end

---@return boolean
function Body:isDestroyed() end

---@return boolean
function Body:isFixedRotation() end

---@return boolean
function Body:isSleepingAllowed() end

---@param other love.Body
---@return boolean
function Body:isTouching(other) end

function Body:resetMassData() end

---@param active boolean
function Body:setActive(active) end

---@param angle number
function Body:setAngle(angle) end

---@param angularDamping number
function Body:setAngularDamping(angularDamping) end

---@param angularVelocity number
function Body:setAngularVelocity(angularVelocity) end

---@param awake boolean
function Body:setAwake(awake) end

---@param bullet boolean
function Body:setBullet(bullet) end

---@param fixedRotation boolean
function Body:setFixedRotation(fixedRotation) end

---@param gravityScale number
function Body:setGravityScale(gravityScale) end

---@param inertia number
function Body:setInertia(inertia) end

---@param linearDamping number
function Body:setLinearDamping(linearDamping) end

---@param vx number
---@param vy number
function Body:setLinearVelocity(vx, vy) end

---@param mass number
function Body:setMass(mass) end

---@param x number
---@param y number
---@param m number
---@param i number
function Body:setMassData(x, y, m, i) end

---@param x number
---@param y number
function Body:setPosition(x, y) end

---@param sleepingAllowed boolean
function Body:setSleepingAllowed(sleepingAllowed) end

---@param x number
---@param y number
---@param angle number
function Body:setTransform(x, y, angle) end

---@param bodyType love.BodyType
function Body:setType(bodyType) end

---@param data any
function Body:setUserData(data) end

---@param x number
function Body:setX(x) end

---@param y number
function Body:setY(y) end

---@class love.ChainShape: love.Shape
local ChainShape = {}

---@param index integer
---@return love.EdgeShape
function ChainShape:getChildEdge(index) end

---@return ...([number,number]|[nil,nil])
function ChainShape:getNextVertex() end

---@param index integer
---@return number,number
function ChainShape:getPoint(index) end

---@return ...number
function ChainShape:getPoints() end

---@return ...([number,number]|[nil,nil])
function ChainShape:getPreviousVertex() end

---@return integer
function ChainShape:getVertexCount() end

---@overload fun(self: love.ChainShape, x?: nil)
---@param x number
---@param y number
function ChainShape:setNextVertex(x, y) end

---@overload fun(self: love.ChainShape, x?: nil)
---@param x number
---@param y number
function ChainShape:setPreviousVertex(x, y) end

---@class love.CircleShape: love.Shape
local CircleShape = {}

---@return number,number
function CircleShape:getPoint() end

---@return number
function CircleShape:getRadius() end

---@param x number
---@param y number
function CircleShape:setPoint(x, y) end

---@param radius number
function CircleShape:setRadius(radius) end

---@class love.Contact: love.Object
local Contact = {}

---@return integer,integer
function Contact:getChildren() end

---@return love.Fixture,love.Fixture
function Contact:getFixtures() end

---@return number
function Contact:getFriction() end

---@return number,number
function Contact:getNormal() end

---@return ...([number,number,number,number]|[number,number,nil,nil]|[nil,nil,nil,nil])
function Contact:getPositions() end

---@return number
function Contact:getRestitution() end

---@return number
function Contact:getTangentSpeed() end

---@return boolean
function Contact:isDestroyed() end

---@return boolean
function Contact:isEnabled() end

---@return boolean
function Contact:isTouching() end

function Contact:resetFriction() end

function Contact:resetRestitution() end

---@param enabled boolean
function Contact:setEnabled(enabled) end

---@param friction number
function Contact:setFriction(friction) end

---@param restitution number
function Contact:setRestitution(restitution) end

---@param tangentSpeed number
function Contact:setTangentSpeed(tangentSpeed) end

---@class love.DistanceJoint: love.Joint
local DistanceJoint = {}

---@return number
function DistanceJoint:getDampingRatio() end

---@return number
function DistanceJoint:getFrequency() end

---@return number
function DistanceJoint:getLength() end

---@param dampingRatio number
function DistanceJoint:setDampingRatio(dampingRatio) end

---@param frequency number
function DistanceJoint:setFrequency(frequency) end

---@param length number
function DistanceJoint:setLength(length) end

---@class love.EdgeShape: love.Shape
local EdgeShape = {}

---@return ...([number,number]|[nil,nil])
function EdgeShape:getNextVertex() end

---@return number,number,number,number
function EdgeShape:getPoints() end

---@return ...([number,number]|[nil,nil])
function EdgeShape:getPreviousVertex() end

---@overload fun(self: love.EdgeShape, x?: nil)
---@param x number
---@param y number
function EdgeShape:setNextVertex(x, y) end

---@overload fun(self: love.EdgeShape, x?: nil)
---@param x number
---@param y number
function EdgeShape:setPreviousVertex(x, y) end

---@class love.Fixture: love.Object
local Fixture = {}

function Fixture:destroy() end

---@return love.Body?
function Fixture:getBody() end

---@param childIndex? integer
---@return number,number,number,number
function Fixture:getBoundingBox(childIndex) end

---@return ...integer
function Fixture:getCategory() end

---@return number
function Fixture:getDensity() end

---@return integer,integer,integer
function Fixture:getFilterData() end

---@return number
function Fixture:getFriction() end

---@return integer
function Fixture:getGroupIndex() end

---@return ...integer
function Fixture:getMask() end

---@return number,number,number,number
function Fixture:getMassData() end

---@return number
function Fixture:getRestitution() end

---@return love.Shape?
function Fixture:getShape() end

---@return love.ShapeType
function Fixture:getType() end

---@return any
function Fixture:getUserData() end

---@return boolean
function Fixture:isDestroyed() end

---@return boolean
function Fixture:isSensor() end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param maxFraction number
---@param childIndex? integer
---@return ...([number,number,number]|[nil,nil,nil])
function Fixture:rayCast(x1, y1, x2, y2, maxFraction, childIndex) end

---@overload fun(self: love.Fixture, categories: integer[])
---@param ... integer
function Fixture:setCategory(...) end

---@param density number
function Fixture:setDensity(density) end

---@param categories integer
---@param mask integer
---@param group integer
function Fixture:setFilterData(categories, mask, group) end

---@param friction number
function Fixture:setFriction(friction) end

---@param groupIndex integer
function Fixture:setGroupIndex(groupIndex) end

---@overload fun(self: love.Fixture, categories: integer[])
---@param ... integer
function Fixture:setMask(...) end

---@param restitution number
function Fixture:setRestitution(restitution) end

---@param sensor boolean
function Fixture:setSensor(sensor) end

---@param data any
function Fixture:setUserData(data) end

---@param x number
---@param y number
---@return boolean
function Fixture:testPoint(x, y) end

---@class love.FrictionJoint: love.Joint
local FrictionJoint = {}

---@return number
function FrictionJoint:getMaxForce() end

---@return number
function FrictionJoint:getMaxTorque() end

---@param maxForce number
function FrictionJoint:setMaxForce(maxForce) end

---@param maxTorque number
function FrictionJoint:setMaxTorque(maxTorque) end

---@class love.GearJoint: love.Joint
local GearJoint = {}

---@return love.Joint,love.Joint
function GearJoint:getJoints() end

---@return number
function GearJoint:getRatio() end

---@param ratio number
function GearJoint:setRatio(ratio) end

---@class love.Joint: love.Object
local Joint = {}

function Joint:destroy() end

---@return number,number,number,number
function Joint:getAnchors() end

---@return love.Body,love.Body
function Joint:getBodies() end

---@return boolean
function Joint:getCollideConnected() end

---@param inverseDt number
---@return number,number
function Joint:getReactionForce(inverseDt) end

---@param inverseDt number
---@return number
function Joint:getReactionTorque(inverseDt) end

---@return love.JointType
function Joint:getType() end

---@return any
function Joint:getUserData() end

---@return boolean
function Joint:isDestroyed() end

---@param data any
function Joint:setUserData(data) end

---@class love.MotorJoint: love.Joint
local MotorJoint = {}

---@return number
function MotorJoint:getAngularOffset() end

---@return number
function MotorJoint:getCorrectionFactor() end

---@return number,number
function MotorJoint:getLinearOffset() end

---@return number
function MotorJoint:getMaxForce() end

---@return number
function MotorJoint:getMaxTorque() end

---@param angularOffset number
function MotorJoint:setAngularOffset(angularOffset) end

---@param correctionFactor number
function MotorJoint:setCorrectionFactor(correctionFactor) end

---@param x number
---@param y number
function MotorJoint:setLinearOffset(x, y) end

---@param maxForce number
function MotorJoint:setMaxForce(maxForce) end

---@param maxTorque number
function MotorJoint:setMaxTorque(maxTorque) end

---@class love.MouseJoint: love.Joint
local MouseJoint = {}

---@return number
function MouseJoint:getDampingRatio() end

---@return number
function MouseJoint:getFrequency() end

---@return number
function MouseJoint:getMaxForce() end

---@return number,number
function MouseJoint:getTarget() end

---@param dampingRatio number
function MouseJoint:setDampingRatio(dampingRatio) end

---@param frequency number
function MouseJoint:setFrequency(frequency) end

---@param maxForce number
function MouseJoint:setMaxForce(maxForce) end

---@param x number
---@param y number
function MouseJoint:setTarget(x, y) end

---@class love.PolygonShape: love.Shape
local PolygonShape = {}

---@return ...number
function PolygonShape:getPoints() end

---@return boolean
function PolygonShape:validate() end

---@class love.PrismaticJoint: love.Joint
local PrismaticJoint = {}

---@return boolean
function PrismaticJoint:areLimitsEnabled() end

---@return number,number
function PrismaticJoint:getAxis() end

---@return number
function PrismaticJoint:getJointSpeed() end

---@return number
function PrismaticJoint:getJointTranslation() end

---@return number,number
function PrismaticJoint:getLimits() end

---@return number
function PrismaticJoint:getLowerLimit() end

---@return number
function PrismaticJoint:getMaxMotorForce() end

---@param inverseDt number
---@return number
function PrismaticJoint:getMotorForce(inverseDt) end

---@return number
function PrismaticJoint:getMotorSpeed() end

---@return number
function PrismaticJoint:getReferenceAngle() end

---@return number
function PrismaticJoint:getUpperLimit() end

---@return boolean
function PrismaticJoint:hasLimitsEnabled() end

---@return boolean
function PrismaticJoint:isMotorEnabled() end

---@param lower number
---@param upper number
function PrismaticJoint:setLimits(lower, upper) end

---@param limitsEnabled boolean
function PrismaticJoint:setLimitsEnabled(limitsEnabled) end

---@param lowerLimit number
function PrismaticJoint:setLowerLimit(lowerLimit) end

---@param maxMotorForce number
function PrismaticJoint:setMaxMotorForce(maxMotorForce) end

---@param motorEnabled boolean
function PrismaticJoint:setMotorEnabled(motorEnabled) end

---@param motorSpeed number
function PrismaticJoint:setMotorSpeed(motorSpeed) end

---@param upperLimit number
function PrismaticJoint:setUpperLimit(upperLimit) end

---@class love.PulleyJoint: love.Joint
local PulleyJoint = {}

---@return number,number,number,number
function PulleyJoint:getGroundAnchors() end

---@return number
function PulleyJoint:getLengthA() end

---@return number
function PulleyJoint:getLengthB() end

---@return number
function PulleyJoint:getRatio() end

---@class love.RevoluteJoint: love.Joint
local RevoluteJoint = {}

---@return boolean
function RevoluteJoint:areLimitsEnabled() end

---@return number
function RevoluteJoint:getJointAngle() end

---@return number
function RevoluteJoint:getJointSpeed() end

---@return number,number
function RevoluteJoint:getLimits() end

---@return number
function RevoluteJoint:getLowerLimit() end

---@return number
function RevoluteJoint:getMaxMotorTorque() end

---@return number
function RevoluteJoint:getMotorSpeed() end

---@param inverseDt number
---@return number
function RevoluteJoint:getMotorTorque(inverseDt) end

---@return number
function RevoluteJoint:getReferenceAngle() end

---@return number
function RevoluteJoint:getUpperLimit() end

---@return boolean
function RevoluteJoint:hasLimitsEnabled() end

---@return boolean
function RevoluteJoint:isMotorEnabled() end

---@param lower number
---@param upper number
function RevoluteJoint:setLimits(lower, upper) end

---@param limitsEnabled boolean
function RevoluteJoint:setLimitsEnabled(limitsEnabled) end

---@param lowerLimit number
function RevoluteJoint:setLowerLimit(lowerLimit) end

---@param maxMotorTorque number
function RevoluteJoint:setMaxMotorTorque(maxMotorTorque) end

---@param motorEnabled boolean
function RevoluteJoint:setMotorEnabled(motorEnabled) end

---@param motorSpeed number
function RevoluteJoint:setMotorSpeed(motorSpeed) end

---@param upperLimit number
function RevoluteJoint:setUpperLimit(upperLimit) end

---@class love.RopeJoint: love.Joint
local RopeJoint = {}

---@return number
function RopeJoint:getMaxLength() end

---@param maxLength number
function RopeJoint:setMaxLength(maxLength) end

---@class love.Shape: love.Object
local Shape = {}

---@param x number
---@param y number
---@param angle number
---@param childIndex? integer
---@return number,number,number,number
function Shape:computeAABB(x, y, angle, childIndex) end

---@param density number
---@return number,number,number,number
function Shape:computeMass(density) end

---@return integer
function Shape:getChildCount() end

---@return number
function Shape:getRadius() end

---@return love.ShapeType
function Shape:getType() end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param maxFraction number
---@param x number
---@param y number
---@param angle number
---@param childIndex? integer
---@return ...([number,number,number]|[nil,nil,nil])
function Shape:rayCast(x1, y1, x2, y2, maxFraction, x, y, angle, childIndex) end

---@param x number
---@param y number
---@param r number
---@param px number
---@param py number
---@return boolean
function Shape:testPoint(x, y, r, px, py) end

---@class love.WeldJoint: love.Joint
local WeldJoint = {}

---@return number
function WeldJoint:getDampingRatio() end

---@return number
function WeldJoint:getFrequency() end

---@return number
function WeldJoint:getReferenceAngle() end

---@param dampingRatio number
function WeldJoint:setDampingRatio(dampingRatio) end

---@param frequency number
function WeldJoint:setFrequency(frequency) end

---@class love.WheelJoint: love.Joint
local WheelJoint = {}

---@return number,number
function WheelJoint:getAxis() end

---@return number
function WheelJoint:getJointSpeed() end

---@return number
function WheelJoint:getJointTranslation() end

---@return number
function WheelJoint:getMaxMotorTorque() end

---@return number
function WheelJoint:getMotorSpeed() end

---@param inverseDt number
---@return number
function WheelJoint:getMotorTorque(inverseDt) end

---@return number
function WheelJoint:getSpringDampingRatio() end

---@return number
function WheelJoint:getSpringFrequency() end

---@return boolean
function WheelJoint:isMotorEnabled() end

---@param maxMotorTorque number
function WheelJoint:setMaxMotorTorque(maxMotorTorque) end

---@param motorEnabled boolean
function WheelJoint:setMotorEnabled(motorEnabled) end

---@param motorSpeed number
function WheelJoint:setMotorSpeed(motorSpeed) end

---@param springDampingRatio number
function WheelJoint:setSpringDampingRatio(springDampingRatio) end

---@param springFrequency number
function WheelJoint:setSpringFrequency(springFrequency) end

---@class love.World: love.Object
local World = {}

function World:destroy() end

---@return love.Body[]
function World:getBodies() end

---@return integer
function World:getBodyCount() end

---@return love.Body[]
function World:getBodyList() end

---@return love.ContactCallback?,love.ContactCallback?,love.ContactCallback?,love.PostSolveCallback?
function World:getCallbacks() end

---@return integer
function World:getContactCount() end

---@return love.ContactFilter?
function World:getContactFilter() end

---@return love.Contact[]
function World:getContactList() end

---@return love.Contact[]
function World:getContacts() end

---@return number,number
function World:getGravity() end

---@return integer
function World:getJointCount() end

---@return love.Joint[]
function World:getJointList() end

---@return love.Joint[]
function World:getJoints() end

---@return boolean
function World:isDestroyed() end

---@return boolean
function World:isLocked() end

---@return boolean
function World:isSleepingAllowed() end

---@param lowerX number
---@param lowerY number
---@param upperX number
---@param upperY number
---@param callback love.BoundingBoxCallback
function World:queryBoundingBox(lowerX, lowerY, upperX, upperY, callback) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param callback love.RayCastCallback
function World:rayCast(x1, y1, x2, y2, callback) end

---@param beginContact? love.ContactCallback
---@param endContact? love.ContactCallback
---@param preSolve? love.ContactCallback
---@param postSolve? love.PostSolveCallback
function World:setCallbacks(beginContact, endContact, preSolve, postSolve) end

---@param filter? love.ContactFilter
function World:setContactFilter(filter) end

---@param x number
---@param y number
function World:setGravity(x, y) end

---@param sleepingAllowed boolean
function World:setSleepingAllowed(sleepingAllowed) end

---@param x number
---@param y number
function World:translateOrigin(x, y) end

---@overload fun(self: love.World, dt: number, velocityIterations: integer, positionIterations: integer)
---@param dt number
function World:update(dt) end
