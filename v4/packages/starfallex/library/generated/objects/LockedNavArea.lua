---@meta

---@class LockedNavArea
local Methods = {}

---@param other NavArea
---@return number
function Methods:computeAdjacentConnectionHeightChange(other) end

---@param pos Vector
---@return number
function Methods:computeDirection(pos) end

---@param other NavArea
---@return number
function Methods:computeGroundHeightChange(other) end

---@param v Vector
---@return boolean
function Methods:contains(v) end

---@return table
function Methods:getAdjacentAreas() end

---@param navDir number
---@return table
function Methods:getAdjacentAreasAtSide(navDir) end

---@return number
function Methods:getAdjacentCount() end

---@param navDir number
---@return number
function Methods:getAdjacentCountAtSide(navDir) end

---@return number
function Methods:getAttributes() end

---@return Vector
function Methods:getCenter() end

---@param pos Vector
---@return Vector
function Methods:getClosestPointOnArea(pos) end

---@param cornerId number
---@return Vector
function Methods:getCorner(cornerId) end

---@return number
function Methods:getCostSoFar() end

---@return table
function Methods:getExposedSpots() end

---@return table
function Methods:getExtentInfo() end

---@param type? number
---@return table
function Methods:getHidingSpots(type) end

---@return number
function Methods:getID() end

---@return table
function Methods:getIncomingConnections() end

---@param navDir number
---@return table
function Methods:getIncomingConnectionsAtSide(navDir) end

---@return NavArea
function Methods:getParent() end

---@return number
function Methods:getParentHow() end

---@return string
function Methods:getPlace() end

---@param navDir number
---@return NavArea
function Methods:getRandomAdjacentAreaAtSide(navDir) end

---@return Vector
function Methods:getRandomPoint() end

---@return number
function Methods:getSizeX() end

---@return number
function Methods:getSizeY() end

---@return number
function Methods:getTotalCost() end

---@return table
function Methods:getVisibleAreas() end

---@param pos Vector
---@return number
function Methods:getZ(pos) end

---@param attributes number
---@return boolean
function Methods:hasAttributes(attributes) end

---@param teamID? number
---@param ignoreNavBlockers? boolean
---@return boolean
function Methods:isBlocked(teamID, ignoreNavBlockers) end

---@return boolean
function Methods:isClosed() end

---@param area NavArea
---@return boolean
function Methods:isCompletelyVisible(area) end

---@param other NavArea
---@return boolean
function Methods:isConnected(other) end

---@param other NavArea
---@param navDirType number
---@return boolean
function Methods:isConnectedAtSide(other, navDirType) end

---@param other NavArea
---@return boolean
function Methods:isCoplanar(other) end

---@return boolean
function Methods:isFlat() end

---@return boolean
function Methods:isOpen() end

---@return boolean
function Methods:isOpenListEmpty() end

---@param pos Vector
---@param tolerance? number
---@return number
function Methods:isOverlapping(pos, tolerance) end

---@param area NavArea
---@return boolean
function Methods:isOverlappingArea(area) end

---@param pos Vector
---@param ignoreEnt? Entity
---@return boolean
function Methods:isPartiallyVisible(pos, ignoreEnt) end

---@param area NavArea
---@return boolean
function Methods:isPotentiallyVisible(area) end

---@return boolean
function Methods:isRoughlySquare() end

---@return boolean
function Methods:isUnderwater() end

---@return boolean
function Methods:isValid() end

---@param pos Vector
---@return boolean, Vector
function Methods:isVisible(pos) end
