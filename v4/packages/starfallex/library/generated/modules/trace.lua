---@meta

trace = {}

---@param viewAngles Angle
---@param viewFOV number
---@param x number
---@param y number
---@param screenWidth number
---@param screenHeight number
---@return Vector
function trace.aimVector(viewAngles, viewFOV, x, y, screenWidth, screenHeight) end

---@return boolean
function trace.canCreateDecal() end

---@param name string
---@param start Vector
---@param endpos Vector
---@param filter? Entity|table
function trace.decal(name, start, endpos, filter) end

---@param material Material
---@param ent Entity
---@param position Vector
---@param normal Vector
---@param color Color
---@param w number
---@param h number
function trace.decalEx(material, ent, position, normal, color, w, h) end

---@return number
function trace.decalsLeft() end

---@param start Vector
---@param endpos Vector
---@param minbox Vector
---@param maxbox Vector
---@param filter? Entity|table|function
---@param mask? number
---@param colgroup? number
---@param ignworld? boolean
---@param whitelist? boolean
---@return Starfall.TraceResult
function trace.hull(start, endpos, minbox, maxbox, filter, mask, colgroup, ignworld, whitelist) end

---@param rayStart Vector
---@param rayDelta Vector
---@param boxOrigin Vector
---@param boxAngles Angle
---@param boxMins Vector
---@param boxMaxs Vector
---@return Vector?, Vector?, number?
function trace.intersectRayWithOBB(rayStart, rayDelta, boxOrigin, boxAngles, boxMins, boxMaxs) end

---@param rayStart Vector
---@param rayDelta Vector
---@param planeOrigin Vector
---@param planeNormal Vector
---@return Vector?
function trace.intersectRayWithPlane(rayStart, rayDelta, planeOrigin, planeNormal) end

---@param boxMins Vector
---@param boxMaxs Vector
---@param spherePos Vector
---@param sphereRadius number
---@return boolean
function trace.isBoxIntersectingSphere(boxMins, boxMaxs, spherePos, sphereRadius) end

---@param start Vector
---@param endpos Vector
---@param filter? Entity|table|function
---@param mask? number
---@param colgroup? number
---@param ignworld? boolean
---@param whitelist? boolean
---@return Starfall.TraceResult
function trace.line(start, endpos, filter, mask, colgroup, ignworld, whitelist) end

---@param position Vector
---@return number
function trace.pointContents(position) end

---@param pos Vector
---@param distance number
---@param limit? number
function trace.removeDecalsAt(pos, distance, limit) end
