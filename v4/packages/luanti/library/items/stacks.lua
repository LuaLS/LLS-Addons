---@meta

---@class core.ItemTable
---@field name string
---@field count? number
---@field wear? number
---@field meta? table<string,string>
---@field metadata? string

---@alias core.Item ItemStack|core.ItemTable|string

---@class core.WearBar
---@field color_stops table<number,core.Color>
---@field blend? 'constant'|'linear'

---@class core.GroupCap
---@field times table<number,number>
---@field uses? number
---@field maxlevel? number

---@class core.ToolCapabilities
---@field full_punch_interval? number
---@field max_drop_level? number
---@field groupcaps? table<string,core.GroupCap>
---@field damage_groups? core.Groups
---@field punch_attack_uses? number

---@class ItemStack
local Stack = {}

---@return boolean
function Stack:is_empty() end

---@return string
function Stack:get_name() end

---@param name string
---@return boolean
function Stack:set_name(name) end

---@return number
function Stack:get_count() end

---@param count number
---@return boolean
function Stack:set_count(count) end

---@return number
function Stack:get_wear() end

---@param wear number
---@return boolean
function Stack:set_wear(wear) end

---@return ItemStackMetaRef
function Stack:get_meta() end

---@deprecated
---@return string
function Stack:get_metadata() end

---@deprecated
---@param metadata string
---@return boolean
function Stack:set_metadata(metadata) end

---@return string
function Stack:get_description() end

---@return string
function Stack:get_short_description() end

---@return boolean
function Stack:clear() end

---@param item core.Item
---@return boolean
function Stack:replace(item) end

---@return string
function Stack:to_string() end

---@return core.ItemTable?
function Stack:to_table() end

---@return number
function Stack:get_stack_max() end

---@return number
function Stack:get_free_space() end

---@return boolean
function Stack:is_known() end

---@return core.ItemDef
function Stack:get_definition() end

---@return core.ToolCapabilities
function Stack:get_tool_capabilities() end

---@param amount number
---@return boolean
function Stack:add_wear(amount) end

---@param uses number
---@return boolean
function Stack:add_wear_by_uses(uses) end

---@return core.WearBar?
function Stack:get_wear_bar_params() end

---@param item core.Item
---@return ItemStack
function Stack:add_item(item) end

---@param item core.Item
---@return boolean,ItemStack
function Stack:item_fits(item) end

---@param count? number
---@return ItemStack
function Stack:take_item(count) end

---@param count? number
---@return ItemStack
function Stack:peek_item(count) end

---@param other core.Item
---@return boolean
function Stack:equals(other) end

---@param item? core.Item
---@return ItemStack
function ItemStack(item) end
