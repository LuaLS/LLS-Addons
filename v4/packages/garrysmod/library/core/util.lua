---@meta

---@class Trace
---@field start Vector
---@field endpos Vector
---@field filter? Entity|Entity[]|string|string[]|fun(entity: Entity): boolean
---@field mask? number
---@field collisiongroup? number
---@field ignoreworld? boolean
---@field output? TraceResult
---@field whitelist? boolean
---@field hitclientonly? boolean

---@class HullTrace: Trace
---@field mins Vector
---@field maxs Vector

---@class TraceResult
---@field AllSolid boolean
---@field Contents number
---@field DispFlags number
---@field Entity Entity
---@field Fraction number
---@field FractionLeftSolid number
---@field Hit boolean
---@field HitBox number
---@field HitGroup number
---@field HitNoDraw boolean
---@field HitNonWorld boolean
---@field HitNormal Vector
---@field HitPos Vector
---@field HitSky boolean
---@field HitTexture string
---@field HitWorld boolean
---@field MatType number
---@field Normal Vector
---@field PhysicsBone number
---@field StartPos Vector
---@field StartSolid boolean
---@field SurfaceFlags number
---@field SurfaceProps number

util = {}

---@param name string
---@return number
function util.AddNetworkString(name) end

---@param angles Angle
---@param fov number
---@param x number
---@param y number
---@param w number
---@param h number
---@return Vector
function util.AimVector(angles, fov, x, y, w, h) end

---@param data string
---@return string
function util.Base64Decode(data) end

---@param data string
---@param inline? boolean
---@return string
function util.Base64Encode(data, inline) end

---@param inflictor Entity
---@param attacker Entity
---@param position Vector
---@param radius number
---@param damage number
function util.BlastDamage(inflictor, attacker, position, radius, damage) end

---@param damage DamageInfo
---@param position Vector
---@param radius number
function util.BlastDamageInfo(damage, position, radius) end

---@param data string
---@return string
function util.CRC(data) end

---@param data string
---@return string?
function util.Compress(data) end

---@return string
function util.DateStamp() end

---@param name string
---@param from Vector
---@param to Vector
---@param filter? Entity|Entity[]
function util.Decal(name, from, to, filter) end

---@param material IMaterial
---@param entity Entity
---@param position Vector
---@param normal Vector
---@param color Color
---@param width number
---@param height number
function util.DecalEx(material, entity, position, normal, color, width, height) end

---@param name string
---@return string
function util.DecalMaterial(name) end

---@param data string
---@param maxSize? number
---@return string?
function util.Decompress(data, maxSize) end

---@param start Vector
---@param finish Vector
---@param point Vector
---@return number,Vector,number
function util.DistanceToLine(start, finish, point) end

---@param name string
---@param data EffectData
---@param allowOverride? boolean
---@param ignorePrediction? boolean|CRecipientFilter
function util.Effect(name, data, allowOverride, ignorePrediction) end

---@param text string
---@param context? number
---@param userID? string
---@return string
function util.FilterText(text, context, userID) end

---@param model string
---@return ...([Vector,Vector]|[nil,nil])
function util.GetModelBounds(model) end

---@param model string
---@return table?
function util.GetModelInfo(model) end

---@param model string
---@param lod? number
---@param mask? number
---@return table?,table?
function util.GetModelMeshes(model, lod, mask) end

---@param model string
---@return number
function util.GetModelRadius(model) end

---@param player Player
---@param direction? Vector
---@return Trace
function util.GetPlayerTrace(player, direction) end

---@return table?
function util.GetSunInfo() end

---@param id number
---@return table?
function util.GetSurfaceData(id) end

---@param name string
---@return number
function util.GetSurfaceIndex(name) end

---@param id number
---@return string
function util.GetSurfacePropName(id) end

---@return table
function util.GetUserGroups() end

---@param start Vector
---@param delta Vector
---@param position Vector
---@param orientation Angle
---@param mins Vector
---@param maxs Vector
---@return ...([Vector,Vector,number]|[nil,nil,nil])
function util.IntersectRayWithOBB(start, delta, position, orientation, mins, maxs) end

---@param start Vector
---@param delta Vector
---@param origin Vector
---@param normal Vector
---@return ...([Vector,number]|[nil,nil])
function util.IntersectRayWithPlane(start, delta, origin, normal) end

---@param start Vector
---@param delta Vector
---@param center Vector
---@param radius number
---@return ...([number,number]|[nil,nil])
function util.IntersectRayWithSphere(start, delta, center, radius) end

---@param name string
---@return boolean
function util.IsBinaryModuleInstalled(name) end

---@param position Vector
---@return boolean
function util.IsInWorld(position) end

---@param model string
---@return boolean
function util.IsModelLoaded(model) end

---@param position Vector
---@return boolean
function util.IsSkyboxVisibleFromPoint(position) end

---@param model string
---@return boolean
function util.IsValidModel(model) end

---@param entity Entity
---@param bone number
---@return boolean
function util.IsValidPhysicsObject(entity, bone) end

---@param model string
---@return boolean
function util.IsValidProp(model) end

---@param model string
---@return boolean
function util.IsValidRagdoll(model) end

---@param text string
---@param ignoreLimits? boolean
---@param ignoreConversions? boolean
---@return table?
function util.JSONToTable(text, ignoreLimits, ignoreConversions) end

---@param text string
---@param preserveCase? boolean
---@param preserveOrder? boolean
---@return table
function util.KeyValuesToTable(text, preserveCase, preserveOrder) end

---@param text string
---@return table
function util.KeyValuesToTablePreserveOrder(text) end

---@param data string
---@return string
function util.MD5(data) end

---@param id number
---@return string?
function util.NetworkIDToString(id) end

---@param name string
---@return number
function util.NetworkStringToID(name) end

---@param value number
---@return string
function util.NiceFloat(value) end

---@param effect string
---@param from Vector
---@param to Vector
---@param whiz boolean
function util.ParticleTracer(effect, from, to, whiz) end

---@param effect string
---@param from Vector
---@param to Vector
---@param whiz boolean
---@param entity number
---@param attachment number
function util.ParticleTracerEx(effect, from, to, whiz, entity, attachment) end

---@param position Vector
---@param radius number
---@param handle PixelVisHandle
---@return number
function util.PixelVisible(position, radius, handle) end

---@return PixelVisHandle
function util.GetPixelVisibleHandle() end

---@param position Vector
---@return number
function util.PointContents(position) end

---@param model string
function util.PrecacheModel(model) end

---@param sound string
function util.PrecacheSound(sound) end

---@param origin Vector
---@param delta Vector
---@param filter? Entity|Entity[]|function
---@return TraceResult
function util.QuickTrace(origin, delta, filter) end

---@param path string
---@return string
function util.RelativePathToFull(path) end

---@param path string
---@return table?
function util.RelativePathToGMA_Menu(path) end

---@param data string
---@return string
function util.SHA1(data) end

---@param data string
---@return string
function util.SHA256(data) end

---@param position Vector
---@param amplitude number
---@param frequency number
---@param duration number
---@param radius number
---@param airShake? boolean
---@param filter? CRecipientFilter
function util.ScreenShake(position, amplitude, frequency, duration, radius, airShake, filter) end

---@param seed string
---@param minimum number
---@param maximum number
---@param additionalSeed? number
---@return number
function util.SharedRandom(seed, minimum, maximum, additionalSeed) end

---@param id string
---@return string
function util.SteamIDFrom64(id) end

---@param id string
---@return string
function util.SteamIDTo64(id) end

---@param text string
---@param kind string
---@return any
function util.StringToType(text, kind) end

---@param value table
---@param pretty? boolean
---@return string
function util.TableToJSON(value, pretty) end

---@param value table
---@param key? string
---@return string
function util.TableToKeyValues(value, key) end

---@param data Trace
---@param entity Entity
---@return TraceResult
function util.TraceEntity(data, entity) end

---@param entity Entity
---@param start Vector
---@param endpos Vector
---@param filter? Entity|Entity[]
---@return TraceResult
function util.TraceEntityHull(entity, start, endpos, filter) end

---@param data HullTrace
---@return TraceResult
function util.TraceHull(data) end

---@param data Trace
---@return TraceResult
function util.TraceLine(data) end

---@param value any
---@return string
function util.TypeToString(value) end

---@param value any
---@return boolean
function util.tobool(value) end

---@param entity Entity
---@param position Vector
---@param bone? number
---@return Vector
function util.LocalToWorld(entity, position, bone) end

---@param steamId string
---@param key string
---@param default? any
---@return any
function util.GetPData(steamId, key, default) end

---@param steamId string
---@param key string
---@param value any
function util.SetPData(steamId, key, value) end

---@param steamId string
---@param key string
function util.RemovePData(steamId, key) end

---@class GModTimer
---@field starttime number
---@field endtime? number
local GModTimer = {}

function GModTimer:Reset() end

---@param delay? number
function GModTimer:Start(delay) end

---@return boolean
function GModTimer:Started() end

---@return boolean
function GModTimer:Elapsed() end

---@return number
function GModTimer:GetElaspedTime() end

---@param delay? number
---@return GModTimer
function util.Timer(delay) end

---@class GModStack
local GModStack = {}

---@param value any
function GModStack:Push(value) end

---@param count? number
---@return any
function GModStack:Pop(count) end

---@param count? number
---@return any[]
function GModStack:PopMulti(count) end

---@return any
function GModStack:Top() end

---@return number
function GModStack:Size() end

---@return GModStack
function util.Stack() end

---@class PixelVisHandle
