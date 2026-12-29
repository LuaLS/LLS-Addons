---@meta

---@class Source: Object
local Methods = {}

---@return Source
function Methods:clone() end

---@return number, number, number
function Methods:getAbsorption() end

---@return number, number, number
function Methods:getCone() end

---@param unit? TimeUnit
---@return number
function Methods:getDuration(unit) end

---@return number, number
function Methods:getFalloff() end

---@return number, number
function Methods:getOcclusion() end

---@return number, number, number, number
function Methods:getOrientation() end

---@return number
function Methods:getPitch() end

---@return number, number, number, number, number, number, number
function Methods:getPose() end

---@return number, number, number
function Methods:getPosition() end

---@return number
function Methods:getRadius() end

---@return number, ReverbMode
function Methods:getReverb() end

---@return Sound
function Methods:getSound() end

---@return number
function Methods:getSpatialization() end

---@param units? VolumeUnit
---@return number
function Methods:getVolume(units) end

---@return boolean
function Methods:isLooping() end

---@return boolean
function Methods:isPlaying() end

---@return boolean
function Methods:isSpatial() end

function Methods:pause() end

---@return boolean
function Methods:play() end

---@param position number
---@param unit? TimeUnit
function Methods:seek(position, unit) end

---@overload fun(enable: boolean)
---@param low number
---@param mid number
---@param high number
function Methods:setAbsorption(low, mid, high) end

---@overload fun(enable: boolean)
---@param innerAngle number
---@param outerAngle number
---@param outerVolume number
function Methods:setCone(innerAngle, outerAngle, outerVolume) end

---@overload fun(enable: boolean)
---@param minDistance number
---@param minVolume number
function Methods:setFalloff(minDistance, minVolume) end

---@param loop boolean
function Methods:setLooping(loop) end

---@overload fun(enable: boolean)
---@param rays number
---@param transmissionRays number
function Methods:setOcclusion(rays, transmissionRays) end

---@overload fun(orientation: quaternion)
---@param angle number
---@param ax number
---@param ay number
---@param az number
function Methods:setOrientation(angle, ax, ay, az) end

---@param pitch number
function Methods:setPitch(pitch) end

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

---@param radius number
function Methods:setRadius(radius) end

---@overload fun(enable: boolean)
---@param level number
---@param mode ReverbMode
function Methods:setReverb(level, mode) end

---@overload fun(enable: boolean)
---@param spatialization number
function Methods:setSpatialization(spatialization) end

---@param volume number
---@param units? VolumeUnit
function Methods:setVolume(volume, units) end

function Methods:stop() end

---@param unit? TimeUnit
---@return number
function Methods:tell(unit) end
