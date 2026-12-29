---@meta

love.physics = {}

---@param fixtureA love.Fixture
---@param fixtureB love.Fixture
---@return number,number,number,number,number
function love.physics.getDistance(fixtureA, fixtureB) end

---@return integer
function love.physics.getMeter() end

---@param world love.World
---@param x? number
---@param y? number
---@param bodyType? love.BodyType
---@return love.Body
function love.physics.newBody(world, x, y, bodyType) end

---@overload fun(loop: boolean, x1: number, y1: number, x2: number, y2: number, ...: number): love.ChainShape
---@param loop boolean
---@param vertices number[]
---@return love.ChainShape
function love.physics.newChainShape(loop, vertices) end

---@overload fun(x: number, y: number, radius: number): love.CircleShape
---@param radius number
---@return love.CircleShape
function love.physics.newCircleShape(radius) end

---@param bodyA love.Body
---@param bodyB love.Body
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param collideConnected? boolean
---@return love.DistanceJoint
function love.physics.newDistanceJoint(bodyA, bodyB, x1, y1, x2, y2, collideConnected) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return love.EdgeShape
function love.physics.newEdgeShape(x1, y1, x2, y2) end

---@param body love.Body
---@param shape love.Shape
---@param density? number
---@return love.Fixture
function love.physics.newFixture(body, shape, density) end

---@overload fun(bodyA: love.Body, bodyB: love.Body, xA: number, yA: number, xB: number, yB: number, collideConnected?: boolean): love.FrictionJoint
---@param bodyA love.Body
---@param bodyB love.Body
---@param x number
---@param y number
---@param collideConnected? boolean
---@return love.FrictionJoint
function love.physics.newFrictionJoint(bodyA, bodyB, x, y, collideConnected) end

---@param joint1 love.RevoluteJoint|love.PrismaticJoint
---@param joint2 love.RevoluteJoint|love.PrismaticJoint
---@param ratio? number
---@param collideConnected? boolean
---@return love.GearJoint
function love.physics.newGearJoint(joint1, joint2, ratio, collideConnected) end

---@param bodyA love.Body
---@param bodyB love.Body
---@param correctionFactor? number
---@param collideConnected? boolean
---@return love.MotorJoint
function love.physics.newMotorJoint(bodyA, bodyB, correctionFactor, collideConnected) end

---@param body love.Body
---@param x number
---@param y number
---@return love.MouseJoint
function love.physics.newMouseJoint(body, x, y) end

---@overload fun(x1: number, y1: number, x2: number, y2: number, x3: number, y3: number, ...: number): love.PolygonShape
---@param vertices number[]
---@return love.PolygonShape
function love.physics.newPolygonShape(vertices) end

---@overload fun(bodyA: love.Body, bodyB: love.Body, xA: number, yA: number, xB: number, yB: number, axisX: number, axisY: number, collideConnected?: boolean, referenceAngle?: number): love.PrismaticJoint
---@param bodyA love.Body
---@param bodyB love.Body
---@param x number
---@param y number
---@param axisX number
---@param axisY number
---@param collideConnected? boolean
---@return love.PrismaticJoint
function love.physics.newPrismaticJoint(bodyA, bodyB, x, y, axisX, axisY, collideConnected) end

---@param bodyA love.Body
---@param bodyB love.Body
---@param groundX1 number
---@param groundY1 number
---@param groundX2 number
---@param groundY2 number
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param ratio? number
---@param collideConnected? boolean
---@return love.PulleyJoint
function love.physics.newPulleyJoint(bodyA, bodyB, groundX1, groundY1, groundX2, groundY2, x1, y1, x2, y2, ratio, collideConnected) end

---@overload fun(x: number, y: number, width: number, height: number, angle?: number): love.PolygonShape
---@param width number
---@param height number
---@return love.PolygonShape
function love.physics.newRectangleShape(width, height) end

---@overload fun(bodyA: love.Body, bodyB: love.Body, xA: number, yA: number, xB: number, yB: number, collideConnected?: boolean, referenceAngle?: number): love.RevoluteJoint
---@param bodyA love.Body
---@param bodyB love.Body
---@param x number
---@param y number
---@param collideConnected? boolean
---@return love.RevoluteJoint
function love.physics.newRevoluteJoint(bodyA, bodyB, x, y, collideConnected) end

---@param bodyA love.Body
---@param bodyB love.Body
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param maxLength number
---@param collideConnected? boolean
---@return love.RopeJoint
function love.physics.newRopeJoint(bodyA, bodyB, x1, y1, x2, y2, maxLength, collideConnected) end

---@overload fun(bodyA: love.Body, bodyB: love.Body, xA: number, yA: number, xB: number, yB: number, collideConnected?: boolean, referenceAngle?: number): love.WeldJoint
---@param bodyA love.Body
---@param bodyB love.Body
---@param x number
---@param y number
---@param collideConnected? boolean
---@return love.WeldJoint
function love.physics.newWeldJoint(bodyA, bodyB, x, y, collideConnected) end

---@overload fun(bodyA: love.Body, bodyB: love.Body, xA: number, yA: number, xB: number, yB: number, axisX: number, axisY: number, collideConnected?: boolean): love.WheelJoint
---@param bodyA love.Body
---@param bodyB love.Body
---@param x number
---@param y number
---@param axisX number
---@param axisY number
---@param collideConnected? boolean
---@return love.WheelJoint
function love.physics.newWheelJoint(bodyA, bodyB, x, y, axisX, axisY, collideConnected) end

---@param gravityX? number
---@param gravityY? number
---@param sleep? boolean
---@return love.World
function love.physics.newWorld(gravityX, gravityY, sleep) end

---@param scale number
function love.physics.setMeter(scale) end

return love.physics
