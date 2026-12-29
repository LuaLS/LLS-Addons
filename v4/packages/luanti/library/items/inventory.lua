---@meta

---@alias core.InventoryLocation { type:'player'|'detached', name:string }|{ type:'node', pos:core.Position }|{ type:'undefined'|'current_player' }
---@alias core.InventoryLists table<string,ItemStack[]>

---@class InvRef
local Inventory = {}

---@param list string
---@return boolean
function Inventory:is_empty(list) end

---@param list string
---@return number
function Inventory:get_size(list) end

---@param list string
---@param size number
---@return boolean
function Inventory:set_size(list, size) end

---@param list string
---@return number
function Inventory:get_width(list) end

---@param list string
---@param width number
---@return boolean
function Inventory:set_width(list, width) end

---@param list string
---@param index number
---@return ItemStack
function Inventory:get_stack(list, index) end

---@param list string
---@param index number
---@param item core.Item
---@return boolean
function Inventory:set_stack(list, index, item) end

---@param list string
---@return ItemStack[]?
function Inventory:get_list(list) end

---@param list string
---@param items core.Item[]?
function Inventory:set_list(list, items) end

---@return core.InventoryLists
function Inventory:get_lists() end

---@param lists table<string,core.Item[]>
function Inventory:set_lists(lists) end

---@param list string
---@param item core.Item
---@return ItemStack
function Inventory:add_item(list, item) end

---@param list string
---@param item core.Item
---@return boolean
function Inventory:room_for_item(list, item) end

---@param list string
---@param item core.Item
---@param matchMeta? boolean
---@return boolean
function Inventory:contains_item(list, item, matchMeta) end

---@param list string
---@param item core.Item
---@param matchMeta? boolean
---@return ItemStack
function Inventory:remove_item(list, item, matchMeta) end

---@return core.InventoryLocation
function Inventory:get_location() end


---@class core.DetachedCallbacks
---@field allow_move? fun(inv:InvRef,from:string,fromIndex:number,to:string,toIndex:number,count:number,player:Player):number
---@field allow_put? fun(inv:InvRef,list:string,index:number,stack:ItemStack,player:Player):number
---@field allow_take? fun(inv:InvRef,list:string,index:number,stack:ItemStack,player:Player):number
---@field on_move? fun(inv:InvRef,from:string,fromIndex:number,to:string,toIndex:number,count:number,player:Player)
---@field on_put? fun(inv:InvRef,list:string,index:number,stack:ItemStack,player:Player)
---@field on_take? fun(inv:InvRef,list:string,index:number,stack:ItemStack,player:Player)

---@class core.InventoryAction
---@field from_list? string
---@field from_index? number
---@field to_list? string
---@field to_index? number
---@field count? number
---@field listname? string
---@field index? number
---@field stack? ItemStack

---@param location core.InventoryLocation
---@return InvRef?
function core.get_inventory(location) end

---@param name string
---@param callbacks? core.DetachedCallbacks
---@param playerName? string
---@return InvRef?
function core.create_detached_inventory(name, callbacks, playerName) end

---@param name string
---@return boolean
function core.remove_detached_inventory(name) end
