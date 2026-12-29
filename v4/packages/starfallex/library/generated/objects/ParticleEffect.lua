---@meta

---@class ParticleEffect
local Methods = {}

function Methods:destroy() end

---@return boolean
function Methods:isFinished() end

---@return boolean
function Methods:isValid() end

function Methods:restart() end

---@param id number
---@param value Vector
function Methods:setControlPoint(id, value) end

---@param id number
---@param entity Entity
function Methods:setControlPointEntity(id, entity) end

---@param id number
---@param parentid number
function Methods:setControlPointParent(id, parentid) end

---@param id number
---@param value Vector
function Methods:setForwardVector(id, value) end

---@param id number
---@param value Vector
function Methods:setRightVector(id, value) end

---@param origin Vector
function Methods:setSortOrigin(origin) end

---@param id number
---@param value Vector
function Methods:setUpVector(id, value) end

function Methods:startEmission() end

function Methods:stopEmission() end
