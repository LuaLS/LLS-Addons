---@meta

---@alias core.Privileges table<string,boolean>
---@alias core.NodeSelector string|string[]
---@alias core.InventoryActionType 'move'|'take'|'put'
---@alias core.ReceiveFields fun(player:Player,formname:string,fields:table<string,string>):boolean?
---@alias core.CraftCallback fun(stack:ItemStack,player:Player,grid:ItemStack[],inventory:InvRef):ItemStack?

---@class core.ABM
---@field label? string
---@field nodenames core.NodeSelector
---@field neighbors? core.NodeSelector
---@field without_neighbors? core.NodeSelector
---@field interval? number
---@field chance? number
---@field min_y? number
---@field max_y? number
---@field catch_up? boolean
---@field action fun(pos:vector.Vector,node:core.Node,active:number,wider:number)

---@class core.LBM
---@field label? string
---@field name string
---@field nodenames core.NodeSelector
---@field run_at_every_load? boolean
---@field action? fun(pos:vector.Vector,node:core.Node,dtime:number)
---@field bulk_action? fun(positions:vector.Vector[],dtime:number)

---@class core.ChatCommand
---@field params? string
---@field description? string
---@field privs? core.Privileges
---@field func fun(name:string,param:string):(boolean?,string?)
---@field mod_origin? string

---@class core.Privilege
---@field description? string
---@field give_to_singleplayer? boolean
---@field give_to_admin? boolean
---@field on_grant? fun(name:string,granter:string?):boolean?
---@field on_revoke? fun(name:string,revoker:string?):boolean?

core = {}

minetest = core

---@type string
DIR_DELIM = ''

---@type Settings
core.settings = {}
---@type number
core.PLAYER_MAX_HP_DEFAULT = 0
---@type number
core.PLAYER_MAX_BREATH_DEFAULT = 0
---@type core.NodeDef
core.nodedef_default = {}
---@type core.ItemDef
core.craftitemdef_default = {}
---@type core.ItemDef
core.tooldef_default = {}
---@type core.ItemDef
core.noneitemdef_default = {}
---@type table<string,boolean>
core.features = {}
---@type table<string,core.ItemDef>
core.registered_items = {}
---@type table<string,core.NodeDef>
core.registered_nodes = {}
---@type table<string,core.ItemDef>
core.registered_craftitems = {}
---@type table<string,core.ItemDef>
core.registered_tools = {}
---@type table<string,core.EntityDef>
core.registered_entities = {}
---@type table<string,string>
core.registered_aliases = {}
---@type table<string,core.ChatCommand>
core.registered_chatcommands = {}
---@type table<string,core.Privilege>
core.registered_privileges = {}
---@type core.ABM[]
core.registered_abms = {}
---@type core.LBM[]
core.registered_lbms = {}
---@type table<string,core.BiomeDef>
core.registered_biomes = {}
---@type table<string|number,core.DecorationDef>
core.registered_decorations = {}
---@type table<string|number,core.OreDef>
core.registered_ores = {}
---@type table<string|number,core.Schematic>
core.registered_schematics = {}
---@type table<number,core.LuaEntity>
core.luaentities = {}
---@type table<string,ObjectRef>
core.objects_by_guid = {}
---@deprecated
---@type table<number,ObjectRef>
core.object_refs = {}
---@type table<string,number>
core.protocol_versions = {}
---@deprecated
---@type table<string,function>
core.env = {}
---@type number
core.CONTENT_AIR = 0
---@type number
core.CONTENT_IGNORE = 0
---@type number
core.CONTENT_UNKNOWN = 0
---@type number
core.LIGHT_MAX = 0
---@type number
core.MAP_BLOCKSIZE = 0
---@type number
core.EMERGE_CANCELLED = 0
---@type number
core.EMERGE_ERRORED = 0
---@type number
core.EMERGE_FROM_MEMORY = 0
---@type number
core.EMERGE_FROM_DISK = 0
---@type number
core.EMERGE_GENERATED = 0

---@param name string
---@param definition core.ItemDef
function core.register_item(name, definition) end

---@param name string
---@param definition core.NodeDef
function core.register_node(name, definition) end

---@param name string
---@param definition core.ItemDef
function core.register_craftitem(name, definition) end

---@param name string
---@param definition core.ItemDef
function core.register_tool(name, definition) end

---@param name string
---@param changes core.NodeDef
---@param remove? string[]
function core.override_item(name, changes, remove) end

---@param name string
function core.unregister_item(name) end

---@param name string
---@param definition core.EntityDef
function core.register_entity(name, definition) end

---@param definition core.ABM
function core.register_abm(definition) end

---@param definition core.LBM
function core.register_lbm(definition) end

---@param alias string
---@param original string
function core.register_alias(alias, original) end

---@param alias string
---@param original string
function core.register_alias_force(alias, original) end

---@param command string
---@param definition core.ChatCommand
function core.register_chatcommand(command, definition) end

---@param command string
---@param changes table
function core.override_chatcommand(command, changes) end

---@param command string
function core.unregister_chatcommand(command) end

---@param name string
---@param definition string|core.Privilege
function core.register_privilege(name, definition) end

---@param handler core.AuthHandler
function core.register_authentication_handler(handler) end
