---@meta

team = {}

---@return number
function team.bestAutoJoinTeam() end

---@param ind number
---@return boolean
function team.exists(ind) end

---@return table
function team.getAllTeams() end

---@param ind number
---@return Color
function team.getColor(ind) end

---@param ind number
---@return boolean
function team.getJoinable(ind) end

---@param ind number
---@return string
function team.getName(ind) end

---@param ind number
---@return number
function team.getNumDeaths(ind) end

---@param ind number
---@return number
function team.getNumFrags(ind) end

---@param ind number
---@return number
function team.getNumPlayers(ind) end

---@param ind number
---@return Player[]
function team.getPlayers(ind) end

---@param ind number
---@return number
function team.getScore(ind) end
