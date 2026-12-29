---@meta

---@class ParticleEmitter
local Methods = {}

---@param material Material
---@param position Vector
---@param startSize number
---@param endSize number
---@param startLength number
---@param endLength number
---@param startAlpha number
---@param endAlpha number
---@param dieTime number
---@return Particle
function Methods:add(material, position, startSize, endSize, startLength, endLength, startAlpha, endAlpha, dieTime) end

function Methods:destroy() end

function Methods:draw() end

---@return number
function Methods:getNumActiveParticles() end

---@return number
function Methods:getParticlesLeft() end

---@return Vector
function Methods:getPos() end

---@return boolean
function Methods:is3D() end

---@return boolean
function Methods:isValid() end

---@param mins Vector
---@param maxs Vector
function Methods:setBBox(mins, maxs) end

---@param distanceMin number
---@param distanceMax number
function Methods:setNearClip(distanceMin, distanceMax) end

---@param noDraw boolean
function Methods:setNoDraw(noDraw) end

---@param radius number
function Methods:setParticleCullRadius(radius) end

---@param position Vector
function Methods:setPos(position) end
