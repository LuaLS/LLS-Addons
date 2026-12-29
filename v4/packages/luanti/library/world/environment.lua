---@meta

---@class Raycast
---@overload fun():core.PointedNode|core.PointedObject|nil
local Cast = {}

---@return core.PointedNode|core.PointedObject|nil
function Cast:next() end

---@param from core.Position
---@param to core.Position
---@param objects? boolean
---@param liquids? boolean
---@param pointabilities? table
---@return Raycast
function Raycast(from, to, objects, liquids, pointabilities) end


---@class core.TreeDef
---@field axiom string
---@field rules_a? string
---@field rules_b? string
---@field rules_c? string
---@field rules_d? string
---@field trunk string
---@field leaves string
---@field leaves2? string
---@field leaves2_chance? number
---@field angle number
---@field iterations number
---@field random_level? number
---@field trunk_type? string
---@field thin_branches? boolean
---@field fruit? string
---@field fruit_chance? number
---@field seed? number

---@alias core.NodeBoxType 'node_box'|'collision_box'|'selection_box'
---@alias core.PathAlgorithm 'A*'|'A*_noprefetch'|'Dijkstra'
---@alias core.BlockStatus 'active'|'loaded'|'emerging'|'unknown'
---@alias core.EmergeCallback fun(block:vector.Vector,action:number,remaining:number,param:any)

---@param pos core.Position
---@param node core.NodeSpec
---@return boolean
function core.set_node(pos, node) end

---@param pos core.Position
---@param node core.NodeSpec
---@return boolean
function core.add_node(pos, node) end

---@param positions core.Position[]
---@param node core.NodeSpec
---@return boolean
function core.bulk_set_node(positions, node) end

---@param pos core.Position
---@param node core.NodeSpec
---@return boolean
function core.swap_node(pos, node) end

---@param positions core.Position[]
---@param node core.NodeSpec
---@return boolean
function core.bulk_swap_node(positions, node) end

---@param pos core.Position
---@return boolean
function core.remove_node(pos) end

---@param pos core.Position
---@return core.Node
function core.get_node(pos) end

---@param pos core.Position
---@return core.Node?
function core.get_node_or_nil(pos) end

---@param x number
---@param y number
---@param z number
---@return number,number,number,boolean
function core.get_node_raw(x, y, z) end

---@param pos core.Position
---@param timeOfDay? number
---@return number?
function core.get_node_light(pos, timeOfDay) end

---@param pos core.Position
---@param timeOfDay? number
---@return number?
function core.get_natural_light(pos, timeOfDay) end

---@param param1 number
---@return number
function core.get_artificial_light(param1) end

---@param pos core.Position
---@param node core.NodeSpec
---@param placer? ObjectRef
---@return boolean
function core.place_node(pos, node, placer) end

---@param pos core.Position
---@param digger? ObjectRef
---@return boolean
function core.dig_node(pos, digger) end

---@param pos core.Position
---@param puncher? ObjectRef
---@return boolean
function core.punch_node(pos, puncher) end

---@param pos core.Position
---@return boolean,ObjectRef?
function core.spawn_falling_node(pos) end

---@param minp core.Position
---@param maxp core.Position
---@return vector.Vector[]
function core.find_nodes_with_meta(minp, maxp) end

---@param pos core.Position
---@param name string
---@param staticdata? string
---@return ObjectRef?
function core.add_entity(pos, name, staticdata) end

---@param pos core.Position
---@param item core.Item
---@return ObjectRef?
function core.add_item(pos, item) end

---@param name string
---@return Player?
function core.get_player_by_name(name) end

---@return Player[]
function core.get_connected_players() end

---@param center core.Position
---@param radius number
---@return ObjectRef[]
function core.get_objects_inside_radius(center, radius) end

---@param center core.Position
---@param radius number
---@return fun():ObjectRef?
function core.objects_inside_radius(center, radius) end

---@param minp core.Position
---@param maxp core.Position
---@return ObjectRef[]
function core.get_objects_in_area(minp, maxp) end

---@param minp core.Position
---@param maxp core.Position
---@return fun():ObjectRef?
function core.objects_in_area(minp, maxp) end

---@param value number
function core.set_timeofday(value) end

---@return number
function core.get_timeofday() end

---@return number
function core.get_gametime() end

---@return number
function core.get_day_count() end

---@param pos core.Position
---@param radius number
---@param names core.NodeSelector
---@param searchCenter? boolean
---@return vector.Vector?
function core.find_node_near(pos, radius, names, searchCenter) end

---@overload fun(minp:core.Position,maxp:core.Position,names:core.NodeSelector,grouped:true):table<string,vector.Vector[]>
---@param minp core.Position
---@param maxp core.Position
---@param names core.NodeSelector
---@param grouped? false
---@return vector.Vector[],table<string,number>
function core.find_nodes_in_area(minp, maxp, names, grouped) end

---@param minp core.Position
---@param maxp core.Position
---@param names core.NodeSelector
---@return vector.Vector[]
function core.find_nodes_in_area_under_air(minp, maxp, names) end

---@param options? {mode?:'quick'|'full'}
function core.clear_objects(options) end

---@param minp core.Position
---@param maxp? core.Position
function core.load_area(minp, maxp) end

---@param minp core.Position
---@param maxp core.Position
---@param callback? core.EmergeCallback
---@param param? any
function core.emerge_area(minp, maxp, callback, param) end

---@param minp core.Position
---@param maxp core.Position
---@return boolean
function core.delete_area(minp, maxp) end

---@param from core.Position
---@param to core.Position
---@return ...([true,nil]|[false,vector.Vector])
function core.line_of_sight(from, to) end

---@param from core.Position
---@param to core.Position
---@param objects? boolean
---@param liquids? boolean
---@param pointabilities? table
---@return Raycast
function core.raycast(from, to, objects, liquids, pointabilities) end

---@param from core.Position
---@param to core.Position
---@param searchDistance number
---@param maxJump number
---@param maxDrop number
---@param algorithm? core.PathAlgorithm
---@return vector.Vector[]?
function core.find_path(from, to, searchDistance, maxJump, maxDrop, algorithm) end

---@param pos core.Position
---@param definition core.TreeDef
---@return boolean?
function core.spawn_tree(pos, definition) end

---@param vm VoxelManip
---@param pos core.Position
---@param definition core.TreeDef
---@return boolean?
function core.spawn_tree_on_vmanip(vm, pos, definition) end

---@param pos core.Position
function core.transforming_liquid_add(pos) end

---@param pos core.Position
---@return number
function core.get_node_max_level(pos) end

---@param pos core.Position
---@return number
function core.get_node_level(pos) end

---@param pos core.Position
---@param level? number
---@return number
function core.set_node_level(pos, level) end

---@param pos core.Position
---@param level? number
---@return number
function core.add_node_level(pos, level) end

---@param boxType core.NodeBoxType
---@param pos core.Position
---@param node? core.NodeSpec
---@return core.Box[]
function core.get_node_boxes(boxType, pos, node) end

---@param minp core.Position
---@param maxp core.Position
---@return boolean
function core.fix_light(minp, maxp) end

---@param pos core.Position
---@return boolean
function core.check_single_for_falling(pos) end

---@param pos core.Position
function core.check_for_falling(pos) end

---@param x number
---@param z number
---@return number?
function core.get_spawn_level(x, z) end

---@param pos core.Position
---@return number
function core.hash_node_position(pos) end

---@param hash number
---@return vector.Vector
function core.get_position_from_hash(hash) end

---@param name string
---@return number
function core.get_content_id(name) end

---@param id number
---@return string
function core.get_name_from_content_id(id) end

---@param name string
---@return number
function core.raillike_group(name) end

---@param pos core.Position
---@param name string
---@return boolean
function core.is_protected(pos, name) end

---@param pos core.Position
---@param name string
function core.record_protection_violation(pos, name) end

---@param name string
---@return boolean
function core.is_creative_enabled(name) end

---@param minp core.Position
---@param maxp core.Position
---@param name string
---@param interval? number
---@return vector.Vector|false
function core.is_area_protected(minp, maxp, name, interval) end

---@param pos core.Position
---@param transient? boolean
---@param limit? number
---@return boolean
function core.forceload_block(pos, transient, limit) end

---@param pos core.Position
---@param transient? boolean
function core.forceload_free_block(pos, transient) end

---@return vector.Vector[]
function core.get_loaded_blocks() end

---@return vector.Vector[]
function core.get_loadable_blocks() end

---@return vector.Vector[]
function core.get_active_blocks() end

---@param pos core.Position
---@param condition core.BlockStatus
---@return boolean?
function core.compare_block_status(pos, condition) end

---@param pos core.Position
---@param range number
---@param seconds number
---@param limit number
---@return table[]?
function core.rollback_get_node_actions(pos, range, seconds, limit) end

---@param actor string
---@param seconds number
---@return boolean,string[]
function core.rollback_revert_actions_by(actor, seconds) end
