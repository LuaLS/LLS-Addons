---@meta

ents = {}

---@param className string
---@return Entity
function ents.Create(className) end

---@param model? string
---@return Entity
function ents.CreateClientProp(model) end

---@param className string
---@return Entity
function ents.CreateClientside(className) end

---@param className string
---@return Entity[]
function ents.FindByClass(className) end

---@param name string
---@return Entity[]
function ents.FindByName(name) end

---@param model string
---@return Entity[]
function ents.FindByModel(model) end

---@param target string
---@return Entity[]
function ents.FindByTarget(target) end

---@param mins Vector
---@param maxs Vector
---@return Entity[]
function ents.FindInBox(mins, maxs) end

---@param origin Vector
---@param direction Vector
---@param distance number
---@param cosine number
---@return Entity[]
function ents.FindInCone(origin, direction, distance, cosine) end

---@param origin Vector|Entity
---@return Entity[]
function ents.FindInPVS(origin) end

---@param origin Vector
---@param radius number
---@return Entity[]
function ents.FindInSphere(origin, radius) end

---@param startPosition Vector
---@param endPosition Vector
---@param mins? Vector
---@param maxs? Vector
---@return Entity[]
function ents.FindAlongRay(startPosition, endPosition, mins, maxs) end

---@return Entity[]
function ents.GetAll() end

---@return number
function ents.GetCount() end

---@return number
function ents.GetEdictCount() end

---@param index number
---@return Entity
function ents.GetByIndex(index) end

---@param id number
---@return Entity
function ents.GetMapCreatedEntity(id) end

---@return fun(state:table,index:number):(number,Entity)
---@return Entity[]
---@return number
function ents.Iterator() end

player = {}

---@return Player[]
function player.GetAll() end

---@return Player[]
function player.GetBots() end

---@return Player[]
function player.GetHumans() end

---@return number
function player.GetCount() end

---@param id number
---@return Player?
function player.GetByID(id) end

---@param steamId string
---@return Player|false
function player.GetBySteamID(steamId) end

---@param steamId64 string
---@return Player|false
function player.GetBySteamID64(steamId64) end

---@param uniqueId string
---@return Player|false
function player.GetByUniqueID(uniqueId) end

---@param name string
---@return Player?
function player.CreateNextBot(name) end

---@return fun(state:table,index:number):(number,Player)
---@return Player[]
---@return number
function player.Iterator() end

team = {}

---@param teamId number
---@param name string
---@param color Color
---@param joinable? boolean
function team.SetUp(teamId, name, color, joinable) end

---@param teamId number
---@return boolean
function team.Valid(teamId) end

---@param teamId number
---@return string
function team.GetName(teamId) end

---@param teamId number
---@return Color
function team.GetColor(teamId) end

---@param teamId number
---@param color Color
function team.SetColor(teamId, color) end

---@param teamId number
---@return Player[]
function team.GetPlayers(teamId) end

---@param teamId number
---@return number
function team.NumPlayers(teamId) end

---@param teamId number
---@return number
function team.GetScore(teamId) end

---@param teamId number
---@param score number
function team.SetScore(teamId, score) end

---@param teamId number
---@param amount number
function team.AddScore(teamId, amount) end

---@return table
function team.GetAllTeams() end

---@param teamId number
---@return boolean
function team.Joinable(teamId) end

---@return number
function team.GetBestAutoJoinTeam() end

---@param teamId number
---@param classes string|string[]
function team.SetSpawnPoint(teamId, classes) end

---@param teamId number
---@return string[]
function team.GetSpawnPoint(teamId) end

---@param teamId number
---@return Entity[]
function team.GetSpawnPoints(teamId) end

---@param teamId number
---@return table
function team.GetClass(teamId) end

---@param teamId number
---@param classes table|string
function team.SetClass(teamId, classes) end

---@param teamId number
---@return number
function team.TotalDeaths(teamId) end

---@param teamId number
---@return number
function team.TotalFrags(teamId) end

game = {}

---@return string
function game.GetMap() end

---@return number
function game.GetMapVersion() end

---@return Entity
function game.GetWorld() end

---@return string
function game.GetIPAddress() end

---@return number
function game.GetTimeScale() end

---@param factor number
function game.SetTimeScale(factor) end

---@return number
function game.GetSkillLevel() end

---@param level number
function game.SetSkillLevel(level) end

---@return number
function game.MaxPlayers() end

---@return boolean
function game.SinglePlayer() end

---@return boolean
function game.IsDedicated() end

---@return GM
function game.GetGamemode() end

---@param preserveConstraints? boolean
---@param excludedClasses? string[]
---@param callback? function
function game.CleanUpMap(preserveConstraints, excludedClasses, callback) end

---@param command string
function game.ConsoleCommand(command) end

---@param definition table
function game.AddAmmoType(definition) end

---@param id number
---@return string?
function game.GetAmmoName(id) end

---@param name string
---@return number
function game.GetAmmoID(name) end

---@param id number
---@return table?
function game.GetAmmoData(id) end

---@return table
function game.GetAmmoTypes() end

---@param id number
---@return number
function game.GetAmmoMax(id) end

---@param name string
---@param material string|string[]
function game.AddDecal(name, material) end

---@param path string
function game.AddParticles(path) end

---@param name string
---@return number
function game.GetGlobalState(name) end

---@param name string
---@param state number
function game.SetGlobalState(name, state) end

---@param name string
---@return number
function game.GetGlobalCounter(name) end

---@param name string
---@param value number
function game.SetGlobalCounter(name, value) end

---@return string
function game.MapLoadType() end

function game.RemoveRagdolls() end

---@return string
function game.StartSpot() end

---@param index number
---@param pattern string
function game.LightStyle(index, pattern) end

gameevent = {}

---@param eventName string
function gameevent.Listen(eventName) end

list = {}

---@param name string
---@return table
function list.Get(name) end

---@param name string
---@return table
function list.GetForEdit(name) end

---@param name string
---@param key any
---@param value any
function list.Set(name, key, value) end

---@param name string
---@param value any
function list.Add(name, value) end

---@param name string
---@param value any
---@return boolean
function list.Contains(name, value) end

---@param name string
---@param key any
---@return boolean
function list.HasEntry(name, key) end

undo = {}

---@param name string
function undo.Create(name) end

---@param player Player
function undo.SetPlayer(player) end

---@param entity Entity
function undo.AddEntity(entity) end

---@param callback function
---@param ... any
function undo.AddFunction(callback, ...) end

---@param message string
function undo.SetCustomUndoText(message) end

---@param message? string
function undo.Finish(message) end

---@param entry table
function undo.Do_Undo(entry) end

---@return table
function undo.GetTable() end

---@param oldEntity Entity
---@param newEntity Entity
function undo.ReplaceEntity(oldEntity, newEntity) end

cleanup = {}

---@param category string
function cleanup.Register(category) end

---@param player Player
---@param category string
---@param entity Entity
function cleanup.Add(player, category, entity) end

---@return table
function cleanup.GetTable() end

---@param oldEntity Entity
---@param newEntity Entity
function cleanup.ReplaceEntity(oldEntity, newEntity) end
