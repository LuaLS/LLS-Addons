---@meta

nextbot = {}

---@return boolean
function nextbot.canSpawn() end

---@return boolean
function nextbot.canSpawnRagdoll() end

---@param pos Vector
---@param mdl string
---@return NextBot
function nextbot.create(pos, mdl) end

---@return number
function nextbot.nextbotsLeft() end

---@return number
function nextbot.ragdollsLeft() end
