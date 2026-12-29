---@meta

constraint = {}

---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param v1 Vector
---@param v2 Vector
---@param force_lim? number
---@param torque_lim? number
---@param friction? number
---@param nocollide? boolean
---@param laxis? Vector
---@return Constraint
function constraint.axis(e1, e2, bone1, bone2, v1, v2, force_lim, torque_lim, friction, nocollide, laxis) end

---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param pos Vector
---@param force_lim? number
---@param torque_lim? number
---@param nocollide? boolean
---@return Constraint
function constraint.ballsocket(e1, e2, bone1, bone2, pos, force_lim, torque_lim, nocollide) end

---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param v1 Vector
---@param v2 Vector
---@param force_lim? number
---@param torque_lim? number
---@param minv? Vector
---@param maxv? Vector
---@param frictionv? Vector
---@param rotateonly? boolean
---@param nocollide? boolean
---@return Constraint
function constraint.ballsocketadv(e1, e2, bone1, bone2, v1, v2, force_lim, torque_lim, minv, maxv, frictionv, rotateonly, nocollide) end

---@param e Entity
function constraint.breakAll(e) end

---@param e Entity
---@param typename string
function constraint.breakType(e, typename) end

---@return number
function constraint.constraintsLeft() end

---@param index number
---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param v1 Vector
---@param v2 Vector
---@param const? number
---@param damp? number
---@param rdamp? number
---@param width? number
---@param stretch? boolean
---@return Constraint
function constraint.elastic(index, e1, e2, bone1, bone2, v1, v2, const, damp, rdamp, width, stretch) end

---@param ent Entity
---@return table
function constraint.getTable(ent) end

---@param e Entity
---@param ang Angle
---@param bone number
---@param lim number
---@return Constraint
function constraint.keepupright(e, ang, bone, lim) end

---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@return Constraint
function constraint.nocollide(e1, e2, bone1, bone2) end

function constraint.removeAll() end

---@param index number
---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param v1 Vector
---@param v2 Vector
---@param length? number
---@param addlength? number
---@param force_lim? number
---@param width? number
---@param materialName? string
---@param rigid? boolean
---@param color? Color
---@return Constraint
function constraint.rope(index, e1, e2, bone1, bone2, v1, v2, length, addlength, force_lim, width, materialName, rigid, color) end

---@param on boolean
function constraint.setConstraintClean(on) end

---@param index number
---@param e Entity
---@param constant number
---@return Constraint
function constraint.setElasticConstant(index, e, constant) end

---@param index number
---@param e Entity
---@param damping number
---@return Constraint
function constraint.setElasticDamping(index, e, damping) end

---@param index number
---@param e Entity
---@param length number
---@return Constraint
function constraint.setElasticLength(index, e, length) end

---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param v1 Vector
---@param v2 Vector
---@param width? number
---@return Constraint
function constraint.slider(e1, e2, bone1, bone2, v1, v2, width) end

---@param e1 Entity
---@param e2 Entity
---@param bone1? number
---@param bone2? number
---@param force_lim? number
---@param nocollide? boolean
---@return Constraint
function constraint.weld(e1, e2, bone1, bone2, force_lim, nocollide) end
