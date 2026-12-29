---@meta

lovr.physics = {}

---@overload fun(colliderA: Collider, colliderB: Collider, anchor: vector): BallJoint
---@param colliderA Collider
---@param colliderB Collider
---@param x number
---@param y number
---@param z number
---@return BallJoint
function lovr.physics.newBallJoint(colliderA, colliderB, x, y, z) end

---@param width? number
---@param height? number
---@param depth? number
---@return BoxShape
function lovr.physics.newBoxShape(width, height, depth) end

---@param radius? number
---@param length? number
---@return CapsuleShape
function lovr.physics.newCapsuleShape(radius, length) end

---@overload fun(colliderA: Collider, colliderB: Collider, anchor: vector, axis: vector): ConeJoint
---@param colliderA Collider
---@param colliderB Collider
---@param x number
---@param y number
---@param z number
---@param ax number
---@param ay number
---@param az number
---@return ConeJoint
function lovr.physics.newConeJoint(colliderA, colliderB, x, y, z, ax, ay, az) end

---@overload fun(object: ModelData|Mesh, scale?: vector): ConvexShape
---@overload fun(template: ConvexShape, scale?: vector): ConvexShape
---@param points table
---@param scale? vector
---@return ConvexShape
function lovr.physics.newConvexShape(points, scale) end

---@param radius? number
---@param length? number
---@return CylinderShape
function lovr.physics.newCylinderShape(radius, length) end

---@overload fun(colliderA: Collider, colliderB: Collider, first: vector, second: vector): DistanceJoint
---@param colliderA Collider
---@param colliderB Collider
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@return DistanceJoint
function lovr.physics.newDistanceJoint(colliderA, colliderB, x1, y1, z1, x2, y2, z2) end

---@overload fun(colliderA: Collider, colliderB: Collider, anchor: vector, axis: vector): HingeJoint
---@param colliderA Collider
---@param colliderB Collider
---@param x number
---@param y number
---@param z number
---@param ax number
---@param ay number
---@param az number
---@return HingeJoint
function lovr.physics.newHingeJoint(colliderA, colliderB, x, y, z, ax, ay, az) end

---@overload fun(object: ModelData|Mesh, scale?: vector): MeshShape
---@overload fun(template: MeshShape, scale?: vector): MeshShape
---@param vertices table
---@param indices table
---@param scale? vector
---@return MeshShape
function lovr.physics.newMeshShape(vertices, indices, scale) end

---@overload fun(colliderA: Collider, colliderB: Collider, axis: vector): SliderJoint
---@param colliderA Collider
---@param colliderB Collider
---@param ax number
---@param ay number
---@param az number
---@return SliderJoint
function lovr.physics.newSliderJoint(colliderA, colliderB, ax, ay, az) end

---@param radius? number
---@return SphereShape
function lovr.physics.newSphereShape(radius) end

---@overload fun(scale: number, heightmap: Image, stretch?: number): TerrainShape
---@overload fun(scale: number, callback: fun(x:number,z:number):number, samples?: number): TerrainShape
---@param scale number
---@return TerrainShape
function lovr.physics.newTerrainShape(scale) end

---@param colliderA Collider
---@param colliderB Collider
---@return WeldJoint
function lovr.physics.newWeldJoint(colliderA, colliderB) end

---@param settings? Lovr.Physics.NewWorld.Settings
---@return World
function lovr.physics.newWorld(settings) end
