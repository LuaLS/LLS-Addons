---@meta

---@class core.Area
---@field min? vector.Vector
---@field max? vector.Vector
---@field data? string

---@class AreaStore
local Store = {}

---@param id number
---@param corners? boolean
---@param data? boolean
---@return core.Area?
function Store:get_area(id, corners, data) end

---@param pos core.Position
---@param corners? boolean
---@param data? boolean
---@return table<number,core.Area>
function Store:get_areas_for_pos(pos, corners, data) end

---@param minp core.Position
---@param maxp core.Position
---@param overlap? boolean
---@param corners? boolean
---@param data? boolean
---@return table<number,core.Area>
function Store:get_areas_in_area(minp, maxp, overlap, corners, data) end

---@param minp core.Position
---@param maxp core.Position
---@param data string
---@param id? number
---@return number?
function Store:insert_area(minp, maxp, data, id) end

---@param count number
function Store:reserve(count) end

---@param id number
---@return boolean
function Store:remove_area(id) end

---@param params {enabled?:boolean,block_radius?:number,limit?:number}
function Store:set_cache_params(params) end

---@return string
function Store:to_string() end

---@param path string
---@return boolean
function Store:to_file(path) end

---@param text string
---@return boolean,string?
function Store:from_string(text) end

---@param path string
---@return boolean,string?
function Store:from_file(path) end

---@param backend? string
---@return AreaStore
function AreaStore(backend) end


---@class VoxelArea
---@overload fun(minp:core.Position,maxp:core.Position):VoxelArea
---@field MinEdge core.Position
---@field MaxEdge core.Position
---@field ystride number
---@field zstride number
VoxelArea = {}

---@param options {MinEdge:core.Position,MaxEdge:core.Position}
---@return VoxelArea
function VoxelArea:new(options) end

---@class VoxelArea
local Area = {}

---@return vector.Vector
function Area:getExtent() end

---@return number
function Area:getVolume() end

---@param x number
---@param y number
---@param z number
---@return number
function Area:index(x, y, z) end

---@param pos core.Position
---@return number
function Area:indexp(pos) end

---@param index number
---@return vector.Vector
function Area:position(index) end

---@param x number
---@param y number
---@param z number
---@return boolean
function Area:contains(x, y, z) end

---@param pos core.Position
---@return boolean
function Area:containsp(pos) end

---@param index number
---@return boolean
function Area:containsi(index) end

---@param minX number
---@param minY number
---@param minZ number
---@param maxX number
---@param maxY number
---@param maxZ number
---@return fun():number?
function Area:iter(minX, minY, minZ, maxX, maxY, maxZ) end

---@param minp core.Position
---@param maxp core.Position
---@return fun():number?
function Area:iterp(minp, maxp) end


---@class VoxelManip
local Voxels = {}

---@param minp core.Position
---@param maxp core.Position
---@return vector.Vector,vector.Vector
function Voxels:read_from_map(minp, maxp) end

---@param minp core.Position
---@param maxp core.Position
---@param node? core.NodeSpec
---@return vector.Vector,vector.Vector
function Voxels:initialize(minp, maxp, node) end

---@param buffer? number[]
---@return number[]
function Voxels:get_data(buffer) end

---@param data number[]
function Voxels:set_data(data) end

---@param pos core.Position
---@return core.Node
function Voxels:get_node_at(pos) end

---@param pos core.Position
---@param node core.NodeSpec
---@return boolean
function Voxels:set_node_at(pos, node) end

---@param light? boolean
function Voxels:write_to_map(light) end

---@deprecated
function Voxels:update_map() end

---@param light {day:number,night:number}
---@param minp? core.Position
---@param maxp? core.Position
function Voxels:set_lighting(light, minp, maxp) end

---@param buffer? number[]
---@return number[]
function Voxels:get_light_data(buffer) end

---@param data number[]
function Voxels:set_light_data(data) end

---@param buffer? number[]
---@return number[]
function Voxels:get_param2_data(buffer) end

---@param data number[]
function Voxels:set_param2_data(data) end

---@param minp? core.Position
---@param maxp? core.Position
---@param propagateShadow? boolean
function Voxels:calc_lighting(minp, maxp, propagateShadow) end

function Voxels:update_liquids() end

---@return boolean
function Voxels:was_modified() end

---@return vector.Vector,vector.Vector
function Voxels:get_emerged_area() end

function Voxels:close() end

---@param minp? core.Position
---@param maxp? core.Position
---@return VoxelManip
function VoxelManip(minp, maxp) end

---@param minp? core.Position
---@param maxp? core.Position
---@return VoxelManip
function core.get_voxel_manip(minp, maxp) end
