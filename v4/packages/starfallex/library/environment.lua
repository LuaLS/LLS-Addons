---@meta

_G = _ENV

---@type boolean
CLIENT = false
---@type boolean
SERVER = false
---@type boolean
OWNER = false
---@type number
math.tau = 0
---@type table<string, any>
wire.ports = {}

---@class Starfall.TraceResult
---@field AllSolid boolean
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
