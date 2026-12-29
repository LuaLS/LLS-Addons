---@meta

---@class ProjectedTexture
local Methods = {}

---@return Angle
function Methods:getAngles() end

---@return number
function Methods:getBrightness() end

---@return Color
function Methods:getColor() end

---@return number
function Methods:getConstantAttenuation() end

---@return boolean
function Methods:getEnableShadows() end

---@return number
function Methods:getFarZ() end

---@return number
function Methods:getHorizontalFOV() end

---@return boolean
function Methods:getLightWorld() end

---@return number
function Methods:getLinearAttentuation() end

---@return number
function Methods:getNearZ() end

---@return boolean
function Methods:getNoCull() end

---@return boolean, number, number, number, number
function Methods:getOrthographic() end

---@return Vector
function Methods:getPos() end

---@return number
function Methods:getQuadraticAttentuation() end

---@return number
function Methods:getShadowDepthBias() end

---@return number
function Methods:getShadowFilter() end

---@return number
function Methods:getShadowSlopeScaleDepthBias() end

---@return Entity
function Methods:getTargetEntity() end

---@return number
function Methods:getTextureFrame() end

---@return number
function Methods:getVerticalFOV() end

---@return boolean
function Methods:isValid() end

function Methods:remove() end

---@param ang Angle
function Methods:setAngles(ang) end

---@param brightness number
function Methods:setBrightness(brightness) end

---@param col Color
function Methods:setColor(col) end

---@param attenuation number
function Methods:setConstantAttenuation(attenuation) end

---@param enabled boolean
function Methods:setEnableShadows(enabled) end

---@param fov number
function Methods:setFOV(fov) end

---@param farZ number
function Methods:setFarZ(farZ) end

---@param fov number
function Methods:setHorizontalFOV(fov) end

---@param enable boolean
function Methods:setLightWorld(enable) end

---@param attenuation number
function Methods:setLinearAttenuation(attenuation) end

---@param nearZ number
function Methods:setNearZ(nearZ) end

---@param enable boolean
function Methods:setNoCull(enable) end

---@param orthographic boolean
---@param left number
---@param top number
---@param right number
---@param bottom number
function Methods:setOrthographic(orthographic, left, top, right, bottom) end

---@param pos Vector
function Methods:setPos(pos) end

---@param attenuation number
function Methods:setQuadraticAttenuation(attenuation) end

---@param bias number
function Methods:setShadowDepthBias(bias) end

---@param filter number
function Methods:setShadowFilter(filter) end

---@param bias number
function Methods:setShadowSlopeScaleDepthBias(bias) end

---@param ent Entity
function Methods:setTargetEntity(ent) end

---@param texture string
function Methods:setTexture(texture) end

---@param frame number
function Methods:setTextureFrame(frame) end

---@param name string
function Methods:setTextureRenderTarget(name) end

---@param fov number
function Methods:setVerticalFOV(fov) end

function Methods:update() end
