---@meta

---@alias core.Flags string|table<string,boolean>
---@alias core.Rotation '0'|'90'|'180'|'270'|'random'
---@alias core.Replacements table<string,string>|string[][]

---@class core.SchematicNode: core.NodeSpec
---@field prob? number
---@field force_place? boolean

---@class core.Schematic
---@field size core.Position
---@field data core.SchematicNode[]
---@field yslice_prob? {ypos:number,prob:number}[]

---@class core.BiomeDef
---@field name string
---@field node_dust? string
---@field node_top? string
---@field depth_top? number
---@field node_filler? string
---@field depth_filler? number
---@field node_stone? string
---@field node_water_top? string
---@field depth_water_top? number
---@field node_water? string
---@field node_river_water? string
---@field node_riverbed? string
---@field depth_riverbed? number
---@field node_cave_liquid? core.NodeSelector
---@field node_dungeon? string
---@field node_dungeon_alt? string
---@field node_dungeon_stair? string
---@field y_min? number
---@field y_max? number
---@field max_pos? core.Position
---@field min_pos? core.Position
---@field vertical_blend? number
---@field heat_point number
---@field humidity_point number

---@class core.BiomeData
---@field biome number
---@field heat number
---@field humidity number

---@class core.OreDef
---@field name? string
---@field ore_type? 'scatter'|'sheet'|'puff'|'blob'|'vein'|'stratum'
---@field ore string
---@field ore_param2? number
---@field wherein core.NodeSelector
---@field clust_scarcity number
---@field clust_num_ores number
---@field clust_size number
---@field y_min? number
---@field y_max? number
---@field flags? core.Flags
---@field noise_threshold? number
---@field noise_params? core.NoiseParams
---@field biomes? core.NodeSelector
---@field column_height_min? number
---@field column_height_max? number
---@field column_midpoint_factor? number
---@field np_puff_top? core.NoiseParams
---@field np_puff_bottom? core.NoiseParams
---@field random_factor? number
---@field np_stratum_thickness? core.NoiseParams
---@field stratum_thickness? number

---@class core.DecorationDef
---@field name? string
---@field deco_type 'simple'|'schematic'
---@field place_on core.NodeSelector
---@field sidelen? number
---@field fill_ratio? number
---@field noise_params? core.NoiseParams
---@field biomes? core.NodeSelector
---@field y_min? number
---@field y_max? number
---@field spawn_by? core.NodeSelector
---@field num_spawn_by? number
---@field check_offset? number
---@field flags? core.Flags
---@field place_offset_y? number
---@field decoration? core.NodeSelector
---@field height? number
---@field height_max? number
---@field param2? number
---@field param2_max? number
---@field schematic? core.Schematic|string
---@field replacements? core.Replacements
---@field rotation? core.Rotation

---@class core.MapgenParams
---@field mgname? string
---@field seed? number
---@field water_level? number
---@field flags? core.Flags
---@field chunksize? number|core.Position

---@param definition core.OreDef
---@return number?
function core.register_ore(definition) end

---@param definition core.BiomeDef
---@return number?
function core.register_biome(definition) end

---@param name string
---@return boolean?
function core.unregister_biome(name) end

---@param definition core.DecorationDef
---@return number?
function core.register_decoration(definition) end

---@param definition core.Schematic|string
---@return number?
function core.register_schematic(definition) end

function core.clear_registered_biomes() end

function core.clear_registered_decorations() end

function core.clear_registered_ores() end

function core.clear_registered_schematics() end

---@param flags core.Flags
---@param decorationIds? number[]
---@param customIds? string[]
function core.set_gen_notify(flags, decorationIds, customIds) end

---@return string,number[],string[]
function core.get_gen_notify() end

---@param name string
---@return number?
function core.get_decoration_id(name) end

---@overload fun(name:'voxelmanip'):(VoxelManip,vector.Vector,vector.Vector)
---@overload fun(name:'heightmap'|'biomemap'|'heatmap'|'humiditymap'):number[]?
---@overload fun(name:'gennotify'):table?
---@param name string
---@return any
function core.get_mapgen_object(name) end

---@param pos core.Position
---@return number?
function core.get_heat(pos) end

---@param pos core.Position
---@return number?
function core.get_humidity(pos) end

---@param pos core.Position
---@return core.BiomeData?
function core.get_biome_data(pos) end

---@param name string
---@return number?
function core.get_biome_id(name) end

---@param id number
---@return string?
function core.get_biome_name(id) end

---@deprecated
---@return core.MapgenParams
function core.get_mapgen_params() end

---@deprecated
---@param params core.MapgenParams
function core.set_mapgen_params(params) end

---@param limit? number
---@param chunksize? core.Position|number
---@return vector.Vector,vector.Vector
function core.get_mapgen_edges(limit, chunksize) end

---@return vector.Vector
function core.get_mapgen_chunksize() end

---@param name string
---@return string?
function core.get_mapgen_setting(name) end

---@param name string
---@return core.NoiseParams?
function core.get_mapgen_setting_noiseparams(name) end

---@param name string
---@param value string
---@param overrideMeta? boolean
function core.set_mapgen_setting(name, value, overrideMeta) end

---@param name string
---@param params core.NoiseParams
---@param overrideMeta? boolean
function core.set_mapgen_setting_noiseparams(name, params, overrideMeta) end

---@param name string
---@param params core.NoiseParams
---@param asDefault? boolean
function core.set_noiseparams(name, params, asDefault) end

---@param name string
---@return core.NoiseParams?
function core.get_noiseparams(name) end

---@param vm VoxelManip
---@param minp? core.Position
---@param maxp? core.Position
function core.generate_ores(vm, minp, maxp) end

---@param vm VoxelManip
---@param minp? core.Position
---@param maxp? core.Position
---@param useMapgenBiomes? boolean
function core.generate_decorations(vm, minp, maxp, useMapgenBiomes) end

---@param minp core.Position
---@param maxp core.Position
---@param probabilities table[]?
---@param filename string
---@param slices? table[]
---@return boolean?
function core.create_schematic(minp, maxp, probabilities, filename, slices) end

---@param pos core.Position
---@param schematic core.Schematic|string
---@param rotation? core.Rotation
---@param replacements? core.Replacements
---@param force? boolean
---@param flags? core.Flags
---@return boolean?
function core.place_schematic(pos, schematic, rotation, replacements, force, flags) end

---@param vm VoxelManip
---@param pos core.Position
---@param schematic core.Schematic|string
---@param rotation? core.Rotation
---@param replacements? core.Replacements
---@param force? boolean
---@param flags? core.Flags
---@return boolean?
function core.place_schematic_on_vmanip(vm, pos, schematic, rotation, replacements, force, flags) end

---@param schematic core.Schematic|string
---@param format 'mts'|'lua'
---@param options? table
---@return string?
function core.serialize_schematic(schematic, format, options) end

---@param schematic core.Schematic|string
---@param options? table
---@return core.Schematic?
function core.read_schematic(schematic, options) end

---@param path string
---@return boolean
function core.register_mapgen_script(path) end

---@param id string
---@param data any
---@return boolean
function core.save_gen_notify(id, data) end
