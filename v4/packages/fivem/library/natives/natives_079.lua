---@meta

---@param vehicle Vehicle
function VehicleWaypointPlaybackPause(vehicle) end

---@param vehicle Vehicle
function VehicleWaypointPlaybackResume(vehicle) end

---@param vehicle Vehicle
function VehicleWaypointPlaybackUseDefaultSpeed(vehicle) end

---@param password string
---@param hash string
---@return boolean
function VerifyPasswordHash(password, hash) end

---@param x number
---@param y number
---@param z number
---@return number
function Vmag(x, y, z) end

---@param x number
---@param y number
---@param z number
---@return number
function Vmag2(x, y, z) end

---@param heli number
---@param toggle boolean
function WasCounterActivated(heli, toggle) end

---@return boolean
function WasCutsceneSkipped() end

---@return boolean
function WasEventCanceled() end

---@param ped Ped
---@return boolean
function WasPedKilledByStealth(ped) end

---@param ped Ped
---@return boolean
function WasPedKilledByTakedown(ped) end

---@param ped Ped
---@return boolean
function WasPedKnockedOut(ped) end

---@param ped Ped
---@return boolean
function WasPedSkeletonUpdated(ped) end

---@param vehicle Vehicle
---@param p1 number
function WashDecalsFromVehicle(vehicle, p1) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function WashDecalsInRange(p0, p1, p2, p3, p4) end

---@param p0 number
function WaterOverrideFadeIn(p0) end

---@param p0 number
function WaterOverrideFadeOut(p0) end

---@param minAmplitude number
function WaterOverrideSetOceannoiseminamplitude(minAmplitude) end

---@param amplitude number
function WaterOverrideSetOceanwaveamplitude(amplitude) end

---@param maxAmplitude number
function WaterOverrideSetOceanwavemaxamplitude(maxAmplitude) end

---@param minAmplitude number
function WaterOverrideSetOceanwaveminamplitude(minAmplitude) end

---@param bumpiness number
function WaterOverrideSetRipplebumpiness(bumpiness) end

---@param disturb number
function WaterOverrideSetRippledisturb(disturb) end

---@param maxBumpiness number
function WaterOverrideSetRipplemaxbumpiness(maxBumpiness) end

---@param minBumpiness number
function WaterOverrideSetRippleminbumpiness(minBumpiness) end

---@param amplitude number
function WaterOverrideSetShorewaveamplitude(amplitude) end

---@param maxAmplitude number
function WaterOverrideSetShorewavemaxamplitude(maxAmplitude) end

---@param minAmplitude number
function WaterOverrideSetShorewaveminamplitude(minAmplitude) end

---@param strength number
function WaterOverrideSetStrength(strength) end

---@param p0 number
---@return boolean
function WaypointPlaybackGetIsPaused(p0) end

---@param p0 number
---@param p1 number
---@param p2 boolean
function WaypointPlaybackOverrideSpeed(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function WaypointPlaybackPause(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@param p3 number
function WaypointPlaybackResume(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
function WaypointPlaybackStartAimingAtCoord(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 boolean
function WaypointPlaybackStartAimingAtPed(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 boolean
---@param p5 number
function WaypointPlaybackStartShootingAtCoord(p0, p1, p2, p3, p4, p5) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@param p3 number
function WaypointPlaybackStartShootingAtPed(p0, p1, p2, p3) end

---@param p0 number
function WaypointPlaybackStopAimingOrShooting(p0) end

---@param p0 number
function WaypointPlaybackUseDefaultSpeed(p0) end

---@param name string
---@param x number
---@param y number
---@param z number
---@param point? number
---@return boolean
---@return number
function WaypointRecordingGetClosestWaypoint(name, x, y, z, point) end

---@param name string
---@param point number
---@return boolean
---@return vector3
function WaypointRecordingGetCoord(name, point) end

---@param name string
---@param points? number
---@return boolean
---@return number
function WaypointRecordingGetNumPoints(name, points) end

---@param name string
---@param point number
---@return number
function WaypointRecordingGetSpeedAtPoint(name, point) end

---@param amount number
---@return number
function WithdrawVc(amount) end

---@param worldX number
---@param worldY number
---@param worldZ number
---@return boolean
---@return number
---@return number
function World3dToScreen2d(worldX, worldY, worldZ) end

---@param entityModelHash string|Hash
---@param x number
---@param y number
---@param z number
---@param p4 boolean
---@return boolean
function WouldEntityBeOccluded(entityModelHash, x, y, z, p4) end
