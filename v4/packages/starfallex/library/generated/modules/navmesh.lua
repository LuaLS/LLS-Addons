---@meta

navmesh = {}

---@param pos Vector
---@param dir Vector
function navmesh.addWalkableSeed(pos, dir) end

function navmesh.beginGeneration() end

function navmesh.clearWalkableSeeds() end

---@param corner Vector
---@param opposite_corner Vector
---@return NavArea?
function navmesh.createNavArea(corner, opposite_corner) end

---@param pos Vector
---@param radius number
---@param stepdown number
---@param stepup number
---@return table
function navmesh.find(pos, radius, stepdown, stepup) end

---@return LockedNavArea[]
function navmesh.getAllNavAreas() end

---@return Vector
function navmesh.getGetEditCursorPosition() end

---@param pos Vector
---@return number, Vector
function navmesh.getGroundHeight(pos) end

---@return LockedNavArea?
function navmesh.getMarkedArea() end

---@param pos Vector
---@param limit number
---@return LockedNavArea?
function navmesh.getNavArea(pos, limit) end

---@param id number
---@return LockedNavArea?
function navmesh.getNavAreaByID(id) end

---@return number
function navmesh.getNavAreaCount() end

---@param pos Vector
---@param maxDist number
---@param checkLOS boolean
---@param checkGround boolean
---@return LockedNavArea?
function navmesh.getNearestNavArea(pos, maxDist, checkLOS, checkGround) end

---@return string
function navmesh.getPlayerSpawnName() end

---@return boolean
function navmesh.isGenerating() end

---@return boolean
function navmesh.isLoaded() end

function navmesh.load() end

function navmesh.reset() end

function navmesh.save() end

---@param area NavArea
function navmesh.setMarkedArea(area) end

---@param spawnPointClass string
function navmesh.setPlayerSpawnName(spawnPointClass) end
