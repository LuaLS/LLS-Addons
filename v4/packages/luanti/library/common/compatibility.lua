---@meta

---@deprecated
---@param node string
---@param group string
---@return number
function core.get_node_group(node, group) end

---@deprecated
---@param name string
---@return vector.Vector?
function core.setting_get_pos(name) end

---@deprecated
---@param name string
---@return string?
function core.setting_get(name) end

---@deprecated
---@param name string
---@return boolean?
function core.setting_getbool(name) end

---@deprecated
---@param name string
---@param value string
function core.setting_set(name, value) end

---@deprecated
---@param name string
---@param value boolean
function core.setting_setbool(name, value) end

---@deprecated
---@return boolean
function core.setting_save() end

---@deprecated
---@param name string
---@param metatable table
function core.register_async_metatable(name, metatable) end

---@deprecated
---@param pos core.Position
---@param range number
---@param seconds number
---@return table?
function core.rollback_get_last_node_actor(pos, range, seconds) end

---@param pos core.Position
---@param item core.Item
---@return ObjectRef?
function core.spawn_item(pos, item) end
