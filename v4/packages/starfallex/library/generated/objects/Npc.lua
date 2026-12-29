---@meta

---@class Npc: Entity
local Methods = {}

---@param ent Entity
---@param disp string
---@param priority number
function Methods:addEntityRelationship(ent, disp, priority) end

---@param str string
function Methods:addRelationship(str) end

function Methods:attackMelee() end

function Methods:attackRange() end

---@return Entity
function Methods:getEnemy() end

---@param ent Entity
---@return string
function Methods:getRelationship(ent) end

---@param wep string
function Methods:giveWeapon(wep) end

---@param vec Vector
function Methods:goRun(vec) end

---@param vec Vector
function Methods:goWalk(vec) end

---@return boolean
function Methods:isLagCompensated() end

---@param ent Entity
function Methods:setEnemy(ent) end

---@param compensate boolean
function Methods:setLagCompensated(compensate) end

function Methods:stop() end
