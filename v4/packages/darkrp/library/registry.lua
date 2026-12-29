---@meta

---@class DarkRP.Item
---@field name? string
---@field buttonColor? Color
---@field label? string
---@field category? string
---@field sortOrder? number
---@field customCheck? fun(ply:Player):boolean
---@field CustomCheckFailMsg? string|fun(ply:Player, item:table):string
---@field maps? string[]
---@field default? boolean
---@field canSee? fun(ply:Player):boolean

---@class DarkRP.Job: DarkRP.Item
---@field color Color
---@field model string|string[]
---@field description string
---@field weapons? string[]
---@field command string
---@field max number
---@field salary number
---@field admin? number
---@field vote? boolean
---@field hasLicense? boolean
---@field team? number
---@field NeedToChangeFrom? number|number[]
---@field RequiresVote? fun(ply:Player, team:number):boolean
---@field hasRadio? boolean
---@field candemote? boolean
---@field mayor? boolean
---@field chief? boolean
---@field medic? boolean
---@field cook? boolean
---@field hobo? boolean
---@field maxpocket? number
---@field ammo? table<string, number>
---@field modelScale? number
---@field playerClass? string
---@field blockToolgun? boolean
---@field allowPocket? boolean
---@field CanPlayerSuicide? fun(ply:Player):boolean?
---@field PlayerCanPickupWeapon? fun(ply:Player, weapon:Weapon):boolean?
---@field PlayerSpawnProp? fun(ply:Player, model:string):boolean?
---@field canStartVote? fun(ply:Player):boolean?
---@field canStartVoteReason? string
---@field PlayerSpawn? fun(ply:Player)
---@field PlayerLoadout? fun(ply:Player)
---@field PlayerDeath? fun(ply:Player, weapon:Entity, attacker:Entity)
---@field PlayerDeathSound? fun(ply:Player):boolean?
---@field PlayerSelectSpawn? fun(ply:Player):Entity?
---@field PlayerChangeTeam? fun(ply:Player, old:number, new:number):boolean?
---@field OnPlayerChangedTeam? fun(ply:Player, old:number, new:number)
---@field PlayerSetModel? fun(ply:Player):string?
---@field ShowSpare1? fun(ply:Player)
---@field ShowSpare2? fun(ply:Player)
---@field ShowTeam? fun(ply:Player)
---@field ShowHelp? fun(ply:Player)

---@class DarkRP.Purchasable: DarkRP.Item
---@field model string
---@field price? number
---@field allowPurchaseWhileDead? boolean
---@field allowed? number|number[]
---@field getPrice? fun(ply:Player, price:number):number
---@field onBought? fun(ply:Player, item:table, ent:Entity)
---@field allowTools? boolean

---@class DarkRP.CustomEntity: DarkRP.Purchasable
---@field ent string
---@field max number
---@field cmd string
---@field getMax? fun(ply:Player):number
---@field spawn? fun(ply:Player, trace:TraceResult, item:DarkRP.CustomEntity):Entity
---@field delay? number

---@class DarkRP.Shipment: DarkRP.Purchasable
---@field entity string
---@field amount number
---@field separate? boolean
---@field seperate? boolean
---@field pricesep? number
---@field noship? boolean
---@field shipmodel? string
---@field shipmentClass? string
---@field weight? number
---@field spareammo? number
---@field clip1? number
---@field clip2? number
---@field getPriceSep? fun(ply:Player, price:number):number

---@class DarkRP.Ammo: DarkRP.Purchasable
---@field amountGiven number
---@field ammoType? string

---@class DarkRP.Food: DarkRP.Purchasable
---@field energy number

---@class DarkRP.Vehicle: DarkRP.Purchasable
---@field name string
---@field label? string
---@field distance? number
---@field angle? Angle

---@alias DarkRP.CategoryKind 'jobs'|'entities'|'shipments'|'weapons'|'vehicles'|'ammo'

---@alias DarkRP.Category {
---    name: string,
---    categorises: DarkRP.CategoryKind,
---    color: Color,
---    startExpanded: boolean,
---    canSee?: fun(ply: Player): boolean,
---    sortOrder?: number,
---    members?: DarkRP.Item[],
---}

---@class DarkRP.Agenda
---@field Title string
---@field Manager number|number[]
---@field Listeners number[]
---@field ManagersByKey table<number,boolean>
---@field text? string

---@class DarkRP.DemoteGroup
---@field name? string
---@field value number
---@field parent? DarkRP.DemoteGroup

---@type DarkRP.Job[]
RPExtraTeams = {}
---@type DarkRP.Shipment[]
CustomShipments = {}
---@type DarkRP.CustomEntity[]
DarkRPEntities = {}
---@type DarkRP.Vehicle[]
CustomVehicles = {}
---@type table<string, number[]>
RPExtraTeamDoors = {}
---@type table<number, DarkRP.Agenda>
DarkRPAgendas = {}

---@class GM
---@field Config DarkRP.Config
---@field CivilProtection table<number, boolean>
---@field DefaultTeam number
---@field AmmoTypes DarkRP.Ammo[]
---@field DarkRPGroupChats function[]
local GM = {}

---@param item DarkRP.Item
---@return boolean
function GM:CustomObjFitsMap(item) end


DarkRP = {}

---@type table<string, table<string, boolean>>
DarkRP.disabledDefaults = {}
---@type boolean?
DarkRP.DARKRP_LOADING = nil
---@type string
DarkRP.serverId = ''

---@overload fun(name: string, color: Color, model: string|string[], description: string, weapons: string[]|nil, command: string, max: number, salary: number, admin?: number, vote?: boolean|number|string, hasLicense?: boolean, previous?: number|number[], customCheck?: function): number?
---@param name string
---@param job DarkRP.Job
---@return number?
function DarkRP.createJob(name, job) end

---@param command string
---@return ...([DarkRP.Job,number]|[nil,nil])
function DarkRP.getJobByCommand(command) end

---@param id number
function DarkRP.removeJob(id) end

---@param category DarkRP.Category
function DarkRP.createCategory(category) end

---@return table<DarkRP.CategoryKind,DarkRP.Category[]>
function DarkRP.getCategories() end

---@param item DarkRP.Item
---@param kind DarkRP.CategoryKind
---@param category string
function DarkRP.addToCategory(item, kind, category) end

---@param item DarkRP.Item
---@param kind DarkRP.CategoryKind
function DarkRP.removeFromCategory(item, kind) end

---@param title string
---@param manager number|number[]
---@param listeners number[]
function DarkRP.createAgenda(title, manager, listeners) end

---@param title string
function DarkRP.removeAgenda(title) end

---@return table<number,DarkRP.Agenda>
function DarkRP.getAgendas() end

---@param name string
---@param jobs number[]
function DarkRP.createDemoteGroup(name, jobs) end

---@param name string
function DarkRP.removeDemoteGroup(name) end

---@param team number
---@return DarkRP.DemoteGroup
function DarkRP.getDemoteGroup(team) end

---@return table<number,DarkRP.DemoteGroup>
function DarkRP.getDemoteGroups() end

---@overload fun(canChat: fun(ply:Player):boolean)
---@param team number
---@param ... number
function DarkRP.createGroupChat(team, ...) end

---@param index number
function DarkRP.removeGroupChat(index) end

---@return function[]
function DarkRP.getGroupChats() end

---@param name string
---@param ... number
function DarkRP.createEntityGroup(name, ...) end

---@param name string
function DarkRP.removeEntityGroup(name) end

---@overload fun(name: string, class: string, model: string, price: number, max: number, command: string, teams?: number|number[], customCheck?: function)
---@param name string
---@param entity DarkRP.CustomEntity
function DarkRP.createEntity(name, entity) end

---@param id number
function DarkRP.removeEntity(id) end

---@overload fun(name: string, model: string, entity: string, price: number|string, amount: number, separate?: false, priceSingle?: number, noShipment?: boolean, teams?: number|number[], crateModel?: string, customCheck?: function)
---@overload fun(name: string, model: string, entity: string, price: number|string, amount: number, separate: boolean, priceSingle: number, noShipment?: boolean, teams?: number|number[], crateModel?: string, customCheck?: function)
---@param name string
---@param shipment DarkRP.Shipment
function DarkRP.createShipment(name, shipment) end

---@param name string
---@return ...([DarkRP.Shipment,number]|[nil,nil])
function DarkRP.getShipmentByName(name) end

---@param id number
function DarkRP.removeShipment(id) end

---@overload fun(name: string, model: string, price: number, teams?: number|number[], customCheck?: function)
---@param vehicle DarkRP.Vehicle
function DarkRP.createVehicle(vehicle) end

---@param id number
function DarkRP.removeVehicle(id) end

---@return table
function DarkRP.getAvailableVehicles() end

---@overload fun(ammoType: string, name: string, model: string, price: number, amount: number, customCheck?: function)
---@param ammoType string
---@param ammo DarkRP.Ammo
function DarkRP.createAmmoType(ammoType, ammo) end

---@param id number
function DarkRP.removeAmmoType(id) end

---@overload fun(name: string, model: string, energy: number, price: number)
---@param name string
---@param food DarkRP.Food
function DarkRP.createFood(name, food) end

---@param id number
function DarkRP.removeFoodItem(id) end

---@return DarkRP.Food[]
function DarkRP.getFoodItems() end

---@param team number
function DarkRP.addHitmanTeam(team) end

---@return table<number,boolean>
function DarkRP.getHitmanTeams() end

---@return table<Player,DarkRP.Hit>
function DarkRP.getHits() end

---@param team number
---@param model string
function DarkRP.setPreferredJobModel(team, model) end

---@param team number
---@return string?
function DarkRP.getPreferredJobModel(team) end

---@param job table
---@return boolean,string?,string[]?
function DarkRP.validateJob(job) end

---@param shipment table
---@return boolean,string?,string[]?
function DarkRP.validateShipment(shipment) end

---@param vehicle table
---@return boolean,string?,string[]?
function DarkRP.validateVehicle(vehicle) end

---@param entity table
---@return boolean,string?,string[]?
function DarkRP.validateEntity(entity) end

---@param category table
---@return boolean,string?,string[]?
function DarkRP.validateCategory(category) end

---@param agenda table
---@return boolean,string?,string[]?
function DarkRP.validateAgenda(agenda) end

---@param text string
---@return string
function DarkRP.deLocalise(text) end

---@return table
function DarkRP.getHooks() end

---@return table
function DarkRP.getStubs() end
