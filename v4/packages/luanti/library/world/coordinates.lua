---@meta

---@param pointed core.PointedThing
---@param above? boolean
---@return vector.Vector?
function core.get_pointed_thing_position(pointed, above) end

---@param placer ObjectRef
---@param pointed core.PointedThing
---@return vector.Vector
function core.pointed_thing_to_face_pos(placer, pointed) end

---@param dir core.Position
---@param sixDirections? boolean
---@return number
function core.dir_to_facedir(dir, sixDirections) end

---@param facedir number
---@return vector.Vector?
function core.facedir_to_dir(facedir) end

---@param dir core.Position
---@return number
function core.dir_to_fourdir(dir) end

---@param fourdir number
---@return vector.Vector
function core.fourdir_to_dir(fourdir) end

---@param dir core.Position
---@return number
function core.dir_to_wallmounted(dir) end

---@param wallmounted number
---@return vector.Vector
function core.wallmounted_to_dir(wallmounted) end

---@param dir core.Position
---@return number
function core.dir_to_yaw(dir) end

---@param yaw number
---@return vector.Vector
function core.yaw_to_dir(yaw) end

---@param paramtype string
---@return boolean
function core.is_colored_paramtype(paramtype) end

---@param param2 number
---@param paramtype2 string
---@return number?
function core.strip_param2_color(param2, paramtype2) end

---@param stack ItemStack
---@param placer ObjectRef
---@param pointed core.PointedThing
---@param infinite? boolean
---@param options? table
---@param preventAfterPlace? boolean
---@return ItemStack,vector.Vector?
function core.rotate_and_place(stack, placer, pointed, infinite, options, preventAfterPlace) end

---@param stack ItemStack
---@param placer ObjectRef
---@param pointed core.PointedThing
---@return ItemStack
function core.rotate_node(stack, placer, pointed) end

---@param player Player
---@param hitter ObjectRef
---@param elapsed number
---@param tool core.ToolCapabilities
---@param dir core.Position
---@param distance number
---@param damage number
---@return number
function core.calculate_knockback(player, hitter, elapsed, tool, dir, distance, damage) end

---@param pos core.Position
---@param decimals? number
---@return string
function core.pos_to_string(pos, decimals) end

---@param value string
---@return vector.Vector?
function core.string_to_pos(value) end

---@param value string
---@param relativeTo? core.Position
---@return ...([vector.Vector,vector.Vector]|[nil,nil])
function core.string_to_area(value, relativeTo) end

---@param text string
---@param relativeTo? number
---@return number?
function core.parse_relative_number(text, relativeTo) end
