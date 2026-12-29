---@meta

constraint = {}

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param force number
---@param torque number
---@param minX number
---@param minY number
---@param minZ number
---@param maxX number
---@param maxY number
---@param maxZ number
---@param frictionX number
---@param frictionY number
---@param frictionZ number
---@param rotationOnly? number
---@param noCollide? number
---@return Entity|false
function constraint.AdvBallsocket(first, second, bone1, bone2, point1, point2, force, torque, minX, minY, minZ, maxX, maxY, maxZ, frictionX, frictionY, frictionZ, rotationOnly, noCollide) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param force number
---@param torque number
---@param friction number
---@param noCollide? number
---@param axis? Vector
---@param dontAddTable? boolean
---@return Entity|false
function constraint.Axis(first, second, bone1, bone2, point1, point2, force, torque, friction, noCollide, axis, dontAddTable) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param position Vector
---@param force number
---@param torque number
---@param noCollide? number
---@return Entity|false
function constraint.Ballsocket(first, second, bone1, bone2, position, force, torque, noCollide) end

---@param entity Entity
---@param bone number
---@return boolean
function constraint.CanConstrain(entity, bone) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param constant number
---@param damping number
---@param relative number
---@param material string
---@param width number
---@param stretchOnly? boolean|number
---@param color? Color
---@return ...([Entity,Entity?]|[false,nil]|[nil,nil])
function constraint.Elastic(first, second, bone1, bone2, point1, point2, constant, damping, relative, material, width, stretchOnly, color) end

---@param entity Entity
---@param kind string
---@return table?
function constraint.FindConstraint(entity, kind) end

---@param entity Entity
---@param kind string
---@return Entity
function constraint.FindConstraintEntity(entity, kind) end

---@param entity Entity
---@param kind string
---@return table
function constraint.FindConstraints(entity, kind) end

---@param entity Entity
---@param result? table
---@return table?
function constraint.GetAllConstrainedEntities(entity, result) end

---@param entity Entity
---@return table
function constraint.GetTable(entity) end

---@param entity Entity
---@return boolean
function constraint.HasConstraints(entity) end

---@param entity Entity
---@param angle Angle
---@param bone number
---@param limit number
---@return Entity|false
function constraint.Keepupright(entity, angle, bone, limit) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param friction number
---@param torque number
---@param forceTime number
---@param noCollide? number
---@param toggle? boolean
---@param player? Player
---@param forceLimit? number
---@param forward? number
---@param reverse? number
---@param direction? number
---@param axis? Vector
---@return ...([Entity,Entity]|[false,nil])
function constraint.Motor(first, second, bone1, bone2, point1, point2, friction, torque, forceTime, noCollide, toggle, player, forceLimit, forward, reverse, direction, axis) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param disableOnRemove? boolean
---@return Entity|false|nil
function constraint.NoCollide(first, second, bone1, bone2, disableOnRemove) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param world1 Vector
---@param world2 Vector
---@param force number
---@param rigid boolean
---@param width number
---@param material string
---@param color? Color
---@return ...([Entity,Entity?,Entity?,Entity?]|[false,nil,nil,nil])
function constraint.Pulley(first, second, bone1, bone2, point1, point2, world1, world2, force, rigid, width, material, color) end

---@param entity Entity
---@return ...([boolean,number]|[nil,nil])
function constraint.RemoveAll(entity) end

---@param entity Entity
---@param kind string
---@return ...([boolean,number]|[nil,nil])
function constraint.RemoveConstraints(entity, kind) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param length number
---@param extra number
---@param force number
---@param width number
---@param material string
---@param rigid? boolean
---@param color? Color
---@return ...([Entity,Entity?]|[false,nil]|[nil,nil])
function constraint.Rope(first, second, bone1, bone2, point1, point2, length, extra, force, width, material, rigid, color) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param width number
---@param material? string
---@param color? Color
---@return ...([Entity,Entity?]|[false,nil]|[nil,nil])
function constraint.Slider(first, second, bone1, bone2, point1, point2, width, material, color) end

---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param force number
---@param noCollide? boolean
---@param deleteOnBreak? boolean
---@return Entity|false
function constraint.Weld(first, second, bone1, bone2, force, noCollide, deleteOnBreak) end

---@param first Entity
---@param second Entity
---@param kind string
---@param bone1 number
---@param bone2 number
---@return Entity?
function constraint.Find(first, second, kind, bone1, bone2) end

---@param entity Entity
function constraint.ForgetConstraints(entity) end

---@param player Player
---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param width number
---@param forward number
---@param reverse number
---@param forwardSpeed number
---@param reverseSpeed number
---@param material string
---@param toggle? boolean
---@param color? Color
---@return ...([Entity,Entity?,Entity]|[false,nil,nil]|[nil,nil,nil])
function constraint.Winch(player, first, second, bone1, bone2, point1, point2, width, forward, reverse, forwardSpeed, reverseSpeed, material, toggle, color) end

---@param player Player
---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param minLength number
---@param maxLength number
---@param width number
---@param key number
---@param fixed number
---@param speed number
---@param material string
---@param toggle? boolean
---@param color? Color
---@return ...([Entity,Entity?,Entity,Entity?]|[Entity,Entity,nil,nil]|[false,nil,nil,nil]|[nil,nil,nil,nil])
function constraint.Hydraulic(player, first, second, bone1, bone2, point1, point2, minLength, maxLength, width, key, fixed, speed, material, toggle, color) end

---@param player Player
---@param first Entity
---@param second Entity
---@param bone1 number
---@param bone2 number
---@param point1 Vector
---@param point2 Vector
---@param length1 number
---@param length2 number
---@param width number
---@param key number
---@param fixed number
---@param period number
---@param amplitude number
---@param startOn boolean
---@param material string
---@param color? Color
---@return ...([Entity,Entity?,Entity,Entity?]|[false,nil,nil,nil])
function constraint.Muscle(player, first, second, bone1, bone2, point1, point2, length1, length2, width, key, fixed, period, amplitude, startOn, material, color) end

---@param first Entity
---@param joint Entity
---@param second? Entity
---@param third? Entity
---@param fourth? Entity
function constraint.AddConstraintTable(first, joint, second, third, fourth) end

---@param first Entity
---@param joint Entity
---@param second? Entity
---@param third? Entity
---@param fourth? Entity
function constraint.AddConstraintTableNoDelete(first, joint, second, third, fourth) end

---@param position Vector
---@return ...([Entity,PhysObj,0,Vector]|[nil,nil,nil,nil])
function constraint.CreateStaticAnchorPoint(position) end

---@param position Vector
---@param width number
---@param material string|nil
---@param joint Entity|nil
---@param first Entity
---@param point1 Vector
---@param bone1 number
---@param second Entity
---@param point2 Vector
---@param bone2 number
---@param properties? table
---@return Entity?
function constraint.CreateKeyframeRope(position, width, material, joint, first, point1, bone1, second, point2, bone2, properties) end
