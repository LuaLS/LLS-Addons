---@meta

---@class NavArea: LockedNavArea
local Methods = {}

---@param pos Vector
---@param flags? number
function Methods:addHidingSpot(pos, flags) end

function Methods:addToClosedList() end

function Methods:addToOpenList() end

function Methods:clearSearchLists() end

---@param other NavArea
function Methods:connectTo(other) end

---@param other NavArea
function Methods:disconnect(other) end

---@param corner number
function Methods:placeOnGround(corner) end

---@return NavArea
function Methods:popOpenList() end

function Methods:remove() end

function Methods:removeFromClosedList() end

---@param attributes number
function Methods:setAttributes(attributes) end

---@param corner number
---@param pos Vector
function Methods:setCorner(corner, pos) end

---@param cost number
function Methods:setCostSoFar(cost) end

---@param parent NavArea
---@param how number
function Methods:setParent(parent, how) end

---@param place? string
---@return boolean
function Methods:setPlace(place) end

---@param cost number
function Methods:setTotalCost(cost) end

function Methods:updateOnOpenList() end
