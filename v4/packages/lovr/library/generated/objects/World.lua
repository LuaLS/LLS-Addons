---@meta

---@class World: Object
local Methods = {}

function Methods:destroy() end

---@param tag1 string
---@param tag2 string
function Methods:disableCollisionBetween(tag1, tag2) end

---@param tag1 string
---@param tag2 string
function Methods:enableCollisionBetween(tag1, tag2) end

---@deprecated
---@return number, number
function Methods:getAngularDamping() end

---@return Lovr.Physics.World.GetCallbacks.Callbacks
function Methods:getCallbacks() end

---@return number
function Methods:getColliderCount() end

---@return Collider[]
function Methods:getColliders() end

---@return number, number, number
function Methods:getGravity() end

---@return number
function Methods:getJointCount() end

---@return Joint[]
function Methods:getJoints() end

---@deprecated
---@return number, number
function Methods:getLinearDamping() end

---@deprecated
---@return number
function Methods:getResponseTime() end

---@deprecated
---@return number
function Methods:getStepCount() end

---@return string[]
function Methods:getTags() end

---@deprecated
---@return number
function Methods:getTightness() end

---@param alpha number
function Methods:interpolate(alpha) end

---@param tag1 string
---@param tag2 string
---@return boolean
function Methods:isCollisionEnabledBetween(tag1, tag2) end

---@return boolean
function Methods:isDestroyed() end

---@deprecated
---@return boolean
function Methods:isSleepingAllowed() end

---@overload fun(position: vector, size: vector): Collider
---@param x? number
---@param y? number
---@param z? number
---@param width? number
---@param height? number
---@param depth? number
---@return Collider
function Methods:newBoxCollider(x, y, z, width, height, depth) end

---@overload fun(position: vector, radius?: number, length?: number): Collider
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param length? number
---@return Collider
function Methods:newCapsuleCollider(x, y, z, radius, length) end

---@overload fun(position: vector): Collider
---@param x number
---@param y number
---@param z number
---@return Collider
function Methods:newCollider(x, y, z) end

---@overload fun(position: vector, points: table, scale?: number): Collider
---@overload fun(x?: number, y?: number, z?: number, modelData: ModelData, scale?: number): Collider
---@overload fun(position: vector, modelData: ModelData, scale?: number): Collider
---@overload fun(x?: number, y?: number, z?: number, mesh: Mesh, scale?: number): Collider
---@overload fun(position: vector, mesh: Mesh, scale?: number): Collider
---@overload fun(x?: number, y?: number, z?: number, template: ConvexShape, scale?: number): Collider
---@overload fun(position: vector, template: ConvexShape, scale?: number): Collider
---@param x? number
---@param y? number
---@param z? number
---@param points table
---@param scale? number
---@return Collider
function Methods:newConvexCollider(x, y, z, points, scale) end

---@overload fun(position: vector, radius?: number, length?: number): Collider
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@param length? number
---@return Collider
function Methods:newCylinderCollider(x, y, z, radius, length) end

---@overload fun(modelData: ModelData): Collider
---@overload fun(mesh: Mesh): Collider
---@overload fun(template: MeshShape): Collider
---@param vertices table
---@param indices table
---@return Collider
function Methods:newMeshCollider(vertices, indices) end

---@overload fun(position: vector, radius?: number): Collider
---@param x? number
---@param y? number
---@param z? number
---@param radius? number
---@return Collider
function Methods:newSphereCollider(x, y, z, radius) end

---@overload fun(scale: number, heightmap: Image, stretch?: number): Collider
---@overload fun(scale: number, callback: fun(x:number,z:number):number, samples?: number): Collider
---@param scale number
---@return Collider
function Methods:newTerrainCollider(scale) end

---@overload fun(shape: Shape, position: vector, orientation: quaternion, maxDistance?: number, filter?: string): (...([Collider,Shape,number,number,number,number,number,number,number?]|[nil,nil,nil,nil,nil,nil,nil,nil,nil]))
---@overload fun(shape: Shape, x: number, y: number, z: number, angle: number, ax: number, ay: number, az: number, maxDistance: number|nil, filter: string|nil, callback: Lovr.OverlapCallback)
---@overload fun(shape: Shape, position: vector, orientation: quaternion, maxDistance: number|nil, filter: string|nil, callback: Lovr.OverlapCallback)
---@param shape Shape
---@param x number
---@param y number
---@param z number
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@param maxDistance? number
---@param filter? string
---@return ...([Collider,Shape,number,number,number,number,number,number,number?]|[nil,nil,nil,nil,nil,nil,nil,nil,nil])
function Methods:overlapShape(shape, x, y, z, angle, ax, ay, az, maxDistance, filter) end

---@overload fun(position: vector, size: vector, filter?: string): Collider?
---@overload fun(x: number, y: number, z: number, width: number, height: number, depth: number, filter: string|nil, callback: fun(collider:Collider):boolean)
---@overload fun(position: vector, size: vector, filter: string|nil, callback: fun(collider:Collider):boolean)
---@param x number
---@param y number
---@param z number
---@param width number
---@param height number
---@param depth number
---@param filter? string
---@return Collider?
function Methods:queryBox(x, y, z, width, height, depth, filter) end

---@overload fun(position: vector, radius: number, filter?: string): Collider?
---@overload fun(x: number, y: number, z: number, radius: number, filter: string|nil, callback: fun(collider:Collider):boolean)
---@overload fun(position: vector, radius: number, filter: string|nil, callback: fun(collider:Collider):boolean)
---@param x number
---@param y number
---@param z number
---@param radius number
---@param filter? string
---@return Collider?
function Methods:querySphere(x, y, z, radius, filter) end

---@overload fun(origin: vector, endpoint: vector, filter?: string): (...([Collider,Shape,number,number,number,number,number,number,number?,number]|[nil,nil,nil,nil,nil,nil,nil,nil,nil,nil]))
---@overload fun(x1: number, y1: number, z1: number, x2: number, y2: number, z2: number, filter: string|nil, callback: Lovr.CastCallback)
---@overload fun(origin: vector, endpoint: vector, filter: string|nil, callback: Lovr.CastCallback)
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param filter? string
---@return ...([Collider,Shape,number,number,number,number,number,number,number?,number]|[nil,nil,nil,nil,nil,nil,nil,nil,nil,nil])
function Methods:raycast(x1, y1, z1, x2, y2, z2, filter) end

---@deprecated
---@param damping number
---@param threshold? number
function Methods:setAngularDamping(damping, threshold) end

---@param callbacks? Lovr.Physics.World.SetCallbacks.Callbacks
function Methods:setCallbacks(callbacks) end

---@overload fun(gravity: vector)
---@param xg number
---@param yg number
---@param zg number
function Methods:setGravity(xg, yg, zg) end

---@deprecated
---@param damping number
---@param threshold? number
function Methods:setLinearDamping(damping, threshold) end

---@deprecated
---@param responseTime number
function Methods:setResponseTime(responseTime) end

---@deprecated
---@param allowed boolean
function Methods:setSleepingAllowed(allowed) end

---@deprecated
---@param steps number
function Methods:setStepCount(steps) end

---@deprecated
---@param tightness number
function Methods:setTightness(tightness) end

---@overload fun(shape: Shape, position: vector, destination: vector, orientation: quaternion, filter?: string): (...([Collider,Shape,number,number,number,number,number,number,number?,number]|[nil,nil,nil,nil,nil,nil,nil,nil,nil,nil]))
---@overload fun(shape: Shape, x1: number, y1: number, z1: number, x2: number, y2: number, z2: number, angle: number, ax: number, ay: number, az: number, filter: string|nil, callback: Lovr.CastCallback)
---@overload fun(shape: Shape, position: vector, destination: vector, orientation: quaternion, filter: string|nil, callback: Lovr.CastCallback)
---@param shape Shape
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param angle number
---@param ax number
---@param ay number
---@param az number
---@param filter? string
---@return ...([Collider,Shape,number,number,number,number,number,number,number?,number]|[nil,nil,nil,nil,nil,nil,nil,nil,nil,nil])
function Methods:shapecast(shape, x1, y1, z1, x2, y2, z2, angle, ax, ay, az, filter) end

---@param dt number
function Methods:update(dt) end
