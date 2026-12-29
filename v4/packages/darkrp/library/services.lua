---@meta

---@class DarkRP.ChatCommand
---@field command string
---@field description? string
---@field delay? number
---@field condition? fun(ply:Player):boolean
---@field callback? fun(ply:Player, args:string)
---@field args? table[]
---@field tableArgs? boolean
---@field requiresPrefix? boolean
---@field alias? string

---@class DarkRP.Vote
---@field id number
---@field question string
---@field votetype string
---@field target Player
---@field time number
---@field yea number
---@field nay number
---@field callback function
---@field fail function
---@field exclude table<Player,boolean>
---@field info table
---@field voters table
local Vote = {}

---@param ply Player
---@param choice number
function Vote:handleNewVote(ply, choice) end

function Vote:handleEnd() end

---@return CRecipientFilter
function Vote:getFilter() end


---@param name string
---@param writeFn function
---@param readFn function
function DarkRP.registerDarkRPVar(name, writeFn, readFn) end

---@param name string
---@param value any
function DarkRP.writeNetDarkRPVar(name, value) end

---@param name string
function DarkRP.writeNetDarkRPVarRemoval(name) end

---@return string,any
function DarkRP.readNetDarkRPVar() end

---@return string
function DarkRP.readNetDarkRPVarRemoval() end

---@param value number
---@return string
function DarkRP.formatMoney(value) end

---@param query string
---@return Player?
function DarkRP.findPlayer(query) end

---@param query string
---@return Player[]?
function DarkRP.findPlayers(query) end

---@return Player[]
function DarkRP.nickSortedPlayers() end

---@param input string
---@return string[]
function DarkRP.explodeArg(input) end

---@param ent Entity
---@param solid number
---@param hint? string
---@return boolean
function DarkRP.ValidatedPhysicsInit(ent, solid, hint) end

---@param value number
---@return number
function DarkRP.toInt(value) end

function DarkRP.initDatabase() end

---@param ply Player
---@param name string
function DarkRP.storeRPName(ply, name) end

---@param name string
---@param callback fun(taken:boolean)
function DarkRP.retrieveRPNames(name, callback) end

---@param steamID string
---@param callback fun(data:DarkRP.PlayerData?)
---@param failed? function
function DarkRP.offlinePlayerData(steamID, callback, failed) end

---@param ply Player
---@param callback function
---@param failed? function
---@param attempts? number
---@param err? string
function DarkRP.retrievePlayerData(ply, callback, failed, attempts, err) end

---@param ply Player
---@param name string
---@param wallet number
---@param salary number
---@param onError? function
function DarkRP.createPlayerData(ply, name, wallet, salary, onError) end

---@param ply Player
---@param amount number
function DarkRP.storeMoney(ply, amount) end

---@param steamID64 string
---@param amount number
function DarkRP.storeOfflineMoney(steamID64, amount) end

---@param ply Player
---@param amount number
---@return number
function DarkRP.storeSalary(ply, amount) end

---@param ply Player
---@param callback? fun(salary:number)
---@return number
function DarkRP.retrieveSalary(ply, callback) end

---@param door Entity
function DarkRP.storeDoorData(door) end

---@param door Entity
function DarkRP.storeTeamDoorOwnability(door) end

---@param door Entity
---@param group string
function DarkRP.storeDoorGroup(door, group) end

---@param recipient Player|Player[]
---@param messageType number
---@param duration number
---@param message string
function DarkRP.notify(recipient, messageType, duration, message) end

---@param messageType number
---@param duration number
---@param message string
function DarkRP.notifyAll(messageType, duration, message) end

---@param messageType number
---@param message string
function DarkRP.printMessageAll(messageType, message) end

---@param ply Player
---@param message string
function DarkRP.printConsoleMessage(ply, message) end

---@param ply Player
---@param name string
---@param message string
---@param radius number
function DarkRP.talkToRange(ply, name, message, radius) end

---@param receiver Player
---@param firstColor Color
---@param first string
---@param secondColor Color
---@param second string
---@param sender? Player
function DarkRP.talkToPerson(receiver, firstColor, first, secondColor, second, sender) end

---@param pos Vector
---@param ignore? Entity|Entity[]
---@return boolean
function DarkRP.isEmpty(pos, ignore) end

---@param ent Entity
---@param trace TraceResult
---@param ply Player
function DarkRP.placeEntity(ent, trace, ply) end

---@param pos Vector
---@param ignore Entity|Entity[]
---@param distance number
---@param step number
---@param area Vector
---@return Vector
function DarkRP.findEmptyPos(pos, ignore, distance, step, area) end

---@param prefix string
---@param text string
---@param hear fun(speaker:Player,listener:Player):boolean
function DarkRP.addChatReceiver(prefix, text, hear) end

---@param prefix string
function DarkRP.removeChatReceiver(prefix) end

---@param command DarkRP.ChatCommand
function DarkRP.declareChatCommand(command) end

---@param command string
function DarkRP.removeChatCommand(command) end

---@param command string
---@param ... string
function DarkRP.chatCommandAlias(command, ...) end

---@param command string
---@return DarkRP.ChatCommand?
function DarkRP.getChatCommand(command) end

---@return table<string,DarkRP.ChatCommand>
function DarkRP.getChatCommands() end

---@return DarkRP.ChatCommand[]
function DarkRP.getSortedChatCommands() end

---@param commands table<string,DarkRP.ChatCommand>
---@return table<string,DarkRP.ChatCommand>
function DarkRP.getIncompleteChatCommands(commands) end

---@param command string
---@param callback fun(ply:Player,args:string)
function DarkRP.defineChatCommand(command, callback) end

---@param command string
---@param privilege string
---@param callback fun(ply:Player,args:string)
---@param info? table
function DarkRP.definePrivilegedChatCommand(command, privilege, callback, info) end

---@param text string
---@return string[]?
function DarkRP.getChatSound(text) end

---@param text string
---@param sounds string[]
function DarkRP.setChatSound(text, sounds) end

---@param animation number
---@param text string
function DarkRP.addPlayerGesture(animation, text) end

---@param animation number
function DarkRP.removePlayerGesture(animation) end

---@param text string
---@param font string
---@param width number
---@return string
function DarkRP.textWrap(text, font, width) end

function DarkRP.openF1Menu() end

function DarkRP.closeF1Menu() end

function DarkRP.openF4Menu() end

function DarkRP.closeF4Menu() end

function DarkRP.toggleF4Menu() end

---@return Panel?
function DarkRP.getF4MenuPanel() end

---@param name string
---@param panel Panel
---@param order? number
---@return Panel?
function DarkRP.addF4MenuTab(name, panel, order) end

---@param name string
function DarkRP.removeF4MenuTab(name) end

---@param first string
---@param second string
function DarkRP.switchTabOrder(first, second) end

---@param hitman Player
function DarkRP.openHitMenu(hitman) end

---@param language string
---@param phrases table<string,string>
function DarkRP.addLanguage(language, phrases) end

---@param language string
---@param key string
---@param phrase string
function DarkRP.addPhrase(language, key, phrase) end

---@param name string
---@param ... any
---@return string?
function DarkRP.getPhrase(name, ...) end

---@param ply Player
---@param name string
---@param ... any
---@return string?
function DarkRP.getPhraseLocalized(ply, name, ...) end

---@param language string
---@return string
function DarkRP.getMissingPhrases(language) end

---@param language string
---@param phrases table<string,string>
function DarkRP.addChatCommandsLanguage(language, phrases) end

---@param name string
---@return string?
function DarkRP.getChatCommandDescription(name) end

---@param text string
---@param color? Color
---@param noFileSave? boolean
function DarkRP.log(text, color, noFileSave) end

---@param sender Player
---@param recipient Player
---@param amount number
function DarkRP.payPlayer(sender, recipient, amount) end

---@param pos Vector
---@param amount number
---@return Entity
function DarkRP.createMoneyBag(pos, amount) end

---@param ply Player
---@return string
function DarkRP.lockdown(ply) end

---@param ply Player
---@return string
function DarkRP.unLockdown(ply) end

---@return fun():Player?
function DarkRP.iterateArrestedPlayers() end

---@return Player[]
function DarkRP.arrestedPlayers() end

---@return number
function DarkRP.arrestedPlayerCount() end

---@param ply Player
---@param append? boolean
function DarkRP.storeJailPos(ply, append) end

---@param position Vector
function DarkRP.setJailPos(position) end

---@param position Vector
function DarkRP.addJailPos(position) end

---@param index? number
---@return Vector
function DarkRP.retrieveJailPos(index) end

---@return number
function DarkRP.jailPosCount() end

---@param team number
---@param position Vector
function DarkRP.storeTeamSpawnPos(team, position) end

---@param team number
---@param position Vector
function DarkRP.addTeamSpawnPos(team, position) end

---@param team number
---@param callback? function
function DarkRP.removeTeamSpawnPos(team, callback) end

---@param team number
---@return Vector[]
function DarkRP.retrieveTeamSpawnPos(team) end

---@param ply Player
---@param command? string
---@return string?
function DarkRP.toggleSleep(ply, command) end

---@param tipJar Entity
function DarkRP.tipJarUI(tipJar) end

---@param question string
---@param id string
---@param recipient Player
---@param delay number
---@param callback function
---@param initiator? Player
---@param target? Player
---@param ... any
function DarkRP.createQuestion(question, id, recipient, delay, callback, initiator, target, ...) end

---@param id string
function DarkRP.destroyQuestion(id) end

---@param ent Entity
function DarkRP.destroyQuestionsWithEnt(ent) end

---@param question string
---@param type string
---@param target Player
---@param duration number
---@param callback fun(vote:DarkRP.Vote,result:number)
---@param exclude? table<Player,boolean>
---@param fail? function
---@param info? table
---@return DarkRP.Vote?
function DarkRP.createVote(question, type, target, duration, callback, exclude, fail, info) end

---@param ent Entity
function DarkRP.destroyVotesWithEnt(ent) end

---@return boolean
function DarkRP.destroyLastVote() end


---@param text string
---@param font string
---@param x number
---@param y number
---@param color Color
---@param align? number
function draw.DrawNonParsedText(text, font, x, y, color, align) end

---@param text string
---@param font string
---@param x number
---@param y number
---@param color Color
---@param align? number
---@param vertical? number
---@return number,number
function draw.DrawNonParsedSimpleText(text, font, x, y, color, align, vertical) end

---@param text string
---@param font string
---@param x number
---@param y number
---@param color Color
---@param align number
---@param vertical number
---@param width number
---@param outline Color
---@return number,number
function draw.DrawNonParsedSimpleTextOutlined(text, font, x, y, color, align, vertical, width, outline) end
