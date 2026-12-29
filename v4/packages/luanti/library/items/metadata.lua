---@meta

---@class core.Metadata
---@field fields table<string,string>
---@field inventory? core.InventoryLists

---@class MetaDataRef
local Metadata = {}

---@param key string
---@return boolean
function Metadata:contains(key) end

---@param key string
---@return string?
function Metadata:get(key) end

---@param key string
---@return string
function Metadata:get_string(key) end

---@param key string
---@param value string
function Metadata:set_string(key, value) end

---@param key string
---@return number
function Metadata:get_int(key) end

---@param key string
---@param value number
function Metadata:set_int(key, value) end

---@param key string
---@return number
function Metadata:get_float(key) end

---@param key string
---@param value number
function Metadata:set_float(key, value) end

---@return string[]
function Metadata:get_keys() end

---@return core.Metadata?
function Metadata:to_table() end

---@param data core.Metadata?
---@return boolean
function Metadata:from_table(data) end

---@param other MetaDataRef
---@return boolean
function Metadata:equals(other) end


---@class ItemStackMetaRef: MetaDataRef
local StackMeta = {}

---@param capabilities? core.ToolCapabilities
function StackMeta:set_tool_capabilities(capabilities) end

---@param params? core.WearBar
function StackMeta:set_wear_bar_params(params) end


---@class PlayerMetaRef: MetaDataRef

---@class StorageRef: MetaDataRef

---@class NodeMetaRef: MetaDataRef
local NodeMeta = {}

---@return InvRef
function NodeMeta:get_inventory() end

---@param key string|string[]
function NodeMeta:mark_as_private(key) end


---@class NodeTimerRef
local Timer = {}

---@param timeout number
---@param elapsed number
function Timer:set(timeout, elapsed) end

---@param timeout number
function Timer:start(timeout) end

function Timer:stop() end

---@return number
function Timer:get_timeout() end

---@return number
function Timer:get_elapsed() end

---@return boolean
function Timer:is_started() end


---@return StorageRef
function core.get_mod_storage() end

---@param pos core.Position
---@return NodeMetaRef
function core.get_meta(pos) end

---@param pos core.Position
---@return NodeTimerRef
function core.get_node_timer(pos) end
