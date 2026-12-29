---@meta

---@alias core.Callback.globalstep fun(dtime:number)
---@type core.Callback.globalstep[]
core.registered_globalsteps = {}

---@param callback core.Callback.globalstep
function core.register_globalstep(callback) end

---@alias core.Callback.on_mods_loaded fun()
---@type core.Callback.on_mods_loaded[]
core.registered_on_mods_loaded = {}

---@param callback core.Callback.on_mods_loaded
function core.register_on_mods_loaded(callback) end

---@alias core.Callback.on_shutdown fun()
---@type core.Callback.on_shutdown[]
core.registered_on_shutdown = {}

---@param callback core.Callback.on_shutdown
function core.register_on_shutdown(callback) end

---@alias core.Callback.on_placenode fun(pos:vector.Vector,node:core.Node,placer:ObjectRef,old:core.Node,stack:ItemStack,pointed:core.PointedThing):boolean?
---@type core.Callback.on_placenode[]
core.registered_on_placenodes = {}

---@param callback core.Callback.on_placenode
function core.register_on_placenode(callback) end

---@alias core.Callback.on_dignode fun(pos:vector.Vector,old:core.Node,digger:ObjectRef)
---@type core.Callback.on_dignode[]
core.registered_on_dignodes = {}

---@param callback core.Callback.on_dignode
function core.register_on_dignode(callback) end

---@alias core.Callback.on_punchnode fun(pos:vector.Vector,node:core.Node,puncher:ObjectRef,pointed:core.PointedThing)
---@type core.Callback.on_punchnode[]
core.registered_on_punchnodes = {}

---@param callback core.Callback.on_punchnode
function core.register_on_punchnode(callback) end

---@alias core.Callback.on_generated fun(minp:vector.Vector,maxp:vector.Vector,seed:number)
---@type core.Callback.on_generated[]
core.registered_on_generateds = {}

---@param callback core.Callback.on_generated
function core.register_on_generated(callback) end

---@alias core.Callback.on_newplayer fun(player:Player)
---@type core.Callback.on_newplayer[]
core.registered_on_newplayers = {}

---@param callback core.Callback.on_newplayer
function core.register_on_newplayer(callback) end

---@alias core.Callback.on_punchplayer fun(player:Player,hitter:ObjectRef,elapsed:number,tool:core.ToolCapabilities,dir:vector.Vector,damage:number):boolean?
---@type core.Callback.on_punchplayer[]
core.registered_on_punchplayers = {}

---@param callback core.Callback.on_punchplayer
function core.register_on_punchplayer(callback) end

---@alias core.Callback.on_rightclickplayer fun(player:Player,clicker:ObjectRef)
---@type core.Callback.on_rightclickplayer[]
core.registered_on_rightclickplayers = {}

---@param callback core.Callback.on_rightclickplayer
function core.register_on_rightclickplayer(callback) end

---@param callback fun(player:Player,change:number,reason:core.HPChangeReason):(number?,boolean?)
---@param modifier? boolean
function core.register_on_player_hpchange(callback, modifier) end

---@alias core.Callback.on_dieplayer fun(player:Player,reason:core.HPChangeReason)
---@type core.Callback.on_dieplayer[]
core.registered_on_dieplayers = {}

---@param callback core.Callback.on_dieplayer
function core.register_on_dieplayer(callback) end

---@alias core.Callback.on_respawnplayer fun(player:Player):boolean?
---@type core.Callback.on_respawnplayer[]
core.registered_on_respawnplayers = {}

---@param callback core.Callback.on_respawnplayer
function core.register_on_respawnplayer(callback) end

---@alias core.Callback.on_prejoinplayer fun(name:string,ip:string):string?
---@type core.Callback.on_prejoinplayer[]
core.registered_on_prejoinplayers = {}

---@param callback core.Callback.on_prejoinplayer
function core.register_on_prejoinplayer(callback) end

---@alias core.Callback.on_joinplayer fun(player:Player,lastLogin:number?)
---@type core.Callback.on_joinplayer[]
core.registered_on_joinplayers = {}

---@param callback core.Callback.on_joinplayer
function core.register_on_joinplayer(callback) end

---@alias core.Callback.on_leaveplayer fun(player:Player,timedOut:boolean)
---@type core.Callback.on_leaveplayer[]
core.registered_on_leaveplayers = {}

---@param callback core.Callback.on_leaveplayer
function core.register_on_leaveplayer(callback) end

---@alias core.Callback.on_authplayer fun(name:string,ip:string,success:boolean)
---@type core.Callback.on_authplayer[]
core.registered_on_authplayers = {}

---@param callback core.Callback.on_authplayer
function core.register_on_authplayer(callback) end

---@param callback fun(name:string,ip:string)
function core.register_on_auth_fail(callback) end

---@alias core.Callback.on_cheat fun(player:Player,cheat:table)
---@type core.Callback.on_cheat[]
core.registered_on_cheats = {}

---@param callback core.Callback.on_cheat
function core.register_on_cheat(callback) end

---@alias core.Callback.on_chat_message fun(name:string,message:string):boolean?
---@type core.Callback.on_chat_message[]
core.registered_on_chat_messages = {}

---@param callback core.Callback.on_chat_message
function core.register_on_chat_message(callback) end

---@alias core.Callback.on_chatcommand fun(name:string,command:string,params:string):boolean?
---@type core.Callback.on_chatcommand[]
core.registered_on_chatcommands = {}

---@param callback core.Callback.on_chatcommand
function core.register_on_chatcommand(callback) end

---@type core.ReceiveFields[]
core.registered_on_player_receive_fields = {}

---@param callback core.ReceiveFields
function core.register_on_player_receive_fields(callback) end

---@type core.CraftCallback[]
core.registered_on_crafts = {}

---@param callback core.CraftCallback
function core.register_on_craft(callback) end

---@type core.CraftCallback[]
core.registered_craft_predicts = {}

---@param callback core.CraftCallback
function core.register_craft_predict(callback) end

---@alias core.Callback.allow_player_inventory_action fun(player:Player,action:core.InventoryActionType,inventory:InvRef,info:core.InventoryAction):number?
---@type core.Callback.allow_player_inventory_action[]
core.registered_allow_player_inventory_actions = {}

---@param callback core.Callback.allow_player_inventory_action
function core.register_allow_player_inventory_action(callback) end

---@alias core.Callback.on_player_inventory_action fun(player:Player,action:core.InventoryActionType,inventory:InvRef,info:core.InventoryAction)
---@type core.Callback.on_player_inventory_action[]
core.registered_on_player_inventory_actions = {}

---@param callback core.Callback.on_player_inventory_action
function core.register_on_player_inventory_action(callback) end

---@alias core.Callback.on_protection_violation fun(pos:vector.Vector,name:string)
---@type core.Callback.on_protection_violation[]
core.registered_on_protection_violation = {}

---@param callback core.Callback.on_protection_violation
function core.register_on_protection_violation(callback) end

---@alias core.Callback.on_item_eat fun(hp:number,replacement:core.Item?,stack:ItemStack,user:ObjectRef,pointed:core.PointedThing):ItemStack?
---@type core.Callback.on_item_eat[]
core.registered_on_item_eats = {}

---@param callback core.Callback.on_item_eat
function core.register_on_item_eat(callback) end

---@alias core.Callback.on_item_pickup fun(stack:ItemStack,picker:ObjectRef,pointed:core.PointedThing,elapsed:number,...:any):ItemStack?
---@type core.Callback.on_item_pickup[]
core.registered_on_item_pickups = {}

---@param callback core.Callback.on_item_pickup
function core.register_on_item_pickup(callback) end

---@alias core.Callback.on_priv_grant fun(name:string,granter:string?,priv:string):boolean?
---@type core.Callback.on_priv_grant[]
core.registered_on_priv_grant = {}

---@param callback core.Callback.on_priv_grant
function core.register_on_priv_grant(callback) end

---@alias core.Callback.on_priv_revoke fun(name:string,revoker:string?,priv:string):boolean?
---@type core.Callback.on_priv_revoke[]
core.registered_on_priv_revoke = {}

---@param callback core.Callback.on_priv_revoke
function core.register_on_priv_revoke(callback) end

---@alias core.Callback.can_bypass_userlimit fun(name:string,ip:string):boolean?
---@type core.Callback.can_bypass_userlimit[]
core.registered_can_bypass_userlimit = {}

---@param callback core.Callback.can_bypass_userlimit
function core.register_can_bypass_userlimit(callback) end

---@alias core.Callback.on_modchannel_message fun(channel:string,sender:string,message:string)
---@type core.Callback.on_modchannel_message[]
core.registered_on_modchannel_message = {}

---@param callback core.Callback.on_modchannel_message
function core.register_on_modchannel_message(callback) end

---@alias core.Callback.on_liquid_transformed fun(positions:vector.Vector[],nodes:core.Node[])
---@type core.Callback.on_liquid_transformed[]
core.registered_on_liquid_transformed = {}

---@param callback core.Callback.on_liquid_transformed
function core.register_on_liquid_transformed(callback) end

---@alias core.Callback.on_mapblocks_changed fun(blocks:table<number,boolean>,count:number)
---@type core.Callback.on_mapblocks_changed[]
core.registered_on_mapblocks_changed = {}

---@param callback core.Callback.on_mapblocks_changed
function core.register_on_mapblocks_changed(callback) end

---@deprecated
---@param callback fun(params:table)
function core.register_on_mapgen_init(callback) end

---@alias core.Callback.playerevent fun(player:Player,event:string)
---@type core.Callback.playerevent[]
core.registered_playerevents = {}

---@param callback core.Callback.playerevent
function core.register_playerevent(callback) end
