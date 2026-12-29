---@meta

find = {}

---@param filter? function
---@return Entity[]
function find.all(filter) end

---@param filter? function
---@return Player[]
function find.allPlayers(filter) end

---@param class string
---@param filter? function
---@return Entity[]
function find.byClass(class, filter) end

---@param model string
---@param filter? function
---@return Entity[]
function find.byModel(model, filter) end

---@param name string
---@param filter? function
---@return Entity[]
function find.byName(name, filter) end

---@param ents table
---@param pos Vector
---@return Entity?
function find.closest(ents, pos) end

---@param num number
---@return Entity?
function find.getMapCreatedEntity(num) end

---@param min Vector
---@param max Vector
---@param filter? function
---@return Entity[]
function find.inBox(min, max, filter) end

---@param pos Vector
---@param dir Vector
---@param distance number
---@param radius number
---@param filter? function
---@return Entity[]
function find.inCone(pos, dir, distance, radius, filter) end

---@param pos Vector
---@param filter? function
---@return Entity[]
function find.inPVS(pos, filter) end

---@param startpos Vector
---@param endpos Vector
---@param mins? Vector
---@param maxs? Vector
---@param filter? function
---@return Entity[]
function find.inRay(startpos, endpos, mins, maxs, filter) end

---@param center Vector
---@param radius number
---@param filter? function
---@return Entity[]
function find.inSphere(center, radius, filter) end

---@param steamid string
---@return Player?
function find.playerBySteamID(steamid) end

---@param steamid string
---@return Player?
function find.playerBySteamID64(steamid) end

---@param name string
---@param casesensitive? boolean
---@param exact? boolean
---@return Player[]
function find.playersByName(name, casesensitive, exact) end

---@param ents table
---@param pos Vector
---@param furthest? boolean
---@return Entity[]
function find.sortByClosest(ents, pos, furthest) end
