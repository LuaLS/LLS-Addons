---@meta

navmesh = {}

---@return boolean
function navmesh.IsLoaded() end

---@return boolean
function navmesh.IsGenerating() end

---@return boolean
function navmesh.IsAnalyzed() end

---@return CNavArea[]
function navmesh.GetAllNavAreas() end

---@return number
function navmesh.GetNavAreaCount() end

---@param position Vector
---@param beneathLimit number
---@return CNavArea
function navmesh.GetNavArea(position, beneathLimit) end

---@param id number
---@return CNavArea
function navmesh.GetNavAreaByID(id) end

---@param position Vector
---@param anyZ? boolean
---@param maxDistance? number
---@param checkLOS? boolean
---@param checkGround? boolean
---@param teamId? number
---@return CNavArea
function navmesh.GetNearestNavArea(position, anyZ, maxDistance, checkLOS, checkGround, teamId) end

---@param position Vector
---@return number?
function navmesh.GetGroundHeight(position) end

---@param origin Vector
---@param radius number
---@param stepUp number
---@param stepDown number
---@return CNavArea[]
function navmesh.Find(origin, radius, stepUp, stepDown) end

---@param mins Vector
---@param maxs Vector
---@return CNavArea[]
function navmesh.FindInBox(mins, maxs) end

---@return CNavLadder[]
function navmesh.GetAllNavLadders() end

---@param id number
---@return CNavLadder
function navmesh.GetNavLadderByID(id) end

---@param firstCorner Vector
---@param oppositeCorner Vector
---@return CNavArea
function navmesh.CreateNavArea(firstCorner, oppositeCorner) end

---@param position Vector
---@param normal Vector
function navmesh.AddWalkableSeed(position, normal) end

function navmesh.ClearWalkableSeeds() end

function navmesh.BeginGeneration() end

function navmesh.Reset() end

function navmesh.Load() end

function navmesh.Save() end

---@class CNavArea
local CNavArea = {}

---@return boolean
function CNavArea:IsValid() end

---@return number
function CNavArea:GetID() end

---@return Vector
function CNavArea:GetCenter() end

---@param corner number
---@return Vector
function CNavArea:GetCorner(corner) end

---@return number
function CNavArea:GetSizeX() end

---@return number
function CNavArea:GetSizeY() end

---@param position Vector
---@return number
function CNavArea:GetZ(position) end

---@param position Vector
---@return Vector
function CNavArea:GetClosestPointOnArea(position) end

---@return Vector
function CNavArea:GetRandomPoint() end

---@return CNavArea[]
function CNavArea:GetAdjacentAreas() end

---@param side number
---@return CNavArea[]
function CNavArea:GetAdjacentAreasAtSide(side) end

---@return number
function CNavArea:GetAdjacentCount() end

---@return CNavArea[]
function CNavArea:GetIncomingConnections() end

---@param kinds? number
---@return Vector[]
function CNavArea:GetHidingSpots(kinds) end

---@return CNavLadder[]
function CNavArea:GetLadders() end

---@return number
function CNavArea:GetAttributes() end

---@param attributes number
---@return boolean
function CNavArea:HasAttributes(attributes) end

---@param attributes number
function CNavArea:SetAttributes(attributes) end

---@return string
function CNavArea:GetPlace() end

---@return CNavArea
function CNavArea:GetParent() end

---@return number
function CNavArea:GetParentHow() end

---@return number
function CNavArea:GetCostSoFar() end

---@param cost number
function CNavArea:SetCostSoFar(cost) end

---@return number
function CNavArea:GetTotalCost() end

---@param cost number
function CNavArea:SetTotalCost(cost) end

---@param position Vector
---@return number
function CNavArea:GetDistanceSquaredToPoint(position) end

---@param other CNavArea
---@return number
function CNavArea:ComputeAdjacentConnectionHeightChange(other) end

---@param other CNavArea
---@return number
function CNavArea:ComputeGroundHeightChange(other) end

---@param position Vector
---@return boolean
function CNavArea:Contains(position) end

---@param teamId? number
---@param ignoreNavBlockers? boolean
---@return boolean
function CNavArea:IsBlocked(teamId, ignoreNavBlockers) end

---@param other CNavArea
---@param direction? number
---@return boolean
function CNavArea:IsConnected(other, direction) end

---@param other CNavArea
---@return boolean
function CNavArea:IsCoplanar(other) end

---@return boolean
function CNavArea:IsFlat() end

---@return boolean
function CNavArea:IsUnderwater() end

---@param other CNavArea|Vector
---@param tolerance? number
---@return boolean
function CNavArea:IsOverlapping(other, tolerance) end

---@param other CNavArea
---@return boolean
function CNavArea:IsPotentiallyVisible(other) end

---@param other CNavArea
---@return boolean
function CNavArea:IsCompletelyVisible(other) end

---@param position Vector
---@return boolean
---@return Vector
function CNavArea:IsVisible(position) end

---@param other CNavArea
function CNavArea:ConnectTo(other) end

---@param other CNavArea
function CNavArea:Disconnect(other) end

function CNavArea:Remove() end

function CNavArea:AddToOpenList() end

function CNavArea:AddToClosedList() end

---@return boolean
function CNavArea:IsOpen() end

---@return boolean
function CNavArea:IsClosed() end

---@return CNavArea
function CNavArea:PopOpenList() end

function CNavArea:ClearSearchLists() end

function CNavArea:UpdateOnOpenList() end

---@class CNavLadder
local CNavLadder = {}

---@return boolean
function CNavLadder:IsValid() end

---@return number
function CNavLadder:GetID() end

---@return Vector
function CNavLadder:GetTop() end

---@return Vector
function CNavLadder:GetBottom() end

---@return number
function CNavLadder:GetLength() end

---@return number
function CNavLadder:GetWidth() end

---@return Vector
function CNavLadder:GetNormal() end

---@return number
function CNavLadder:GetDirection() end

---@return CNavArea
function CNavLadder:GetBottomArea() end

---@return CNavArea
function CNavLadder:GetTopForwardArea() end

---@return CNavArea
function CNavLadder:GetTopBehindArea() end

---@return CNavArea
function CNavLadder:GetTopLeftArea() end

---@return CNavArea
function CNavLadder:GetTopRightArea() end

---@param area CNavArea
function CNavLadder:ConnectTo(area) end

---@param area CNavArea
function CNavLadder:Disconnect(area) end

function CNavLadder:Remove() end
